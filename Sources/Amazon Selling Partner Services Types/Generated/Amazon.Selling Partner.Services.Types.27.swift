import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RangeCapacity: Hashable, Sendable, JSON.Coded {
        @Named("capacityType")
        public var capacityType: Amazon.`Selling Partner`.Services.RangeCapacity.CapacityType?
        public var slots: [Amazon.`Selling Partner`.Services.RangeSlot]?

        public init(capacityType: Amazon.`Selling Partner`.Services.RangeCapacity.CapacityType? = nil, slots: [Amazon.`Selling Partner`.Services.RangeSlot]? = nil) {
            self.capacityType = capacityType
            self.slots = slots
        }
    }
}

extension Amazon.`Selling Partner`.Services.RangeCapacity.CapacityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SCHEDULED_CAPACITY": .scheduledCapacity
            case "AVAILABLE_CAPACITY": .availableCapacity
            case "ENCUMBERED_CAPACITY": .encumberedCapacity
            case "RESERVED_CAPACITY": .reservedCapacity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduledCapacity: "SCHEDULED_CAPACITY"
        case .availableCapacity: "AVAILABLE_CAPACITY"
        case .encumberedCapacity: "ENCUMBERED_CAPACITY"
        case .reservedCapacity: "RESERVED_CAPACITY"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Services.RangeCapacity {
    public enum CapacityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduledCapacity
        case availableCapacity
        case encumberedCapacity
        case reservedCapacity
        case other(String)
    }
}
