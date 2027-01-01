import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        @Named("addressLine1")
        public var addressLine1: String
        @Named("stateOrRegion")
        public var stateOrRegion: String
        @Named("countryCode")
        public var countryCode: String
        public var name: String?
        @Named("addressLine2")
        public var addressLine2: String?
        @Named("addressLine3")
        public var addressLine3: String?
        public var city: String?
        public var county: String?
        public var district: String?
        @Named("postalCode")
        public var postalCode: String?
        public var phone: String?

        public init(
            addressLine1: String,
            stateOrRegion: String,
            countryCode: String,
            name: String? = nil,
            addressLine2: String? = nil,
            addressLine3: String? = nil,
            city: String? = nil,
            county: String? = nil,
            district: String? = nil,
            postalCode: String? = nil,
            phone: String? = nil
        ) {
            self.addressLine1 = addressLine1
            self.stateOrRegion = stateOrRegion
            self.countryCode = countryCode
            self.name = name
            self.addressLine2 = addressLine2
            self.addressLine3 = addressLine3
            self.city = city
            self.county = county
            self.district = district
            self.postalCode = postalCode
            self.phone = phone
        }
    }
}
