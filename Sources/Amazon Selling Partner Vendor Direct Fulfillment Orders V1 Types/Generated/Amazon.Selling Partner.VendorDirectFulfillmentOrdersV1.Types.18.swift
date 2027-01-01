import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxDetails: Hashable, Sendable, JSON.Coded {
        @Named("taxAmount")
        public var taxAmount: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Money
        @Named("taxRate")
        public var taxRate: String?
        @Named("taxableAmount")
        public var taxableAmount: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Money?
        public var type: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.TaxDetails.TypeValue?

        public init(
            taxAmount: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Money,
            taxRate: String? = nil,
            taxableAmount: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Money? = nil,
            type: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.TaxDetails.TypeValue? = nil
        ) {
            self.taxAmount = taxAmount
            self.taxRate = taxRate
            self.taxableAmount = taxableAmount
            self.type = type
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.TaxDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONSUMPTION": .consumption
            case "GST": .gst
            case "MwSt.": .mwSt
            case "PST": .pst
            case "TOTAL": .total
            case "TVA": .tva
            case "VAT": .vat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .consumption: "CONSUMPTION"
        case .gst: "GST"
        case .mwSt: "MwSt."
        case .pst: "PST"
        case .total: "TOTAL"
        case .tva: "TVA"
        case .vat: "VAT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.TaxDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consumption
        case gst
        case mwSt
        case pst
        case total
        case tva
        case vat
        case other(String)
    }
}
