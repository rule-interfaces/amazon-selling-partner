import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackedItem: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: Int64
        @Named("packedQuantity")
        public var packedQuantity: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ItemQuantity
        @Named("buyerProductIdentifier")
        public var buyerProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?

        public init(
            itemSequenceNumber: Int64,
            packedQuantity: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ItemQuantity,
            buyerProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil
        ) {
            self.itemSequenceNumber = itemSequenceNumber
            self.packedQuantity = packedQuantity
            self.buyerProductIdentifier = buyerProductIdentifier
            self.vendorProductIdentifier = vendorProductIdentifier
        }
    }
}
