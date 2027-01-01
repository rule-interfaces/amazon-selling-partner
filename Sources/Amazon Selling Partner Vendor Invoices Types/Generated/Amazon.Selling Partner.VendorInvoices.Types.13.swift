import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("addressLine1")
        public var addressLine1: String
        @Named("countryCode")
        public var countryCode: String
        @Named("addressLine2")
        public var addressLine2: String?
        @Named("addressLine3")
        public var addressLine3: String?
        public var city: String?
        public var county: String?
        public var district: String?
        @Named("stateOrRegion")
        public var stateOrRegion: String?
        @Named("postalOrZipCode")
        public var postalOrZipCode: String?
        public var phone: String?

        public init(
            name: String,
            addressLine1: String,
            countryCode: String,
            addressLine2: String? = nil,
            addressLine3: String? = nil,
            city: String? = nil,
            county: String? = nil,
            district: String? = nil,
            stateOrRegion: String? = nil,
            postalOrZipCode: String? = nil,
            phone: String? = nil
        ) {
            self.name = name
            self.addressLine1 = addressLine1
            self.countryCode = countryCode
            self.addressLine2 = addressLine2
            self.addressLine3 = addressLine3
            self.city = city
            self.county = county
            self.district = district
            self.stateOrRegion = stateOrRegion
            self.postalOrZipCode = postalOrZipCode
            self.phone = phone
        }
    }
}
