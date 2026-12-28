import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Carton: Hashable, Sendable, JSON.Coded {
        @Named("cartonSequenceNumber")
        public var cartonSequenceNumber: String
        public var items: [Amazon.SellingPartner.VendorShipments.ContainerItem]
        @Named("cartonIdentifiers")
        public var cartonIdentifiers: [Amazon.SellingPartner.VendorShipments.ContainerIdentification]?
        public var dimensions: Amazon.SellingPartner.VendorShipments.Dimensions?
        public var weight: Amazon.SellingPartner.VendorShipments.Weight?
        @Named("trackingNumber")
        public var trackingNumber: String?

        public init(
            cartonSequenceNumber: String,
            items: [Amazon.SellingPartner.VendorShipments.ContainerItem],
            cartonIdentifiers: [Amazon.SellingPartner.VendorShipments.ContainerIdentification]? = nil,
            dimensions: Amazon.SellingPartner.VendorShipments.Dimensions? = nil,
            weight: Amazon.SellingPartner.VendorShipments.Weight? = nil,
            trackingNumber: String? = nil
        ) {
            self.cartonSequenceNumber = cartonSequenceNumber
            self.items = items
            self.cartonIdentifiers = cartonIdentifiers
            self.dimensions = dimensions
            self.weight = weight
            self.trackingNumber = trackingNumber
        }
    }
}
