import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FinanceRemittance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("relatedIdentifierName")
        public var relatedIdentifierName: Amazon.SellingPartner.FinanceRemittance.RelatedIdentifier.RelatedIdentifierName
        @Named("relatedIdentifierValue")
        public var relatedIdentifierValue: [String]

        public init(relatedIdentifierName: Amazon.SellingPartner.FinanceRemittance.RelatedIdentifier.RelatedIdentifierName, relatedIdentifierValue: [String]) {
            self.relatedIdentifierName = relatedIdentifierName
            self.relatedIdentifierValue = relatedIdentifierValue
        }
    }
}

extension Amazon.SellingPartner.FinanceRemittance.RelatedIdentifier.RelatedIdentifierName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VENDOR_CODE": .vendorCode
            case "PAYEE_CODE": .payeeCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .vendorCode: "VENDOR_CODE"
        case .payeeCode: "PAYEE_CODE"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.FinanceRemittance.RelatedIdentifier {
    public enum RelatedIdentifierName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vendorCode
        case payeeCode
        case other(String)
    }
}
