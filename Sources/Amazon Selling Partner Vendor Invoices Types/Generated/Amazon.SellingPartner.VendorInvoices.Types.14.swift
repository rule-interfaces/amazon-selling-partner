import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxRegistrationDetails: Hashable, Sendable, JSON.Coded {
        @Named("taxRegistrationType")
        public var taxRegistrationType: Amazon.SellingPartner.VendorInvoices.TaxRegistrationDetails.TaxRegistrationType
        @Named("taxRegistrationNumber")
        public var taxRegistrationNumber: String

        public init(taxRegistrationType: Amazon.SellingPartner.VendorInvoices.TaxRegistrationDetails.TaxRegistrationType, taxRegistrationNumber: String) {
            self.taxRegistrationType = taxRegistrationType
            self.taxRegistrationNumber = taxRegistrationNumber
        }
    }
}

extension Amazon.SellingPartner.VendorInvoices.TaxRegistrationDetails.TaxRegistrationType {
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

extension Amazon.SellingPartner.VendorInvoices.TaxRegistrationDetails {
    public enum TaxRegistrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vat
        case gst
        case localTaxNumber
        case other(String)
    }
}
