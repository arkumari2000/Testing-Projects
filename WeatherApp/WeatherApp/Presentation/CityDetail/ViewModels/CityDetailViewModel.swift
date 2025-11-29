import Foundation

@MainActor
final class CityDetailViewModel: ObservableObject {
    @Published private(set) var city: CityWeather
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let cityId: String
    private let fetchCityWeatherDetails: FetchCityWeatherDetailsUseCase

    init(
        cityId: String,
        initialCity: CityWeather? = nil,
        fetchCityWeatherDetails: FetchCityWeatherDetailsUseCase
    ) {
        self.cityId = cityId
        self.city = initialCity ?? CityWeather.placeholder
        self.fetchCityWeatherDetails = fetchCityWeatherDetails
    }

    func load(force: Bool = false) async {
        guard !isLoading || force else { return }
        isLoading = true
        errorMessage = nil
        do {
            city = try await fetchCityWeatherDetails(cityId: cityId)
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
