import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        @Named("addressLine1")
        public var addressLine1: String
        public var city: String
        @Named("countryCode")
        public var countryCode: String
        public var name: String
        @Named("postalCode")
        public var postalCode: String
        @Named("addressLine2")
        public var addressLine2: String?
        @Named("companyName")
        public var companyName: String?
        @Named("districtOrCounty")
        public var districtOrCounty: String?
        public var email: String?
        @Named("phoneNumber")
        public var phoneNumber: String?
        @Named("stateOrProvinceCode")
        public var stateOrProvinceCode: String?

        public init(
            addressLine1: String,
            city: String,
            countryCode: String,
            name: String,
            postalCode: String,
            addressLine2: String? = nil,
            companyName: String? = nil,
            districtOrCounty: String? = nil,
            email: String? = nil,
            phoneNumber: String? = nil,
            stateOrProvinceCode: String? = nil
        ) {
            self.addressLine1 = addressLine1
            self.city = city
            self.countryCode = countryCode
            self.name = name
            self.postalCode = postalCode
            self.addressLine2 = addressLine2
            self.companyName = companyName
            self.districtOrCounty = districtOrCounty
            self.email = email
            self.phoneNumber = phoneNumber
            self.stateOrProvinceCode = stateOrProvinceCode
        }
    }
}
