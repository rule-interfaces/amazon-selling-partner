import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentPreview: Hashable, Sendable, JSON.Coded {
        @Named("shippingSpeedCategory")
        public var shippingSpeedCategory: Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentPreview.ShippingSpeedCategory
        @Named("isFulfillable")
        public var isFulfillable: Bool
        @Named("scheduledDeliveryInfo")
        public var scheduledDeliveryInfo: Amazon.`Selling Partner`.FulfillmentOutboundV2020.ScheduledDeliveryInfo?
        @Named("isCODCapable")
        public var isCodCapable: Bool?
        @Named("estimatedShippingWeight")
        public var estimatedShippingWeight: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Weight?
        @Named("estimatedFees")
        public var estimatedFees: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.Fee]?
        @Named("fulfillmentPreviewShipments")
        public var fulfillmentPreviewShipments: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentPreviewShipment]?
        @Named("unfulfillablePreviewItems")
        public var unfulfillablePreviewItems: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.UnfulfillablePreviewItem]?
        @Named("orderUnfulfillableReasons")
        public var orderUnfulfillableReasons: [String]?
        @Named("marketplaceId")
        public var marketplaceId: String?
        @Named("featureConstraints")
        public var featureConstraints: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings]?

        public init(
            shippingSpeedCategory: Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentPreview.ShippingSpeedCategory,
            isFulfillable: Bool,
            scheduledDeliveryInfo: Amazon.`Selling Partner`.FulfillmentOutboundV2020.ScheduledDeliveryInfo? = nil,
            isCodCapable: Bool? = nil,
            estimatedShippingWeight: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Weight? = nil,
            estimatedFees: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.Fee]? = nil,
            fulfillmentPreviewShipments: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentPreviewShipment]? = nil,
            unfulfillablePreviewItems: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.UnfulfillablePreviewItem]? = nil,
            orderUnfulfillableReasons: [String]? = nil,
            marketplaceId: String? = nil,
            featureConstraints: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings]? = nil
        ) {
            self.shippingSpeedCategory = shippingSpeedCategory
            self.isFulfillable = isFulfillable
            self.scheduledDeliveryInfo = scheduledDeliveryInfo
            self.isCodCapable = isCodCapable
            self.estimatedShippingWeight = estimatedShippingWeight
            self.estimatedFees = estimatedFees
            self.fulfillmentPreviewShipments = fulfillmentPreviewShipments
            self.unfulfillablePreviewItems = unfulfillablePreviewItems
            self.orderUnfulfillableReasons = orderUnfulfillableReasons
            self.marketplaceId = marketplaceId
            self.featureConstraints = featureConstraints
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentPreview.ShippingSpeedCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Standard": .standard
            case "Expedited": .expedited
            case "Priority": .priority
            case "ScheduledDelivery": .scheduledDelivery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "Standard"
        case .expedited: "Expedited"
        case .priority: "Priority"
        case .scheduledDelivery: "ScheduledDelivery"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentPreview {
    public enum ShippingSpeedCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case expedited
        case priority
        case scheduledDelivery
        case other(String)
    }
}
