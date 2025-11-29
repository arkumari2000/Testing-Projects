import Foundation

struct CityWeather: Identifiable, Hashable {
    let id: String
    let name: String
    let temperature: Double
    let minTemperature: Double
    let maxTemperature: Double
    let humidity: Double?
    let conditionDescription: String
    let iconCode: String
    let forecast: [DailyForecast]
}

extension CityWeather {
    static let placeholder = CityWeather(
        id: UUID().uuidString,
        name: "Sample City",
        temperature: 22,
        minTemperature: 18,
        maxTemperature: 26,
        humidity: 65,
        conditionDescription: "Partly cloudy",
        iconCode: "cloud.sun.fill",
        forecast: DailyForecast.placeholderForecast
    )
}
