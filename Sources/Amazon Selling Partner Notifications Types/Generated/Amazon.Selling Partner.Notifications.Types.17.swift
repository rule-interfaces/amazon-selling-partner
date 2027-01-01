import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventFilter: Hashable, Sendable, JSON.Coded {
        @Named("eventFilterType")
        public var eventFilterType: Amazon.`Selling Partner`.Notifications.EventFilter.EventFilterType
        @Named("aggregationSettings")
        public var aggregationSettings: Amazon.`Selling Partner`.Notifications.AggregationSettings?
        @Named("marketplaceIds")
        public var marketplaceIds: [String]?
        @Named("orderChangeTypes")
        public var orderChangeTypes: [Amazon.`Selling Partner`.Notifications.EventFilter.OrderChangeTypes]?
        @Named("trackingIdentifier")
        public var trackingIdentifier: Amazon.`Selling Partner`.Notifications.TrackingIdentifier?

        public init(
            eventFilterType: Amazon.`Selling Partner`.Notifications.EventFilter.EventFilterType,
            aggregationSettings: Amazon.`Selling Partner`.Notifications.AggregationSettings? = nil,
            marketplaceIds: [String]? = nil,
            orderChangeTypes: [Amazon.`Selling Partner`.Notifications.EventFilter.OrderChangeTypes]? = nil,
            trackingIdentifier: Amazon.`Selling Partner`.Notifications.TrackingIdentifier? = nil
        ) {
            self.eventFilterType = eventFilterType
            self.aggregationSettings = aggregationSettings
            self.marketplaceIds = marketplaceIds
            self.orderChangeTypes = orderChangeTypes
            self.trackingIdentifier = trackingIdentifier
        }
    }
}

extension Amazon.`Selling Partner`.Notifications.EventFilter.OrderChangeTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BuyerRequestedChange": .buyerRequestedChange
            case "DeliveryTipChange": .deliveryTipChange
            case "OrderStatusChange": .orderStatusChange
            case "PreFulfillmentStatusChange": .preFulfillmentStatusChange
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buyerRequestedChange: "BuyerRequestedChange"
        case .deliveryTipChange: "DeliveryTipChange"
        case .orderStatusChange: "OrderStatusChange"
        case .preFulfillmentStatusChange: "PreFulfillmentStatusChange"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Notifications.EventFilter.EventFilterType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANY_OFFER_CHANGED": .anyOfferChanged
            case "ORDER_CHANGE": .orderChange
            case "SHIPMENT_TRACKING_MILESTONE_CHANGED": .shipmentTrackingMilestoneChanged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anyOfferChanged: "ANY_OFFER_CHANGED"
        case .orderChange: "ORDER_CHANGE"
        case .shipmentTrackingMilestoneChanged: "SHIPMENT_TRACKING_MILESTONE_CHANGED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Notifications.EventFilter {
    public enum OrderChangeTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyerRequestedChange
        case deliveryTipChange
        case orderStatusChange
        case preFulfillmentStatusChange
        case other(String)
    }
}

extension Amazon.`Selling Partner`.Notifications.EventFilter {
    public enum EventFilterType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anyOfferChanged
        case orderChange
        case shipmentTrackingMilestoneChanged
        case other(String)
    }
}
