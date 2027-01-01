import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariablePrecisionAddress: Hashable, Sendable, JSON.Coded {
        @Named("postalCode")
        public var postalCode: String
        @Named("countryCode")
        public var countryCode: String
        @Named("addressLine1")
        public var addressLine1: String?
        @Named("addressLine2")
        public var addressLine2: String?
        @Named("addressLine3")
        public var addressLine3: String?
        public var city: String?
        @Named("districtOrCounty")
        public var districtOrCounty: String?
        @Named("stateOrRegion")
        public var stateOrRegion: String?

        public init(
            postalCode: String,
            countryCode: String,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressLine3: String? = nil,
            city: String? = nil,
            districtOrCounty: String? = nil,
            stateOrRegion: String? = nil
        ) {
            self.postalCode = postalCode
            self.countryCode = countryCode
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.addressLine3 = addressLine3
            self.city = city
            self.districtOrCounty = districtOrCounty
            self.stateOrRegion = stateOrRegion
        }
    }
}
