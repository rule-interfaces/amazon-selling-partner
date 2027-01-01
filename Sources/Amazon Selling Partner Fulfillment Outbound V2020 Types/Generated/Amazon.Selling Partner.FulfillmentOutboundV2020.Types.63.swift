import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnfulfillablePreviewItem: Hashable, Sendable, JSON.Coded {
        @Named("sellerSku")
        public var sellerSku: String
        public var quantity: Int32
        @Named("sellerFulfillmentOrderItemId")
        public var sellerFulfillmentOrderItemId: String
        @Named("itemUnfulfillableReasons")
        public var itemUnfulfillableReasons: [String]?

        public init(sellerSku: String, quantity: Int32, sellerFulfillmentOrderItemId: String, itemUnfulfillableReasons: [String]? = nil) {
            self.sellerSku = sellerSku
            self.quantity = quantity
            self.sellerFulfillmentOrderItemId = sellerFulfillmentOrderItemId
            self.itemUnfulfillableReasons = itemUnfulfillableReasons
        }
    }
}
