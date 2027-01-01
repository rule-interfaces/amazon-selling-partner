import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseOrderItems: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: String
        @Named("shippedQuantity")
        public var shippedQuantity: Amazon.`Selling Partner`.VendorShipments.ItemQuantity
        @Named("buyerProductIdentifier")
        public var buyerProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?
        @Named("maximumRetailPrice")
        public var maximumRetailPrice: Amazon.`Selling Partner`.VendorShipments.Money?

        public init(
            itemSequenceNumber: String,
            shippedQuantity: Amazon.`Selling Partner`.VendorShipments.ItemQuantity,
            buyerProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil,
            maximumRetailPrice: Amazon.`Selling Partner`.VendorShipments.Money? = nil
        ) {
            self.itemSequenceNumber = itemSequenceNumber
            self.shippedQuantity = shippedQuantity
            self.buyerProductIdentifier = buyerProductIdentifier
            self.vendorProductIdentifier = vendorProductIdentifier
            self.maximumRetailPrice = maximumRetailPrice
        }
    }
}
