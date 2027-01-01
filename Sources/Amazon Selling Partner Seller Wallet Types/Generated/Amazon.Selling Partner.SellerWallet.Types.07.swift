import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayeeContactInformation: Hashable, Sendable, JSON.Coded {
        @Named("payeeFirstName")
        public var payeeFirstName: String
        @Named("payeeLastName")
        public var payeeLastName: String
        @Named("addressLine1")
        public var addressLine1: String
        public var city: String
        public var state: String
        @Named("postalCode")
        public var postalCode: String
        @Named("countryCode")
        public var countryCode: String
        @Named("emailAddress")
        public var emailAddress: String
        @Named("phoneNumber")
        public var phoneNumber: String
        @Named("payeeEntityType")
        public var payeeEntityType: Amazon.`Selling Partner`.SellerWallet.PayeeContactInformation.PayeeEntityType
        @Named("payeeMiddleName")
        public var payeeMiddleName: String?
        @Named("addressLine2")
        public var addressLine2: String?
        public var country: String?

        public init(
            payeeFirstName: String,
            payeeLastName: String,
            addressLine1: String,
            city: String,
            state: String,
            postalCode: String,
            countryCode: String,
            emailAddress: String,
            phoneNumber: String,
            payeeEntityType: Amazon.`Selling Partner`.SellerWallet.PayeeContactInformation.PayeeEntityType,
            payeeMiddleName: String? = nil,
            addressLine2: String? = nil,
            country: String? = nil
        ) {
            self.payeeFirstName = payeeFirstName
            self.payeeLastName = payeeLastName
            self.addressLine1 = addressLine1
            self.city = city
            self.state = state
            self.postalCode = postalCode
            self.countryCode = countryCode
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
            self.payeeEntityType = payeeEntityType
            self.payeeMiddleName = payeeMiddleName
            self.addressLine2 = addressLine2
            self.country = country
        }
    }
}

extension Amazon.`Selling Partner`.SellerWallet.PayeeContactInformation.PayeeEntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDIVIDUAL": .individual
            case "BUSINESS": .business
            case "TAX_AUTHORITY": .taxAuthority
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .individual: "INDIVIDUAL"
        case .business: "BUSINESS"
        case .taxAuthority: "TAX_AUTHORITY"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.SellerWallet.PayeeContactInformation {
    public enum PayeeEntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case business
        case taxAuthority
        case other(String)
    }
}
