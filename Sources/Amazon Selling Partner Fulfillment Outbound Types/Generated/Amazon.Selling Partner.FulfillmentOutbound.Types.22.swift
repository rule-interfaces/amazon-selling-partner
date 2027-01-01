import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("addressLine1")
        public var addressLine1: String
        @Named("postalCode")
        public var postalCode: String
        @Named("countryCode")
        public var countryCode: String
        @Named("addressLine2")
        public var addressLine2: String?
        @Named("addressLine3")
        public var addressLine3: String?
        public var city: String?
        @Named("districtOrCounty")
        public var districtOrCounty: String?
        @Named("stateOrRegion")
        public var stateOrRegion: String?
        public var phone: String?
        public var email: String?

        public init(
            name: String,
            addressLine1: String,
            postalCode: String,
            countryCode: String,
            addressLine2: String? = nil,
            addressLine3: String? = nil,
            city: String? = nil,
            districtOrCounty: String? = nil,
            stateOrRegion: String? = nil,
            phone: String? = nil,
            email: String? = nil
        ) {
            self.name = name
            self.addressLine1 = addressLine1
            self.postalCode = postalCode
            self.countryCode = countryCode
            self.addressLine2 = addressLine2
            self.addressLine3 = addressLine3
            self.city = city
            self.districtOrCounty = districtOrCounty
            self.stateOrRegion = stateOrRegion
            self.phone = phone
            self.email = email
        }
    }
}
