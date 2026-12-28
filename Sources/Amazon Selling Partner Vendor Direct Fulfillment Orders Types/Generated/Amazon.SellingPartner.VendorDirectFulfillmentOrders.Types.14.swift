import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxRegistrationDetails: Hashable, Sendable, JSON.Coded {
        @Named("taxRegistrationNumber")
        public var taxRegistrationNumber: String
        @Named("taxRegistrationType")
        public var taxRegistrationType: Amazon.SellingPartner.VendorDirectFulfillmentOrders.TaxRegistrationDetails.TaxRegistrationType?
        @Named("taxRegistrationAddress")
        public var taxRegistrationAddress: Amazon.SellingPartner.VendorDirectFulfillmentOrders.Address?
        @Named("taxRegistrationMessages")
        public var taxRegistrationMessages: String?

        public init(
            taxRegistrationNumber: String,
            taxRegistrationType: Amazon.SellingPartner.VendorDirectFulfillmentOrders.TaxRegistrationDetails.TaxRegistrationType? = nil,
            taxRegistrationAddress: Amazon.SellingPartner.VendorDirectFulfillmentOrders.Address? = nil,
            taxRegistrationMessages: String? = nil
        ) {
            self.taxRegistrationNumber = taxRegistrationNumber
            self.taxRegistrationType = taxRegistrationType
            self.taxRegistrationAddress = taxRegistrationAddress
            self.taxRegistrationMessages = taxRegistrationMessages
        }
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders.TaxRegistrationDetails.TaxRegistrationType {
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

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders.TaxRegistrationDetails {
    public enum TaxRegistrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vat
        case gst
        case other(String)
    }
}
