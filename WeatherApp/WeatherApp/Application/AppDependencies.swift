import Foundation

@MainActor
final class AppDependencies: ObservableObject {
    let fetchCityWeatherListUseCase: FetchCityWeatherListUseCase
    let fetchCityWeatherDetailsUseCase: FetchCityWeatherDetailsUseCase

    init(
        fetchCityWeatherListUseCase: FetchCityWeatherListUseCase,
        fetchCityWeatherDetailsUseCase: FetchCityWeatherDetailsUseCase
    ) {
        self.fetchCityWeatherListUseCase = fetchCityWeatherListUseCase
        self.fetchCityWeatherDetailsUseCase = fetchCityWeatherDetailsUseCase
    }

    static var live: AppDependencies {
        let configuration = WeatherAPIConfiguration.live
        let service = WeatherAPIService(configuration: configuration)
        let repository = WeatherRepository(service: service)

        return AppDependencies(
            fetchCityWeatherListUseCase: FetchCityWeatherListUseCase(repository: repository),
            fetchCityWeatherDetailsUseCase: FetchCityWeatherDetailsUseCase(repository: repository)
        )
    }

    static var preview: AppDependencies {
        let repository = MockWeatherRepository()
        return AppDependencies(
            fetchCityWeatherListUseCase: FetchCityWeatherListUseCase(repository: repository),
            fetchCityWeatherDetailsUseCase: FetchCityWeatherDetailsUseCase(repository: repository)
        )
    }
}
