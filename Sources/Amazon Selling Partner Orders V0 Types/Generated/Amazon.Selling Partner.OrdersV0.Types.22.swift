import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryPreferences: Hashable, Sendable, JSON.Coded {
        @Named("DropOffLocation")
        public var dropOffLocation: String?
        @Named("PreferredDeliveryTime")
        public var preferredDeliveryTime: Amazon.`Selling Partner`.OrdersV0.PreferredDeliveryTime?
        @Named("OtherAttributes")
        public var otherAttributes: [Amazon.`Selling Partner`.OrdersV0.DeliveryPreferences.OtherAttributes]?
        @Named("AddressInstructions")
        public var addressInstructions: String?

        public init(
            dropOffLocation: String? = nil,
            preferredDeliveryTime: Amazon.`Selling Partner`.OrdersV0.PreferredDeliveryTime? = nil,
            otherAttributes: [Amazon.`Selling Partner`.OrdersV0.DeliveryPreferences.OtherAttributes]? = nil,
            addressInstructions: String? = nil
        ) {
            self.dropOffLocation = dropOffLocation
            self.preferredDeliveryTime = preferredDeliveryTime
            self.otherAttributes = otherAttributes
            self.addressInstructions = addressInstructions
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.DeliveryPreferences.OtherAttributes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HAS_ACCESS_POINT": .hasAccessPoint
            case "PALLET_ENABLED": .palletEnabled
            case "PALLET_DISABLED": .palletDisabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hasAccessPoint: "HAS_ACCESS_POINT"
        case .palletEnabled: "PALLET_ENABLED"
        case .palletDisabled: "PALLET_DISABLED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.DeliveryPreferences {
    public enum OtherAttributes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hasAccessPoint
        case palletEnabled
        case palletDisabled
        case other(String)
    }
}
