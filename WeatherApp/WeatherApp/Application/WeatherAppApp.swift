import SwiftUI

@main
struct WeatherAppApp: App {
    @StateObject private var dependencies = AppDependencies.live

    var body: some Scene {
        WindowGroup {
            CityListView(
                viewModel: CityListViewModel(
                    fetchCityWeatherList: dependencies.fetchCityWeatherListUseCase
                )
            )
            .environmentObject(dependencies)
        }
    }
}
