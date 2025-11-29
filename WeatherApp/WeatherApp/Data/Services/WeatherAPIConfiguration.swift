import Foundation

struct WeatherAPIConfiguration {
    let baseURL: URL
    let apiKey: String?
    let apiKeyHeaderName: String
    let cityListPath: String
    let cityDetailPath: String
    let defaultQueryItems: [URLQueryItem]

    init(
        baseURL: URL,
        apiKey: String?,
        apiKeyHeaderName: String = "X-API-Key",
        cityListPath: String,
        cityDetailPath: String,
        defaultQueryItems: [URLQueryItem] = []
    ) {
        self.baseURL = baseURL
        self.apiKey = apiKey
        self.apiKeyHeaderName = apiKeyHeaderName
        self.cityListPath = cityListPath
        self.cityDetailPath = cityDetailPath
        self.defaultQueryItems = defaultQueryItems
    }

    static var live: WeatherAPIConfiguration {
        WeatherAPIConfiguration(
            baseURL: URL(string: "https://api.yourweatherprovider.com")!,
            apiKey: "REPLACE_WITH_REAL_KEY",
            cityListPath: "/cities",
            cityDetailPath: "/city",
            defaultQueryItems: []
        )
    }
}
