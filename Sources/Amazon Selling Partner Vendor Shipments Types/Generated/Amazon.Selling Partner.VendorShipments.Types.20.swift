import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Containers: Hashable, Sendable, JSON.Coded {
        @Named("containerType")
        public var containerType: Amazon.`Selling Partner`.VendorShipments.Containers.ContainerType
        @Named("containerIdentifiers")
        public var containerIdentifiers: [Amazon.`Selling Partner`.VendorShipments.ContainerIdentification]
        @Named("containerSequenceNumber")
        public var containerSequenceNumber: String?
        @Named("trackingNumber")
        public var trackingNumber: String?
        public var dimensions: Amazon.`Selling Partner`.VendorShipments.Dimensions?
        public var weight: Amazon.`Selling Partner`.VendorShipments.Weight?
        public var tier: Int64?
        public var block: Int64?
        @Named("innerContainersDetails")
        public var innerContainersDetails: Amazon.`Selling Partner`.VendorShipments.InnerContainersDetails?
        @Named("packedItems")
        public var packedItems: [Amazon.`Selling Partner`.VendorShipments.PackedItems]?

        public init(
            containerType: Amazon.`Selling Partner`.VendorShipments.Containers.ContainerType,
            containerIdentifiers: [Amazon.`Selling Partner`.VendorShipments.ContainerIdentification],
            containerSequenceNumber: String? = nil,
            trackingNumber: String? = nil,
            dimensions: Amazon.`Selling Partner`.VendorShipments.Dimensions? = nil,
            weight: Amazon.`Selling Partner`.VendorShipments.Weight? = nil,
            tier: Int64? = nil,
            block: Int64? = nil,
            innerContainersDetails: Amazon.`Selling Partner`.VendorShipments.InnerContainersDetails? = nil,
            packedItems: [Amazon.`Selling Partner`.VendorShipments.PackedItems]? = nil
        ) {
            self.containerType = containerType
            self.containerIdentifiers = containerIdentifiers
            self.containerSequenceNumber = containerSequenceNumber
            self.trackingNumber = trackingNumber
            self.dimensions = dimensions
            self.weight = weight
            self.tier = tier
            self.block = block
            self.innerContainersDetails = innerContainersDetails
            self.packedItems = packedItems
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.Containers.ContainerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "carton": .carton
            case "pallet": .pallet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .carton: "carton"
        case .pallet: "pallet"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.Containers {
    public enum ContainerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case carton
        case pallet
        case other(String)
    }
}
