import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxRegistrationDetail: Hashable, Sendable, JSON.Coded {
        @Named("taxRegistrationNumber")
        public var taxRegistrationNumber: String
        @Named("taxRegistrationType")
        public var taxRegistrationType: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TaxRegistrationDetail.TaxRegistrationType?
        @Named("taxRegistrationAddress")
        public var taxRegistrationAddress: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Address?
        @Named("taxRegistrationMessage")
        public var taxRegistrationMessage: String?

        public init(
            taxRegistrationNumber: String,
            taxRegistrationType: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TaxRegistrationDetail.TaxRegistrationType? = nil,
            taxRegistrationAddress: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Address? = nil,
            taxRegistrationMessage: String? = nil
        ) {
            self.taxRegistrationNumber = taxRegistrationNumber
            self.taxRegistrationType = taxRegistrationType
            self.taxRegistrationAddress = taxRegistrationAddress
            self.taxRegistrationMessage = taxRegistrationMessage
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TaxRegistrationDetail.TaxRegistrationType {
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

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TaxRegistrationDetail {
    public enum TaxRegistrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vat
        case gst
        case localTaxNumber
        case other(String)
    }
}
