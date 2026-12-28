import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Applicant: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("firstName")
        public var firstName: String?
        @Named("middleName")
        public var middleName: String?
        @Named("lastName")
        public var lastName: String?
        public var email: String?
        public var phone: String?
        public var address: Amazon.SellingPartner.Orders.CustomerAddress?

        public init(
            type: String,
            firstName: String? = nil,
            middleName: String? = nil,
            lastName: String? = nil,
            email: String? = nil,
            phone: String? = nil,
            address: Amazon.SellingPartner.Orders.CustomerAddress? = nil
        ) {
            self.type = type
            self.firstName = firstName
            self.middleName = middleName
            self.lastName = lastName
            self.email = email
            self.phone = phone
            self.address = address
        }
    }
}
