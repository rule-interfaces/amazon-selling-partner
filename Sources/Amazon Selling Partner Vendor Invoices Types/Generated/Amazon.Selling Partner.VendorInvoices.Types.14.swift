import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxRegistrationDetails: Hashable, Sendable, JSON.Coded {
        @Named("taxRegistrationType")
        public var taxRegistrationType: Amazon.`Selling Partner`.VendorInvoices.TaxRegistrationDetails.TaxRegistrationType
        @Named("taxRegistrationNumber")
        public var taxRegistrationNumber: String

        public init(taxRegistrationType: Amazon.`Selling Partner`.VendorInvoices.TaxRegistrationDetails.TaxRegistrationType, taxRegistrationNumber: String) {
            self.taxRegistrationType = taxRegistrationType
            self.taxRegistrationNumber = taxRegistrationNumber
        }
    }
}

extension Amazon.`Selling Partner`.VendorInvoices.TaxRegistrationDetails.TaxRegistrationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VAT": .vat
            case "GST": .gst
            case "LocalTaxNumber": .localTaxNumber
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .vat: "VAT"
        case .gst: "GST"
        case .localTaxNumber: "LocalTaxNumber"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorInvoices.TaxRegistrationDetails {
    public enum TaxRegistrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vat
        case gst
        case localTaxNumber
        case other(String)
    }
}
