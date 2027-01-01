import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPreference: Hashable, Sendable, JSON.Coded {
        @Named("paymentPreferencePaymentType")
        public var paymentPreferencePaymentType: Amazon.`Selling Partner`.SellerWallet.PaymentPreference.PaymentPreferencePaymentType
        public var value: JSON.Decimal

        public init(paymentPreferencePaymentType: Amazon.`Selling Partner`.SellerWallet.PaymentPreference.PaymentPreferencePaymentType, value: JSON.Decimal) {
            self.paymentPreferencePaymentType = paymentPreferencePaymentType
            self.value = value
        }
    }
}

extension Amazon.`Selling Partner`.SellerWallet.PaymentPreference.PaymentPreferencePaymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PERCENTAGE": .percentage
            case "AMOUNT": .amount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .percentage: "PERCENTAGE"
        case .amount: "AMOUNT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.SellerWallet.PaymentPreference {
    public enum PaymentPreferencePaymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case percentage
        case amount
        case other(String)
    }
}
