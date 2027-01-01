import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentPreviewItem: Hashable, Sendable, JSON.Coded {
        @Named("sellerSku")
        public var sellerSku: String
        public var quantity: Int32
        @Named("sellerFulfillmentOrderItemId")
        public var sellerFulfillmentOrderItemId: String
        @Named("estimatedShippingWeight")
        public var estimatedShippingWeight: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Weight?
        @Named("shippingWeightCalculationMethod")
        public var shippingWeightCalculationMethod: Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentPreviewItem.ShippingWeightCalculationMethod?

        public init(
            sellerSku: String,
            quantity: Int32,
            sellerFulfillmentOrderItemId: String,
            estimatedShippingWeight: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Weight? = nil,
            shippingWeightCalculationMethod: Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentPreviewItem.ShippingWeightCalculationMethod? = nil
        ) {
            self.sellerSku = sellerSku
            self.quantity = quantity
            self.sellerFulfillmentOrderItemId = sellerFulfillmentOrderItemId
            self.estimatedShippingWeight = estimatedShippingWeight
            self.shippingWeightCalculationMethod = shippingWeightCalculationMethod
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentPreviewItem.ShippingWeightCalculationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Package": .package
            case "Dimensional": .dimensional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .package: "Package"
        case .dimensional: "Dimensional"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentPreviewItem {
    public enum ShippingWeightCalculationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case package
        case dimensional
        case other(String)
    }
}
