import SwiftUI

struct CityDetailView: View {
    @StateObject private var viewModel: CityDetailViewModel
    @State private var isShowingAlert = false

    init(viewModel: CityDetailViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                heroSection
                metricsSection
                forecastSection
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 32)
        }
        .background(LinearGradient(
            colors: [.blue.opacity(0.6), .indigo.opacity(0.4)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        ).ignoresSafeArea())
        .navigationTitle(viewModel.city.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                if viewModel.isLoading {
                    ProgressView()
                }
            }
        }
        .task {
            await viewModel.load()
        }
        .refreshable {
            await viewModel.load(force: true)
        }
        .onChange(of: viewModel.errorMessage) { newValue in
            isShowingAlert = newValue != nil
        }
        .alert("Unable to load", isPresented: $isShowingAlert, presenting: viewModel.errorMessage) { _ in
            Button("Retry") {
                Task { await viewModel.load(force: true) }
            }
        } message: { message in
            Text(message)
        }
    }

    private var heroSection: some View {
        VStack(spacing: 16) {
            WeatherIconView(iconCode: viewModel.city.iconCode, size: 96)
            Text(viewModel.city.temperature.asTemperatureString)
                .font(.system(size: 64, weight: .bold, design: .rounded))
            Text(viewModel.city.conditionDescription)
                .font(.title3)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(24)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 32, style: .continuous))
    }

    private var metricsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Today")
                .font(.title2.bold())
            HStack(spacing: 12) {
                WeatherMetricView(
                    title: "Low",
                    value: viewModel.city.minTemperature.asTemperatureString,
                    icon: "thermometer.snowflake"
                )
                WeatherMetricView(
                    title: "High",
                    value: viewModel.city.maxTemperature.asTemperatureString,
                    icon: "thermometer.sun"
                )
            }
            HStack(spacing: 12) {
                WeatherMetricView(
                    title: "Humidity",
                    value: humidityText,
                    icon: "humidity"
                )
                WeatherMetricView(
                    title: "Feels Like",
                    value: feelsLikeText,
                    icon: "thermometer"
                )
            }
        }
    }

    private var forecastSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("5-Day Forecast")
                .font(.title2.bold())
            if viewModel.city.forecast.isEmpty {
                Text("No forecast data yet")
                    .foregroundStyle(.secondary)
            } else {
                ForEach(Array(viewModel.city.forecast.prefix(5))) { forecast in
                    ForecastCardView(forecast: forecast)
                }
            }
        }
    }

    private var humidityText: String {
        guard let humidity = viewModel.city.humidity else { return "--" }
        return String(format: "%.0f%%", humidity)
    }

    private var feelsLikeText: String {
        let feelsLike = (viewModel.city.maxTemperature + viewModel.city.minTemperature) / 2
        return feelsLike.asTemperatureString
    }
}

struct CityDetailView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            CityDetailView(
                viewModel: CityDetailViewModel(
                    cityId: "1",
                    initialCity: CityWeather.placeholder,
                    fetchCityWeatherDetails: FetchCityWeatherDetailsUseCase(repository: MockWeatherRepository())
                )
            )
        }
    }
}
