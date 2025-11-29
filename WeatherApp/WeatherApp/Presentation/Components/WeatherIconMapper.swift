import Foundation

enum WeatherIconMapper {
    static func sfSymbol(for code: String) -> String {
        let normalized = code.lowercased()
        let mapping: [String: String] = [
            "01d": "sun.max.fill",
            "01n": "moon.stars.fill",
            "02d": "cloud.sun.fill",
            "02n": "cloud.moon.fill",
            "03d": "cloud.fill",
            "03n": "cloud.fill",
            "04d": "smoke.fill",
            "04n": "smoke.fill",
            "09d": "cloud.drizzle.fill",
            "09n": "cloud.drizzle.fill",
            "10d": "cloud.rain.fill",
            "10n": "cloud.rain.fill",
            "11d": "cloud.bolt.rain.fill",
            "11n": "cloud.bolt.rain.fill",
            "13d": "cloud.snow.fill",
            "13n": "cloud.snow.fill",
            "50d": "cloud.fog.fill",
            "50n": "cloud.fog.fill",
            "sunny": "sun.max.fill",
            "rain": "cloud.rain.fill",
            "snow": "cloud.snow.fill",
            "storm": "cloud.bolt.fill",
            "cloud": "cloud.fill"
        ]

        return mapping[normalized] ?? code
    }
}
