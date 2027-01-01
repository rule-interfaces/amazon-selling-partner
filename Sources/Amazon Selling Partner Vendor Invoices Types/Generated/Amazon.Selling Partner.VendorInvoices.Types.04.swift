import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentTerms: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.`Selling Partner`.VendorInvoices.PaymentTerms.TypeValue?
        @Named("discountPercent")
        public var discountPercent: String?
        @Named("discountDueDays")
        public var discountDueDays: Int64?
        @Named("netDueDays")
        public var netDueDays: Int64?

        public init(type: Amazon.`Selling Partner`.VendorInvoices.PaymentTerms.TypeValue? = nil, discountPercent: String? = nil, discountDueDays: Int64? = nil, netDueDays: Int64? = nil) {
            self.type = type
            self.discountPercent = discountPercent
            self.discountDueDays = discountDueDays
            self.netDueDays = netDueDays
        }
    }
}

extension Amazon.`Selling Partner`.VendorInvoices.PaymentTerms.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Basic": .basic
            case "EndOfMonth": .endOfMonth
            case "FixedDate": .fixedDate
            case "Proximo": .proximo
            case "PaymentDueUponReceiptOfInvoice": .paymentDueUponReceiptOfInvoice
            case "LetterofCredit": .letterofCredit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basic: "Basic"
        case .endOfMonth: "EndOfMonth"
        case .fixedDate: "FixedDate"
        case .proximo: "Proximo"
        case .paymentDueUponReceiptOfInvoice: "PaymentDueUponReceiptOfInvoice"
        case .letterofCredit: "LetterofCredit"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorInvoices.PaymentTerms {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case endOfMonth
        case fixedDate
        case proximo
        case paymentDueUponReceiptOfInvoice
        case letterofCredit
        case other(String)
    }
}
