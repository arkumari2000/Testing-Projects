import Foundation

struct FetchCityWeatherDetailsUseCase {
    private let repository: WeatherRepositoryProtocol

    init(repository: WeatherRepositoryProtocol) {
        self.repository = repository
    }

    func callAsFunction(cityId: String) async throws -> CityWeather {
        try await repository.fetchCityWeatherDetails(cityId: cityId)
    }
}
