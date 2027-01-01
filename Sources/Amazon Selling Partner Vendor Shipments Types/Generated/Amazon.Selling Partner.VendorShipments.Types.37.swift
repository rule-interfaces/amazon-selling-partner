import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackedItems: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: String?
        @Named("buyerProductIdentifier")
        public var buyerProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?
        @Named("packedQuantity")
        public var packedQuantity: Amazon.`Selling Partner`.VendorShipments.ItemQuantity?
        @Named("itemDetails")
        public var itemDetails: Amazon.`Selling Partner`.VendorShipments.PackageItemDetails?

        public init(
            itemSequenceNumber: String? = nil,
            buyerProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil,
            packedQuantity: Amazon.`Selling Partner`.VendorShipments.ItemQuantity? = nil,
            itemDetails: Amazon.`Selling Partner`.VendorShipments.PackageItemDetails? = nil
        ) {
            self.itemSequenceNumber = itemSequenceNumber
            self.buyerProductIdentifier = buyerProductIdentifier
            self.vendorProductIdentifier = vendorProductIdentifier
            self.packedQuantity = packedQuantity
            self.itemDetails = itemDetails
        }
    }
}
