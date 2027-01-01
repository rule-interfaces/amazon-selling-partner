import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactInformation: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("phoneNumber")
        public var phoneNumber: String
        public var email: String?

        public init(name: String, phoneNumber: String, email: String? = nil) {
            self.name = name
            self.phoneNumber = phoneNumber
            self.email = email
        }
    }
}
