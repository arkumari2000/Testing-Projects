import SwiftUI

struct WeatherIconView: View {
    let iconCode: String
    var size: CGFloat = 48

    var body: some View {
        Image(systemName: WeatherIconMapper.sfSymbol(for: iconCode))
            .symbolRenderingMode(.multicolor)
            .resizable()
            .scaledToFit()
            .frame(width: size, height: size)
            .padding(8)
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}
