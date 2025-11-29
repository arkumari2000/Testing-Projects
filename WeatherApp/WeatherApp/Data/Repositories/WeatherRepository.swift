import Foundation

protocol WeatherRepositoryProtocol {
    func fetchCityWeatherList() async throws -> [CityWeather]
    func fetchCityWeatherDetails(cityId: String) async throws -> CityWeather
}

struct WeatherRepository: WeatherRepositoryProtocol {
    private let service: WeatherAPIServiceProtocol

    init(service: WeatherAPIServiceProtocol) {
        self.service = service
    }

    func fetchCityWeatherList() async throws -> [CityWeather] {
        let dtos = try await service.fetchCityWeatherList()
        return dtos.map { $0.toDomain() }
    }

    func fetchCityWeatherDetails(cityId: String) async throws -> CityWeather {
        let dto = try await service.fetchCityWeatherDetails(cityId: cityId)
        return dto.toDomain()
    }
}
