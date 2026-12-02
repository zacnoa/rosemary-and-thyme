import { ErrorWithStatus } from "./routeError"

/**
 * Creates an error with an enumerable HTTP status for SSR hydration.
 *
 * @param status - HTTP response status.
 * @returns The error carrying the response status.
 */
export function createHttpError(status: number): Error {
  const error: Error & Partial<ErrorWithStatus> = new Error(
    `Request failed with HTTP ${status}`,
  )
  error.status = status
  return error
}
