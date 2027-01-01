import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalDetails: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.`Selling Partner`.VendorInvoices.AdditionalDetails.TypeValue
        public var detail: String
        @Named("languageCode")
        public var languageCode: String?

        public init(type: Amazon.`Selling Partner`.VendorInvoices.AdditionalDetails.TypeValue, detail: String, languageCode: String? = nil) {
            self.type = type
            self.detail = detail
            self.languageCode = languageCode
        }
    }
}

extension Amazon.`Selling Partner`.VendorInvoices.AdditionalDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUR": .sur
            case "OCR": .ocr
            case "CartonCount": .cartonCount
            case "TaxExemptReason": .taxExemptReason
            case "LegalTerms": .legalTerms
            case "RegulatoryNote": .regulatoryNote
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sur: "SUR"
        case .ocr: "OCR"
        case .cartonCount: "CartonCount"
        case .taxExemptReason: "TaxExemptReason"
        case .legalTerms: "LegalTerms"
        case .regulatoryNote: "RegulatoryNote"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorInvoices.AdditionalDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sur
        case ocr
        case cartonCount
        case taxExemptReason
        case legalTerms
        case regulatoryNote
        case other(String)
    }
}
