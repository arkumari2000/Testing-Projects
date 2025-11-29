import Foundation

struct DailyForecast: Identifiable, Hashable {
    let id = UUID()
    let date: Date
    let minTemperature: Double
    let maxTemperature: Double
    let iconCode: String
    let summary: String
}

extension DailyForecast {
    static let placeholderForecast: [DailyForecast] = (1...5).compactMap { offset in
        Calendar.current.date(byAdding: .day, value: offset, to: Date())
    }.enumerated().map { index, date in
        DailyForecast(
            date: date,
            minTemperature: Double.random(in: 15...20),
            maxTemperature: Double.random(in: 21...30),
            iconCode: index % 2 == 0 ? "cloud.sun.fill" : "sun.max.fill",
            summary: index % 2 == 0 ? "Cloudy" : "Sunny"
        )
    }
}
