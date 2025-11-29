import SwiftUI

struct CityListView: View {
    @StateObject private var viewModel: CityListViewModel
    @EnvironmentObject private var dependencies: AppDependencies
    @State private var searchText: String = ""
    @State private var navigationPath = NavigationPath()

    init(viewModel: CityListViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        NavigationStack(path: $navigationPath) {
            Group {
                if viewModel.cities.isEmpty && viewModel.isLoading {
                    ProgressView("Loading cities...")
                } else if viewModel.cities.isEmpty, let error = viewModel.errorMessage {
                    ErrorStateView(message: error) {
                        Task { await viewModel.loadCities(force: true) }
                    }
                } else {
                    List(filteredCities) { city in
                        NavigationLink(value: city) {
                            CityRowView(city: city)
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("City Weather")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    if let lastUpdated = viewModel.lastUpdated {
                        Text(lastUpdated, style: .time)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .task {
                await viewModel.loadCities(force: viewModel.cities.isEmpty)
            }
            .refreshable {
                await viewModel.refresh()
            }
            .searchable(text: $searchText, prompt: "Search city")
            .navigationDestination(for: CityWeather.self) { city in
                CityDetailView(
                    viewModel: CityDetailViewModel(
                        cityId: city.id,
                        initialCity: city,
                        fetchCityWeatherDetails: dependencies.fetchCityWeatherDetailsUseCase
                    )
                )
            }
        }
    }

    private var filteredCities: [CityWeather] {
        guard !searchText.isEmpty else { return viewModel.cities }
        return viewModel.cities.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }
}

struct CityListView_Previews: PreviewProvider {
    static var previews: some View {
        CityListView(
            viewModel: CityListViewModel(
                fetchCityWeatherList: FetchCityWeatherListUseCase(repository: MockWeatherRepository())
            )
        )
        .environmentObject(AppDependencies.preview)
    }
}
