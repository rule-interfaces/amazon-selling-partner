import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetails: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderName")
        public var accountHolderName: String?
        @Named("paymentMethodId")
        public var paymentMethodId: String?
        public var tail: String?
        @Named("expiryDate")
        public var expiryDate: Amazon.`Selling Partner`.Transfers.ExpiryDate?
        @Named("countryCode")
        public var countryCode: String?
        @Named("paymentMethodType")
        public var paymentMethodType: Amazon.`Selling Partner`.Transfers.PaymentMethodDetails.PaymentMethodType?
        @Named("assignmentType")
        public var assignmentType: String?

        public init(
            accountHolderName: String? = nil,
            paymentMethodId: String? = nil,
            tail: String? = nil,
            expiryDate: Amazon.`Selling Partner`.Transfers.ExpiryDate? = nil,
            countryCode: String? = nil,
            paymentMethodType: Amazon.`Selling Partner`.Transfers.PaymentMethodDetails.PaymentMethodType? = nil,
            assignmentType: String? = nil
        ) {
            self.accountHolderName = accountHolderName
            self.paymentMethodId = paymentMethodId
            self.tail = tail
            self.expiryDate = expiryDate
            self.countryCode = countryCode
            self.paymentMethodType = paymentMethodType
            self.assignmentType = assignmentType
        }
    }
}

extension Amazon.`Selling Partner`.Transfers.PaymentMethodDetails.PaymentMethodType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BANK_ACCOUNT": .bankAccount
            case "CARD": .card
            case "SELLER_WALLET": .sellerWallet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccount: "BANK_ACCOUNT"
        case .card: "CARD"
        case .sellerWallet: "SELLER_WALLET"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Transfers.PaymentMethodDetails {
    public enum PaymentMethodType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case card
        case sellerWallet
        case other(String)
    }
}
