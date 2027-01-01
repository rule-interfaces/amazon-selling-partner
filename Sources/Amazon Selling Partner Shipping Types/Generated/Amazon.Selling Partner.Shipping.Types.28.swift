import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentAddress: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("addressLine1")
        public var addressLine1: String?
        @Named("addressLine2")
        public var addressLine2: String?
        @Named("addressLine3")
        public var addressLine3: String?
        @Named("stateOrRegion")
        public var stateOrRegion: String?
        public var city: String?
        @Named("countryCode")
        public var countryCode: String?
        @Named("postalCode")
        public var postalCode: String?
        public var email: String?
        @Named("copyEmails")
        public var copyEmails: [String]?
        @Named("phoneNumber")
        public var phoneNumber: String?

        public init(
            name: String? = nil,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressLine3: String? = nil,
            stateOrRegion: String? = nil,
            city: String? = nil,
            countryCode: String? = nil,
            postalCode: String? = nil,
            email: String? = nil,
            copyEmails: [String]? = nil,
            phoneNumber: String? = nil
        ) {
            self.name = name
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.addressLine3 = addressLine3
            self.stateOrRegion = stateOrRegion
            self.city = city
            self.countryCode = countryCode
            self.postalCode = postalCode
            self.email = email
            self.copyEmails = copyEmails
            self.phoneNumber = phoneNumber
        }
    }
}
