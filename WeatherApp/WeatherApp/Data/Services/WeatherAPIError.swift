import Foundation

enum WeatherAPIError: LocalizedError {
    case invalidURL
    case invalidResponse
    case statusCode(Int)
    case decoding

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid API URL"
        case .invalidResponse:
            return "Unexpected server response"
        case let .statusCode(code):
            return "Request failed with status code \(code)"
        case .decoding:
            return "Unable to decode weather data"
        }
    }
}
