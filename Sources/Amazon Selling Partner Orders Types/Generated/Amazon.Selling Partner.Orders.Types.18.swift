import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerAddress: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("companyName")
        public var companyName: String?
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
        public var municipality: String?
        @Named("postalCode")
        public var postalCode: String?
        @Named("countryCode")
        public var countryCode: String?
        public var phone: String?
        @Named("extendedFields")
        public var extendedFields: Amazon.`Selling Partner`.Orders.AddressExtendedFields?
        @Named("addressType")
        public var addressType: String?

        public init(
            name: String? = nil,
            companyName: String? = nil,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressLine3: String? = nil,
            city: String? = nil,
            districtOrCounty: String? = nil,
            stateOrRegion: String? = nil,
            municipality: String? = nil,
            postalCode: String? = nil,
            countryCode: String? = nil,
            phone: String? = nil,
            extendedFields: Amazon.`Selling Partner`.Orders.AddressExtendedFields? = nil,
            addressType: String? = nil
        ) {
            self.name = name
            self.companyName = companyName
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.addressLine3 = addressLine3
            self.city = city
            self.districtOrCounty = districtOrCounty
            self.stateOrRegion = stateOrRegion
            self.municipality = municipality
            self.postalCode = postalCode
            self.countryCode = countryCode
            self.phone = phone
            self.extendedFields = extendedFields
            self.addressType = addressType
        }
    }
}
