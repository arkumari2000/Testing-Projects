import SwiftUI

struct ForecastCardView: View {
    let forecast: DailyForecast

    private static let dayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE"
        return formatter
    }()

    var body: some View {
        HStack(spacing: 16) {
            VStack(alignment: .leading) {
                Text(Self.dayFormatter.string(from: forecast.date))
                    .font(.headline)
                Text(forecast.summary)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            WeatherIconView(iconCode: forecast.iconCode, size: 36)

            VStack(alignment: .trailing) {
                Text("H: \(forecast.maxTemperature.asTemperatureString)")
                Text("L: \(forecast.minTemperature.asTemperatureString)")
                    .foregroundStyle(.secondary)
            }
            .font(.subheadline)
        }
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}
