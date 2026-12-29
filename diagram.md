# Rosemary & Thyme architecture

## Request paths

```mermaid
flowchart LR
    Browser -->|Pages and server functions| Solid[Solid Node server]
    Solid -->|HTTP and session cookie| API[Ktor API]
    Browser -->|Google sign-in| API
    API <-->|OIDC| Google
    API -->|Verification and reset| Resend
    API <-->|jOOQ| DB[(PostgreSQL)]
    API -->|Verify and delete objects| R2[(R2)]
    Browser -->|Presigned PUT| R2
    Browser -->|Signed GET| Worker[Cloudflare Worker]
    Worker -->|Read object| R2
```

## HTTP routes

```mermaid
flowchart TB
    Client[Frontend / Client] --> Auth
    Client --> Recipe
    Client --> User
    Client --> Root["GET / and GET /languages"]

    subgraph Auth[Auth — /auth]
        A1["POST /register<br/>Returns: 200 OK, emailSent"]
        A2["POST /verify-email<br/>Returns: 200 OK, session cookie"]
        A3["POST /verify-email/resend<br/>Returns: 200 OK, no body"]
        A4["POST /login<br/>Returns: 200 OK, message and session cookie"]
        A5["GET /google<br/>Returns: 302 Found, redirect to /oidc/google/login"]
        A6["POST /password-reset/request<br/>Returns: 200 OK, generic confirmation message"]
        A7["POST /password-reset/confirm<br/>Returns: 200 OK, sessions revoked"]
        A9["POST /google/link (signed in)"]
        A8["POST /logout<br/>Returns: 200 OK, message and cleared current session cookie"]
    end

    subgraph Recipe[Recipe — /recipe]
        R1["POST /<br/>Returns: 201 Created, recipeId and version"]
        R2["GET /{id}<br/>Returns: 200 OK, RecipeDTO"]
        R3["POST /{id}/images/presign<br/>Returns: 200 OK, array of upload grants"]
        R4["PUT /{id}<br/>Returns: 200 OK, new version"]
        R5["GET /search<br/>Returns: 200 OK, array of RecipeFeedItem and optional X-Next-Cursor header<br/>401 Unauthorized for ownOnly=true or likedOnly=true without a valid session"]
        R6["POST /{id}/like<br/>Returns: 200 OK, message"]
        R7["DELETE /{id}/like<br/>Returns: 200 OK, message"]
        R8["POST /{id}/made<br/>Returns: 200 OK, message"]
        R9["DELETE /{id}<br/>Returns: 204 No Content"]
        R11["GET /tags"]
        R12["GET /ingredients"]
        R10["PATCH /{id}/private<br/>Returns: 200 OK, message"]
    end

    subgraph User[User — /user]
        U1["GET /aboutme<br/>Returns: 200 OK, UserDTO"]
        U2["POST /password-reset/request<br/>Returns: 200 OK, no body"]
        U3["POST /delete<br/>Returns: 200 OK, no body"]
        U5["PATCH /language"]
        U4["DELETE /delete<br/>Returns: 200 OK, no body"]
    end
```

Endpoint paths are relative to their group prefix. See the [backend API documentation](rosemary-and-thyme-backend/README.md) for request bodies and response details.

## Recipe models

```mermaid
classDiagram
    class Recipe {
        +String id
        +String userId
        +String userName
        +Date createdDate
        +String language
        +String title
        +String description
        +number likes
        +number timesMade
        +boolean likedByViewer
        +number portions
        +String cookTime
        +number difficulty
        +String sideNote
        +Record~String, RecipeImage~ images
        +Record~String, Ingredient~ ingredients
        +Record~String, Instruction~ instructions
        +String[] ingredientsOrder
        +String[] instructionsOrder
        +String[] heroImagesOrder
        +boolean isPrivate
        +RecipeTag[] tags
        +String[] tagIds
        +number version
    }

    class RecipeDTO {
        +String id
        +String userId
        +String userName
        +String createdDate
        +String language
        +String title
        +String description
        +Int likes
        +Int timesMade
        +Boolean likedByViewer
        +Short portions
        +String cookTime
        +Short difficulty
        +String sideNote
        +Map~String, String~ images
        +Map~String, IngredientDTO~ ingredients
        +Map~String, InstructionDTO~ instructions
        +List~String~ ingredientsOrder
        +List~String~ instructionsOrder
        +List~String~ heroImagesOrder
        +Boolean isPrivate
        +List~RecipeTag~ tags
        +Long version
    }

    class Ingredient {
        +String id
        +String name
        +String unit
        +number amount
    }

    class IngredientDTO {
        +String id
        +String name
        +String unit
        +Double amount
    }

    class Instruction {
        +String id
        +String text
        +String[] images
    }

    class InstructionDTO {
        +String id
        +String text
        +List~String~ images
    }

    class RecipeImage {
        +String id
        +String? url
        +Blob? fileBlob
        +String? previewURL
    }

    Recipe "1" *-- "*" Ingredient : ingredients
    Recipe "1" *-- "*" Instruction : instructions
    Recipe "1" *-- "*" RecipeImage : images
    RecipeDTO "1" *-- "*" IngredientDTO : ingredients
    RecipeDTO "1" *-- "*" InstructionDTO : instructions
    Recipe .. RecipeDTO : normalized from the API response
```

