import SwiftUI

struct CityRowView: View {
    let city: CityWeather

    var body: some View {
        HStack(spacing: 16) {
            WeatherIconView(iconCode: city.iconCode, size: 44)

            VStack(alignment: .leading, spacing: 4) {
                Text(city.name)
                    .font(.headline)
                Text(city.conditionDescription)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text(city.temperature.asTemperatureString)
                    .font(.title3.bold())
                HStack(spacing: 4) {
                    Text("L: \(city.minTemperature.asTemperatureString)")
                    Text("H: \(city.maxTemperature.asTemperatureString)")
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 8)
    }
}
