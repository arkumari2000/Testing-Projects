import Foundation

struct FetchCityWeatherListUseCase {
    private let repository: WeatherRepositoryProtocol

    init(repository: WeatherRepositoryProtocol) {
        self.repository = repository
    }

    func callAsFunction() async throws -> [CityWeather] {
        try await repository.fetchCityWeatherList()
    }
}
