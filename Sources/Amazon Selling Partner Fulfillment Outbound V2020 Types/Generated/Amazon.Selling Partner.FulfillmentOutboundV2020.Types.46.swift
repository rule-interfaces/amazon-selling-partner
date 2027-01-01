import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvalidReturnItem: Hashable, Sendable, JSON.Coded {
        @Named("sellerReturnItemId")
        public var sellerReturnItemId: String
        @Named("sellerFulfillmentOrderItemId")
        public var sellerFulfillmentOrderItemId: String
        @Named("invalidItemReason")
        public var invalidItemReason: Amazon.`Selling Partner`.FulfillmentOutboundV2020.InvalidItemReason

        public init(sellerReturnItemId: String, sellerFulfillmentOrderItemId: String, invalidItemReason: Amazon.`Selling Partner`.FulfillmentOutboundV2020.InvalidItemReason) {
            self.sellerReturnItemId = sellerReturnItemId
            self.sellerFulfillmentOrderItemId = sellerFulfillmentOrderItemId
            self.invalidItemReason = invalidItemReason
        }
    }
}
