import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pallet: Hashable, Sendable, JSON.Coded {
        @Named("palletIdentifiers")
        public var palletIdentifiers: [Amazon.SellingPartner.VendorShipments.ContainerIdentification]
        public var tier: Int64?
        public var block: Int64?
        public var dimensions: Amazon.SellingPartner.VendorShipments.Dimensions?
        public var weight: Amazon.SellingPartner.VendorShipments.Weight?
        @Named("cartonReferenceDetails")
        public var cartonReferenceDetails: Amazon.SellingPartner.VendorShipments.CartonReferenceDetails?
        public var items: [Amazon.SellingPartner.VendorShipments.ContainerItem]?

        public init(
            palletIdentifiers: [Amazon.SellingPartner.VendorShipments.ContainerIdentification],
            tier: Int64? = nil,
            block: Int64? = nil,
            dimensions: Amazon.SellingPartner.VendorShipments.Dimensions? = nil,
            weight: Amazon.SellingPartner.VendorShipments.Weight? = nil,
            cartonReferenceDetails: Amazon.SellingPartner.VendorShipments.CartonReferenceDetails? = nil,
            items: [Amazon.SellingPartner.VendorShipments.ContainerItem]? = nil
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
