import Foundation

protocol WeatherAPIServiceProtocol {
    func fetchCityWeatherList() async throws -> [CityWeatherDTO]
    func fetchCityWeatherDetails(cityId: String) async throws -> CityWeatherDTO
}

struct WeatherAPIService: WeatherAPIServiceProtocol {
    private let configuration: WeatherAPIConfiguration
    private let session: URLSession
    private let decoder: JSONDecoder

    init(configuration: WeatherAPIConfiguration, session: URLSession = .shared) {
        self.configuration = configuration
        self.session = session
        self.decoder = WeatherAPIService.makeDecoder()
    }

    func fetchCityWeatherList() async throws -> [CityWeatherDTO] {
        let request = try WeatherEndpoint.cityList.urlRequest(configuration: configuration)
        let data = try await perform(request: request)

        if let response = try? decoder.decode(CityWeatherListResponseDTO.self, from: data) {
            return response.items
        }

        return try decoder.decode([CityWeatherDTO].self, from: data)
    }

    func fetchCityWeatherDetails(cityId: String) async throws -> CityWeatherDTO {
        let request = try WeatherEndpoint.cityDetail(id: cityId).urlRequest(configuration: configuration)
        let data = try await perform(request: request)
        return try decoder.decode(CityWeatherDTO.self, from: data)
    }

    private func perform(request: URLRequest) async throws -> Data {
        let (data, response) = try await session.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw WeatherAPIError.invalidResponse
        }

        guard (200..<300).contains(httpResponse.statusCode) else {
            throw WeatherAPIError.statusCode(httpResponse.statusCode)
        }

        return data
    }

    private static func makeDecoder() -> JSONDecoder {
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        decoder.dateDecodingStrategy = .custom { decoder in
            let container = try decoder.singleValueContainer()
            if let timeInterval = try? container.decode(Double.self) {
                return Date(timeIntervalSince1970: timeInterval)
            }
            let stringValue = try container.decode(String.self)
            if let timestamp = ISO8601DateFormatter().date(from: stringValue) {
                return timestamp
            }
            throw WeatherAPIError.decoding
        }
        return decoder
    }
}

private struct CityWeatherListResponseDTO: Decodable {
    let items: [CityWeatherDTO]

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: DynamicCodingKeys.self)
        if let embeddedKey = container.allKeys.first,
           var nested = try? container.nestedUnkeyedContainer(forKey: embeddedKey) {
            var results: [CityWeatherDTO] = []
            while !nested.isAtEnd {
                if let item = try? nested.decode(CityWeatherDTO.self) {
                    results.append(item)
                }
            }
            items = results
            return
        }

        var topLevel = try decoder.unkeyedContainer()
        var results: [CityWeatherDTO] = []
        while !topLevel.isAtEnd {
            if let value = try? topLevel.decode(CityWeatherDTO.self) {
                results.append(value)
            }
        }
        items = results
    }
}

private struct DynamicCodingKeys: CodingKey {
    var stringValue: String
    init?(stringValue: String) { self.stringValue = stringValue }

    var intValue: Int?
    init?(intValue: Int) { self.intValue = intValue; stringValue = "\(intValue)" }
}
