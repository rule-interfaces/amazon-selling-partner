import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseOrderItems: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: String
        @Named("shippedQuantity")
        public var shippedQuantity: Amazon.SellingPartner.VendorShipments.ItemQuantity
        @Named("buyerProductIdentifier")
        public var buyerProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?
        @Named("maximumRetailPrice")
        public var maximumRetailPrice: Amazon.SellingPartner.VendorShipments.Money?

        public init(
            itemSequenceNumber: String,
            shippedQuantity: Amazon.SellingPartner.VendorShipments.ItemQuantity,
            buyerProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil,
            maximumRetailPrice: Amazon.SellingPartner.VendorShipments.Money? = nil
        ) {
            self.itemSequenceNumber = itemSequenceNumber
            self.shippedQuantity = shippedQuantity
            self.buyerProductIdentifier = buyerProductIdentifier
            self.vendorProductIdentifier = vendorProductIdentifier
            self.maximumRetailPrice = maximumRetailPrice
        }
    }
}
