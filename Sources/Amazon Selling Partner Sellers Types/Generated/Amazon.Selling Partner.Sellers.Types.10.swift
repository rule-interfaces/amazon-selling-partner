import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Sellers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        @Named("addressLine1")
        public var addressLine1: String
        @Named("countryCode")
        public var countryCode: String
        @Named("addressLine2")
        public var addressLine2: String?
        @Named("stateOrProvinceCode")
        public var stateOrProvinceCode: String?
        public var city: String?
        @Named("postalCode")
        public var postalCode: String?

        public init(addressLine1: String, countryCode: String, addressLine2: String? = nil, stateOrProvinceCode: String? = nil, city: String? = nil, postalCode: String? = nil) {
            self.addressLine1 = addressLine1
            self.countryCode = countryCode
            self.addressLine2 = addressLine2
            self.stateOrProvinceCode = stateOrProvinceCode
            self.city = city
            self.postalCode = postalCode
        }
    }
}
