public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactDetails: Hashable, Sendable, JSON.Coded {
        public var primary: Amazon.`Selling Partner`.SupplySources.ContactDetails.Primary?

        public init(primary: Amazon.`Selling Partner`.SupplySources.ContactDetails.Primary? = nil) {
            self.primary = primary
        }
    }
}

extension Amazon.`Selling Partner`.SupplySources.ContactDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Primary: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var phone: String?

        public init(email: String? = nil, phone: String? = nil) {
            self.email = email
            self.phone = phone
        }
    }
}