Write requests send image IDs in `imageIds`. The recipe detail response sends an `images` object keyed by those same IDs, with a temporary URL as each value. The frontend converts those URLs into `RecipeImage` records.

## Data relationships

The [schema](rosemary-and-thyme-backend/db/schema.sql) stores identities, sessions
and tokens in `app_auth`. Recipe data and catalogs live in `public`.

```mermaid
erDiagram
    languages o|--o{ users : preference
    languages ||--o{ recipes : language
    users ||--o{ recipes : owns
    users ||--o{ sessions : opens
    users ||--o{ oauth_identities : links
    users ||--o| email_verification_tokens : verifies
    users ||--o| password_reset_tokens : resets
    users ||--o{ recipe_likes : likes
    recipes ||--o{ recipe_likes : receives
    recipes ||--o{ recipe_tags : carries
    tags ||--o{ recipe_tags : assigned
    parent_tags ||--o{ tags : groups
```

Ingredient entries live inside `recipes.content` as JSONB. The `ingredients`
catalog supports matching by language and name without a foreign key from
recipe entries. The `recipe_image_cleanup` queue can outlive a deleted recipe
and can also track uploads before the first save.

## Authentication

```mermaid
flowchart TD
    Register[Register with email] --> Code[Receive verification code]
    Code --> Verify[Submit email and code]
    Verify --> Session[Session cookie]
    Login[Email and password] --> Verified{Email verified?}
    Verified -->|Yes| Session
    Verified -->|No| CodeForm[Resume verification or resend]
    CodeForm --> Verify
    Google[Google sign-in] --> Callback[Google OIDC callback]
    Callback -->|Sign in or register| Session
    Session --> Link[Request Google linking]
    Link --> Callback
    Callback -->|Link intent| Check[Check original session and matching verified email]
    Check --> Linked[Attach identity]
    Forgot[Request password reset] --> Mail[Open emailed link]
    Mail --> Reset[Submit token and new password]
    Reset --> Revoke[Revoke sessions and verify email]
    Revoke --> Login
```

The Google callback is `/oidc/google/callback`. Linking starts from an
authenticated account. See the [API guide](rosemary-and-thyme-backend/README.md#google-sign-in-and-linking)
for sign-in and reset contracts.

## Saving a recipe

```mermaid
sequenceDiagram
    participant UI as Editor
    participant API as Ktor
    participant DB as PostgreSQL
    UI->>UI: Validate snapshot and upload new images
    alt New recipe with client UUID
        UI->>API: POST /recipe with full content
        API->>DB: Insert recipe, accept uploads and assign tags atomically
    else Existing recipe
        UI->>API: PUT /recipe/{id} with current version
        API->>DB: Update by owner and version, accept uploads and apply supplied tags
    end
    alt Write succeeded
        API-->>UI: Saved version
        UI->>UI: Record submitted snapshot
    else Duplicate ID or stale version
        API-->>UI: 409 Conflict
        UI->>UI: Keep local changes
    end
```

The first save creates the row. The API checks uploads before opening the write
transaction and checks the update version again in the write statement.

## Ingredient search

```mermaid
flowchart TD
    Write[Save recipe] --> Names[Normalize distinct full names]
    Names --> Public{Public recipe?}
    Public -->|Yes| Add[Add eligible unmatched names to catalog]
    Public -->|No| Match[Look up same-language candidates]
    Add --> Match
    Refresh[Daily refresh from stored content] --> Match
    Match --> Vector[Original names and candidates in ts_ingredients]
    Input[Search terms] --> Resolve[Keep original and optionally nearest alternative]
    Resolve --> Query[Combine required and optional groups]
    Query --> Results[Filter and rank recipes]
    Vector --> Results
```

Suggestions start at three characters. Free-text searches can use a nearest
alternative for unknown terms of at least four characters. Optional matches
rank first when required terms are present. See the [catalog rules](rosemary-and-thyme-backend/db/ingredients/README.md).

## Image lifecycle

```mermaid
flowchart TD
    Grant[Presign new image] --> Pending[PENDING]
    Pending --> Upload[Upload PNG directly to R2]
    Upload --> Save[Verified recipe save consumes pending entry]
    Save --> Read[API signs read URL and Worker checks token]
    Pending -->|Unused for 24 hours| Removed[REMOVED]
    Save -->|Image removed or recipe deleted| Grace[15 minute grace period]
    Grace --> Removed
    Removed --> Cleanup[Cleanup job deletes R2 object]
    Cleanup -->|Failure| Removed
    Cleanup -->|Success| Deleted[DELETED]
```

The first gallery image is the card cover. The [Worker](cloudfare-worker/src/index.ts)
reads `users/{userId}/recipes/{recipeId}/images/{imageId}` only after verifying
the token and matching its claims to the URL. See [upload requirements](rosemary-and-thyme-backend/README.md#recipe-image-uploads).
