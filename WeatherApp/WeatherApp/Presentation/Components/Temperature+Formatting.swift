import Foundation

extension Double {
    var asTemperatureString: String {
        String(format: "%.0f°", self)
    }
}
