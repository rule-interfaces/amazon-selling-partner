import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("AddressLine1")
        public var addressLine1: String
        @Named("Email")
        public var email: String
        @Named("City")
        public var city: String
        @Named("PostalCode")
        public var postalCode: String
        @Named("CountryCode")
        public var countryCode: String
        @Named("Phone")
        public var phone: String
        @Named("AddressLine2")
        public var addressLine2: String?
        @Named("AddressLine3")
        public var addressLine3: String?
        @Named("DistrictOrCounty")
        public var districtOrCounty: String?
        @Named("StateOrProvinceCode")
        public var stateOrProvinceCode: String?

        public init(
            name: String,
            addressLine1: String,
            email: String,
            city: String,
            postalCode: String,
            countryCode: String,
            phone: String,
            addressLine2: String? = nil,
            addressLine3: String? = nil,
            districtOrCounty: String? = nil,
            stateOrProvinceCode: String? = nil
        ) {
            self.name = name
            self.addressLine1 = addressLine1
            self.email = email
            self.city = city
            self.postalCode = postalCode
            self.countryCode = countryCode
            self.phone = phone
            self.addressLine2 = addressLine2
            self.addressLine3 = addressLine3
            self.districtOrCounty = districtOrCounty
            self.stateOrProvinceCode = stateOrProvinceCode
        }
    }
}
