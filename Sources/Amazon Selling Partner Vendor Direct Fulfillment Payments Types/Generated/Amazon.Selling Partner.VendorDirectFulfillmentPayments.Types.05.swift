import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxDetail: Hashable, Sendable, JSON.Coded {
        @Named("taxType")
        public var taxType: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TaxDetail.TaxType
        @Named("taxAmount")
        public var taxAmount: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Money
        @Named("taxRate")
        public var taxRate: String?
        @Named("taxableAmount")
        public var taxableAmount: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Money?

        public init(
            taxType: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TaxDetail.TaxType,
            taxAmount: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Money,
            taxRate: String? = nil,
            taxableAmount: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Money? = nil
        ) {
            self.taxType = taxType
            self.taxAmount = taxAmount
            self.taxRate = taxRate
            self.taxableAmount = taxableAmount
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TaxDetail.TaxType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CGST": .cgst
            case "SGST": .sgst
            case "CESS": .cess
            case "UTGST": .utgst
            case "IGST": .igst
            case "MwSt.": .mwSt
            case "PST": .pst
            case "TVA": .tva
            case "VAT": .vat
            case "GST": .gst
            case "ST": .st
            case "Consumption": .consumption
            case "MutuallyDefined": .mutuallyDefined
            case "DomesticVAT": .domesticVat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cgst: "CGST"
        case .sgst: "SGST"
        case .cess: "CESS"
        case .utgst: "UTGST"
        case .igst: "IGST"
        case .mwSt: "MwSt."
        case .pst: "PST"
        case .tva: "TVA"
        case .vat: "VAT"
        case .gst: "GST"
        case .st: "ST"
        case .consumption: "Consumption"
        case .mutuallyDefined: "MutuallyDefined"
        case .domesticVat: "DomesticVAT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TaxDetail {
    public enum TaxType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cgst
        case sgst
        case cess
        case utgst
        case igst
        case mwSt
        case pst
        case tva
        case vat
        case gst
        case st
        case consumption
        case mutuallyDefined
        case domesticVat
        case other(String)
    }
}
