import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pallet: Hashable, Sendable, JSON.Coded {
        @Named("palletIdentifiers")
        public var palletIdentifiers: [Amazon.`Selling Partner`.VendorShipments.ContainerIdentification]
        public var tier: Int64?
        public var block: Int64?
        public var dimensions: Amazon.`Selling Partner`.VendorShipments.Dimensions?
        public var weight: Amazon.`Selling Partner`.VendorShipments.Weight?
        @Named("cartonReferenceDetails")
        public var cartonReferenceDetails: Amazon.`Selling Partner`.VendorShipments.CartonReferenceDetails?
        public var items: [Amazon.`Selling Partner`.VendorShipments.ContainerItem]?

        public init(
            palletIdentifiers: [Amazon.`Selling Partner`.VendorShipments.ContainerIdentification],
            tier: Int64? = nil,
            block: Int64? = nil,
            dimensions: Amazon.`Selling Partner`.VendorShipments.Dimensions? = nil,
            weight: Amazon.`Selling Partner`.VendorShipments.Weight? = nil,
            cartonReferenceDetails: Amazon.`Selling Partner`.VendorShipments.CartonReferenceDetails? = nil,
            items: [Amazon.`Selling Partner`.VendorShipments.ContainerItem]? = nil
        ) {
            self.palletIdentifiers = palletIdentifiers
            self.tier = tier
            self.block = block
            self.dimensions = dimensions
            self.weight = weight
            self.cartonReferenceDetails = cartonReferenceDetails
            self.items = items
        }
    }
}
