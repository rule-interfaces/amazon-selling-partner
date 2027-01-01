import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentInformation: Hashable, Sendable, JSON.Coded {
        @Named("PaymentMethod")
        public var paymentMethod: Amazon.`Selling Partner`.ShipmentInvoicing.PaymentInformation.PaymentMethod?
        @Named("AcquirerId")
        public var acquirerId: String?
        @Named("CardBrand")
        public var cardBrand: String?
        @Named("PaymentValue")
        public var paymentValue: Amazon.`Selling Partner`.ShipmentInvoicing.Money?
        @Named("AuthorizationCode")
        public var authorizationCode: String?

        public init(
            paymentMethod: Amazon.`Selling Partner`.ShipmentInvoicing.PaymentInformation.PaymentMethod? = nil,
            acquirerId: String? = nil,
            cardBrand: String? = nil,
            paymentValue: Amazon.`Selling Partner`.ShipmentInvoicing.Money? = nil,
            authorizationCode: String? = nil
        ) {
            self.paymentMethod = paymentMethod
            self.acquirerId = acquirerId
            self.cardBrand = cardBrand
            self.paymentValue = paymentValue
            self.authorizationCode = authorizationCode
        }
    }
}

extension Amazon.`Selling Partner`.ShipmentInvoicing.PaymentInformation.PaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CreditCard": .creditCard
            case "DebitCard": .debitCard
            case "Pix": .pix
            case "BankSlip": .bankSlip
            case "GiftCard": .giftCard
            case "Other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creditCard: "CreditCard"
        case .debitCard: "DebitCard"
        case .pix: "Pix"
        case .bankSlip: "BankSlip"
        case .giftCard: "GiftCard"
        case .other: "Other"
        case .otherValue(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ShipmentInvoicing.PaymentInformation {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creditCard
        case debitCard
        case pix
        case bankSlip
        case giftCard
        case other
        case otherValue(String)
    }
}
