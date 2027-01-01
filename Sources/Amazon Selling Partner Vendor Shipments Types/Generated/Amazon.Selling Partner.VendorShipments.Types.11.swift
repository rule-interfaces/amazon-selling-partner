import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Carton: Hashable, Sendable, JSON.Coded {
        @Named("cartonSequenceNumber")
        public var cartonSequenceNumber: String
        public var items: [Amazon.`Selling Partner`.VendorShipments.ContainerItem]
        @Named("cartonIdentifiers")
        public var cartonIdentifiers: [Amazon.`Selling Partner`.VendorShipments.ContainerIdentification]?
        public var dimensions: Amazon.`Selling Partner`.VendorShipments.Dimensions?
        public var weight: Amazon.`Selling Partner`.VendorShipments.Weight?
        @Named("trackingNumber")
        public var trackingNumber: String?

        public init(
            cartonSequenceNumber: String,
            items: [Amazon.`Selling Partner`.VendorShipments.ContainerItem],
            cartonIdentifiers: [Amazon.`Selling Partner`.VendorShipments.ContainerIdentification]? = nil,
            dimensions: Amazon.`Selling Partner`.VendorShipments.Dimensions? = nil,
            weight: Amazon.`Selling Partner`.VendorShipments.Weight? = nil,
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
