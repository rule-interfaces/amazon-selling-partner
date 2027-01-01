import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        @Named("addressLine1")
        public var addressLine1: String
        @Named("countryCode")
        public var countryCode: String
        public var name: String
        @Named("stateOrRegion")
        public var stateOrRegion: String
        @Named("addressLine2")
        public var addressLine2: String?
        @Named("addressLine3")
        public var addressLine3: String?
        public var city: String?
        public var county: String?
        public var district: String?
        @Named("phoneNumber")
        public var phoneNumber: String?
        @Named("postalCode")
        public var postalCode: String?

        public init(
            addressLine1: String,
            countryCode: String,
            name: String,
            stateOrRegion: String,
            addressLine2: String? = nil,
            addressLine3: String? = nil,
            city: String? = nil,
            county: String? = nil,
            district: String? = nil,
            phoneNumber: String? = nil,
            postalCode: String? = nil
        ) {
            self.addressLine1 = addressLine1
            self.countryCode = countryCode
            self.name = name
            self.stateOrRegion = stateOrRegion
            self.addressLine2 = addressLine2
            self.addressLine3 = addressLine3
            self.city = city
            self.county = county
            self.district = district
            self.phoneNumber = phoneNumber
            self.postalCode = postalCode
        }
    }
}
