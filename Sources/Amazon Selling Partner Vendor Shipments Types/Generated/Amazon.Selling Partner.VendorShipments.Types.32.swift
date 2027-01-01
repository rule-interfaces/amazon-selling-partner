import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerItem: Hashable, Sendable, JSON.Coded {
        @Named("itemReference")
        public var itemReference: String
        @Named("shippedQuantity")
        public var shippedQuantity: Amazon.`Selling Partner`.VendorShipments.ItemQuantity
        @Named("itemDetails")
        public var itemDetails: Amazon.`Selling Partner`.VendorShipments.ItemDetails?

        public init(itemReference: String, shippedQuantity: Amazon.`Selling Partner`.VendorShipments.ItemQuantity, itemDetails: Amazon.`Selling Partner`.VendorShipments.ItemDetails? = nil) {
            self.itemReference = itemReference
            self.shippedQuantity = shippedQuantity
            self.itemDetails = itemDetails
        }
    }
}
