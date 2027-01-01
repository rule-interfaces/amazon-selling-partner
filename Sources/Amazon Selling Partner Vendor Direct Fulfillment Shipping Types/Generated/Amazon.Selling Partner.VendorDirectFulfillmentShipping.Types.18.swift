import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxRegistrationDetails: Hashable, Sendable, JSON.Coded {
        @Named("taxRegistrationNumber")
        public var taxRegistrationNumber: String
        @Named("taxRegistrationType")
        public var taxRegistrationType: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.TaxRegistrationDetails.TaxRegistrationType?
        @Named("taxRegistrationAddress")
        public var taxRegistrationAddress: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Address?
        @Named("taxRegistrationMessages")
        public var taxRegistrationMessages: String?

        public init(
            taxRegistrationNumber: String,
            taxRegistrationType: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.TaxRegistrationDetails.TaxRegistrationType? = nil,
            taxRegistrationAddress: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Address? = nil,
            taxRegistrationMessages: String? = nil
        ) {
            self.taxRegistrationNumber = taxRegistrationNumber
            self.taxRegistrationType = taxRegistrationType
            self.taxRegistrationAddress = taxRegistrationAddress
            self.taxRegistrationMessages = taxRegistrationMessages
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.TaxRegistrationDetails.TaxRegistrationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VAT": .vat
            case "GST": .gst
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .vat: "VAT"
        case .gst: "GST"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.TaxRegistrationDetails {
    public enum TaxRegistrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vat
        case gst
        case other(String)
    }
}
