import Foundation

@MainActor
final class CityListViewModel: ObservableObject {
    @Published var cities: [CityWeather] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var lastUpdated: Date?

    private let fetchCityWeatherList: FetchCityWeatherListUseCase

    init(fetchCityWeatherList: FetchCityWeatherListUseCase) {
        self.fetchCityWeatherList = fetchCityWeatherList
    }

    func loadCities(force: Bool = false) async {
        guard !isLoading else { return }
        if cities.isEmpty || force {
            await fetch(forceRefresh: force)
        }
    }

    func refresh() async {
        await fetch(forceRefresh: true)
    }

    private func fetch(forceRefresh: Bool) async {
        isLoading = true
        errorMessage = nil
        do {
            let cities = try await fetchCityWeatherList()
            self.cities = cities.sorted(by: { $0.name < $1.name })
            lastUpdated = Date()
        } catch {
            errorMessage = error.localizedDescription
            if !forceRefresh && !cities.isEmpty {
                // keep old data, show banner via errorMessage
            }
        }
        isLoading = false
    }
}
