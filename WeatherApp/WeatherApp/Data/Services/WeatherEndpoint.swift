import Foundation

enum WeatherEndpoint {
    case cityList
    case cityDetail(id: String)

    func urlRequest(configuration: WeatherAPIConfiguration) throws -> URLRequest {
        var url = configuration.baseURL
        let path: String
        var queryItems = configuration.defaultQueryItems

        switch self {
        case .cityList:
            path = configuration.cityListPath
        case let .cityDetail(id):
            path = configuration.cityDetailPath
            queryItems.append(URLQueryItem(name: "id", value: id))
        }

        let cleanPath = path.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
        url = url.appendingPathComponent(cleanPath)

        guard var components = URLComponents(url: url, resolvingAgainstBaseURL: false) else {
            throw WeatherAPIError.invalidURL
        }

        if !queryItems.isEmpty {
            components.queryItems = queryItems
        }

        guard let finalURL = components.url else {
            throw WeatherAPIError.invalidURL
        }

        var request = URLRequest(url: finalURL)
        request.httpMethod = "GET"

        if let apiKey = configuration.apiKey {
            request.addValue(apiKey, forHTTPHeaderField: configuration.apiKeyHeaderName)
        }

        return request
    }
}
