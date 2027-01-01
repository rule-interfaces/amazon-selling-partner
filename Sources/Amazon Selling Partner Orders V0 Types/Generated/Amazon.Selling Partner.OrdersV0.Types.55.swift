import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoCoordinates: Hashable, Sendable, JSON.Coded {
        @Named("Latitude")
        public var latitude: Double?
        @Named("Longitude")
        public var longitude: Double?

        public init(latitude: Double? = nil, longitude: Double? = nil) {
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}
