import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var type: String?
        @Named("locationCode")
        public var locationCode: String?
        @Named("countryCode")
        public var countryCode: String?

        public init(type: String? = nil, locationCode: String? = nil, countryCode: String? = nil) {
            self.type = type
            self.locationCode = locationCode
            self.countryCode = countryCode
        }
    }
}
