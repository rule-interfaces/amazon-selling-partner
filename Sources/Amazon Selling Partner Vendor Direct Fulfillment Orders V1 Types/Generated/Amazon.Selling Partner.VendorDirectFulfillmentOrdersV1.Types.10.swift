import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItemAcknowledgement: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: String
        @Named("acknowledgedQuantity")
        public var acknowledgedQuantity: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.ItemQuantity
        @Named("buyerProductIdentifier")
        public var buyerProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?

        public init(
            itemSequenceNumber: String,
            acknowledgedQuantity: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.ItemQuantity,
            buyerProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil
        ) {
            self.itemSequenceNumber = itemSequenceNumber
            self.acknowledgedQuantity = acknowledgedQuantity
            self.buyerProductIdentifier = buyerProductIdentifier
            self.vendorProductIdentifier = vendorProductIdentifier
        }
    }
}
