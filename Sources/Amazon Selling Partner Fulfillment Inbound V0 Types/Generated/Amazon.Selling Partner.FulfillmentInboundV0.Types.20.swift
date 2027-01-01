import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("AddressLine1")
        public var addressLine1: String
        @Named("City")
        public var city: String
        @Named("StateOrProvinceCode")
        public var stateOrProvinceCode: String
        @Named("CountryCode")
        public var countryCode: String
        @Named("PostalCode")
        public var postalCode: String
        @Named("AddressLine2")
        public var addressLine2: String?
        @Named("DistrictOrCounty")
        public var districtOrCounty: String?

        public init(
            name: String,
            addressLine1: String,
            city: String,
            stateOrProvinceCode: String,
            countryCode: String,
            postalCode: String,
            addressLine2: String? = nil,
            districtOrCounty: String? = nil
        ) {
            self.name = name
            self.addressLine1 = addressLine1
            self.city = city
            self.stateOrProvinceCode = stateOrProvinceCode
            self.countryCode = countryCode
            self.postalCode = postalCode
            self.addressLine2 = addressLine2
            self.districtOrCounty = districtOrCounty
        }
    }
}
