import Foundation

struct CityWeatherDTO: Decodable {
    let id: String
    let name: String
    let temperature: Double
    let minTemperature: Double?
    let maxTemperature: Double?
    let humidity: Double?
    let conditionDescription: String?
    let iconCode: String?
    let forecast: [DailyForecastDTO]?

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case temperature = "temp"
        case minTemperature = "temp_min"
        case maxTemperature = "temp_max"
        case humidity
        case conditionDescription = "weather_description"
        case iconCode = "icon"
        case forecast = "forecast"
    }
}

struct DailyForecastDTO: Decodable {
    let timestamp: Date
    let minTemperature: Double
    let maxTemperature: Double
    let iconCode: String?
    let summary: String?

    enum CodingKeys: String, CodingKey {
        case timestamp = "date"
        case minTemperature = "temp_min"
        case maxTemperature = "temp_max"
        case iconCode = "icon"
        case summary = "description"
    }
}

extension CityWeatherDTO {
    func toDomain() -> CityWeather {
        CityWeather(
            id: id,
            name: name,
            temperature: temperature,
            minTemperature: minTemperature ?? temperature,
            maxTemperature: maxTemperature ?? temperature,
            humidity: humidity,
            conditionDescription: conditionDescription ?? "-",
            iconCode: iconCode ?? "cloud.fill",
            forecast: (forecast ?? []).map { $0.toDomain() }
        )
    }
}

extension DailyForecastDTO {
    func toDomain() -> DailyForecast {
        DailyForecast(
            date: timestamp,
            minTemperature: minTemperature,
            maxTemperature: maxTemperature,
            iconCode: iconCode ?? "cloud.fill",
            summary: summary ?? ""
        )
    }
}
