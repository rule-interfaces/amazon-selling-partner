import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Containers: Hashable, Sendable, JSON.Coded {
        @Named("containerType")
        public var containerType: Amazon.SellingPartner.VendorShipments.Containers.ContainerType
        @Named("containerIdentifiers")
        public var containerIdentifiers: [Amazon.SellingPartner.VendorShipments.ContainerIdentification]
        @Named("containerSequenceNumber")
        public var containerSequenceNumber: String?
        @Named("trackingNumber")
        public var trackingNumber: String?
        public var dimensions: Amazon.SellingPartner.VendorShipments.Dimensions?
        public var weight: Amazon.SellingPartner.VendorShipments.Weight?
        public var tier: Int64?
        public var block: Int64?
        @Named("innerContainersDetails")
        public var innerContainersDetails: Amazon.SellingPartner.VendorShipments.InnerContainersDetails?
        @Named("packedItems")
        public var packedItems: [Amazon.SellingPartner.VendorShipments.PackedItems]?

        public init(
            containerType: Amazon.SellingPartner.VendorShipments.Containers.ContainerType,
            containerIdentifiers: [Amazon.SellingPartner.VendorShipments.ContainerIdentification],
            containerSequenceNumber: String? = nil,
            trackingNumber: String? = nil,
            dimensions: Amazon.SellingPartner.VendorShipments.Dimensions? = nil,
            weight: Amazon.SellingPartner.VendorShipments.Weight? = nil,
            tier: Int64? = nil,
            block: Int64? = nil,
            innerContainersDetails: Amazon.SellingPartner.VendorShipments.InnerContainersDetails? = nil,
            packedItems: [Amazon.SellingPartner.VendorShipments.PackedItems]? = nil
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

extension Amazon.SellingPartner.VendorShipments.Containers.ContainerType {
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

extension Amazon.SellingPartner.VendorShipments.Containers {
    public enum ContainerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case carton
        case pallet
        case other(String)
    }
}
