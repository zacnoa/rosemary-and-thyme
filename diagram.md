# Architecture and Models

## Application Interaction

```mermaid
flowchart LR
    User[User] --> UI

    subgraph Frontend[Frontend]
        UI[UI] --> State[State Management]
        State --> API[API Client]
    end

    API --> REST

    subgraph Backend[Backend]
        REST[REST API] --> Service[Service Layer]
        REST --> Auth[Authentication Layer]
        Auth --> Service
        Service --> Postgres[(Postgres)]
    end
```

## Backend Endpoints

```mermaid
flowchart TB
    Client[Frontend / Client] --> Auth
    Client --> Recipe
    Client --> User

    subgraph Auth[Auth — /auth]
        A1["POST /register<br/>Returns: 200 OK, verificationId and emailSent"]
        A2["POST /verify-email<br/>Returns: 200 OK, session cookie"]
        A3["POST /verify-email/resend<br/>Returns: 200 OK, no body"]
        A4["POST /login<br/>Returns: 200 OK, message and session cookie"]
        A5["GET /google<br/>Returns: 302 Found, redirect to /oidc/google/login"]
        A6["POST /password-reset/request<br/>Returns: 200 OK, generic confirmation message"]
        A7["POST /password-reset/confirm<br/>Returns: 200 OK, session cookie"]
        A8["POST /logout<br/>Returns: 200 OK, message and cleared current session cookie"]
    end

    subgraph Recipe[Recipe — /recipe]
        R1["POST /<br/>Returns: 201 Created, recipeId of draft"]
        R2["GET /{id}<br/>Returns: 200 OK, RecipeDTO"]
        R3["POST /{id}/images/presign<br/>Returns: 200 OK, array of upload grants"]
        R4["PUT /{id}<br/>Returns: 200 OK, new version"]
        R5["GET /search<br/>Returns: 200 OK, array of RecipeFeedItem and optional X-Next-Cursor header<br/>401 Unauthorized for ownOnly=true without a valid session"]
        R6["POST /{id}/like<br/>Returns: 200 OK, message"]
        R7["DELETE /{id}/like<br/>Returns: 200 OK, message"]
        R8["POST /{id}/made<br/>Returns: 200 OK, message"]
        R9["DELETE /{id}<br/>Returns: 204 No Content"]
        R10["PATCH /{id}/private<br/>Returns: 200 OK, message"]
        R11["POST /{id}/complete<br/>Returns: 204 No Content"]
    end

    subgraph User[User — /user]
        U1["GET /aboutme<br/>Returns: 200 OK, UserDTO"]
        U2["POST /password-reset/request<br/>Returns: 200 OK, no body"]
        U3["POST /delete<br/>Returns: 200 OK, no body"]
        U4["DELETE /delete<br/>Returns: 200 OK, no body"]
    end
```

Endpoint paths are relative to their group prefix. See the [backend API documentation](rosemary-and-thyme-backend/README.md) for request bodies and response details.

## Recipe Models

```mermaid
classDiagram
    class Recipe {
        +String id
        +String userId
        +String userName
        +Date createdDate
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
        +boolean isDraft
        +number version
    }

    class RecipeDTO {
        +String id
        +String userId
        +String userName
        +String createdDate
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
        +Boolean isDraft
        +Long version
    }

    class Ingredient {
        +String id
        +String name
        +number amount
    }

    class IngredientDTO {
        +String id
        +String name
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
