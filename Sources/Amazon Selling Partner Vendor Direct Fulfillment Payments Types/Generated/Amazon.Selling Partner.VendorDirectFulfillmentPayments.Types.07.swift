import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChargeDetails: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.ChargeDetails.TypeValue
        @Named("chargeAmount")
        public var chargeAmount: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Money
        @Named("taxDetails")
        public var taxDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TaxDetail]?

        public init(
            type: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.ChargeDetails.TypeValue,
            chargeAmount: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Money,
            taxDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TaxDetail]? = nil
        ) {
            self.type = type
            self.chargeAmount = chargeAmount
            self.taxDetails = taxDetails
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.ChargeDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GIFTWRAP": .giftwrap
            case "FULFILLMENT": .fulfillment
            case "MARKETINGINSERT": .marketinginsert
            case "PACKAGING": .packaging
            case "LOADING": .loading
            case "FREIGHTOUT": .freightout
            case "TAX_COLLECTED_AT_SOURCE": .taxCollectedAtSource
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .giftwrap: "GIFTWRAP"
        case .fulfillment: "FULFILLMENT"
        case .marketinginsert: "MARKETINGINSERT"
        case .packaging: "PACKAGING"
        case .loading: "LOADING"
        case .freightout: "FREIGHTOUT"
        case .taxCollectedAtSource: "TAX_COLLECTED_AT_SOURCE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.ChargeDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case giftwrap
        case fulfillment
        case marketinginsert
        case packaging
        case loading
        case freightout
        case taxCollectedAtSource
        case other(String)
    }
}
