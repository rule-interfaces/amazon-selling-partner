public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropOffLocation: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DropOffLocation.TypeValue
        public var attributes: [String: String]?

        public init(type: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DropOffLocation.TypeValue, attributes: [String: String]? = nil) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.DropOffLocation.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FRONT_DOOR": .frontDoor
            case "DELIVERY_BOX": .deliveryBox
            case "GAS_METER_BOX": .gasMeterBox
            case "BICYCLE_BASKET": .bicycleBasket
            case "GARAGE": .garage
            case "RECEPTIONIST": .receptionist
            case "FALLBACK_NEIGHBOR_DELIVERY": .fallbackNeighborDelivery
            case "DO_NOT_LEAVE_UNATTENDED": .doNotLeaveUnattended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .frontDoor: "FRONT_DOOR"
        case .deliveryBox: "DELIVERY_BOX"
        case .gasMeterBox: "GAS_METER_BOX"
        case .bicycleBasket: "BICYCLE_BASKET"
        case .garage: "GARAGE"
        case .receptionist: "RECEPTIONIST"
        case .fallbackNeighborDelivery: "FALLBACK_NEIGHBOR_DELIVERY"
        case .doNotLeaveUnattended: "DO_NOT_LEAVE_UNATTENDED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.DropOffLocation {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case frontDoor
        case deliveryBox
        case gasMeterBox
        case bicycleBasket
        case garage
        case receptionist
        case fallbackNeighborDelivery
        case doNotLeaveUnattended
        case other(String)
    }
}
