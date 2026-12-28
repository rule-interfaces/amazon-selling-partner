import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerItem: Hashable, Sendable, JSON.Coded {
        @Named("itemReference")
        public var itemReference: String
        @Named("shippedQuantity")
        public var shippedQuantity: Amazon.SellingPartner.VendorShipments.ItemQuantity
        @Named("itemDetails")
        public var itemDetails: Amazon.SellingPartner.VendorShipments.ItemDetails?

        public init(itemReference: String, shippedQuantity: Amazon.SellingPartner.VendorShipments.ItemQuantity, itemDetails: Amazon.SellingPartner.VendorShipments.ItemDetails? = nil) {
            self.itemReference = itemReference
            self.shippedQuantity = shippedQuantity
            self.itemDetails = itemDetails
        }
    }
}
