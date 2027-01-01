import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: Int64
        @Named("shippedQuantity")
        public var shippedQuantity: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ItemQuantity
        @Named("buyerProductIdentifier")
        public var buyerProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?

        public init(
            itemSequenceNumber: Int64,
            shippedQuantity: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ItemQuantity,
            buyerProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil
        ) {
            self.itemSequenceNumber = itemSequenceNumber
            self.shippedQuantity = shippedQuantity
            self.buyerProductIdentifier = buyerProductIdentifier
            self.vendorProductIdentifier = vendorProductIdentifier
        }
    }
}
