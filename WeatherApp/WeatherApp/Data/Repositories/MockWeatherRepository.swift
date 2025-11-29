import Foundation

struct MockWeatherRepository: WeatherRepositoryProtocol {
    func fetchCityWeatherList() async throws -> [CityWeather] {
        CityWeather.previewList
    }

    func fetchCityWeatherDetails(cityId: String) async throws -> CityWeather {
        guard let city = CityWeather.previewList.first(where: { $0.id == cityId }) else {
            return CityWeather.placeholder
        }
        return city
    }
}

extension CityWeather {
    static let previewList: [CityWeather] = [
        CityWeather(
            id: "1",
            name: "San Francisco",
            temperature: 18,
            minTemperature: 14,
            maxTemperature: 21,
            humidity: 72,
            conditionDescription: "Foggy",
            iconCode: "cloud.fog.fill",
            forecast: DailyForecast.placeholderForecast
        ),
        CityWeather(
            id: "2",
            name: "London",
            temperature: 12,
            minTemperature: 9,
            maxTemperature: 15,
            humidity: 80,
            conditionDescription: "Cloudy",
            iconCode: "cloud.fill",
            forecast: DailyForecast.placeholderForecast
        ),
        CityWeather(
            id: "3",
            name: "New York",
            temperature: 23,
            minTemperature: 19,
            maxTemperature: 26,
            humidity: 60,
            conditionDescription: "Sunny",
            iconCode: "sun.max.fill",
            forecast: DailyForecast.placeholderForecast
        )
    ]
}
