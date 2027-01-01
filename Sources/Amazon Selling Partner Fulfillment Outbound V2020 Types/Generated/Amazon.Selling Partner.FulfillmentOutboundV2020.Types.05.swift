import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateReturnItem: Hashable, Sendable, JSON.Coded {
        @Named("sellerReturnItemId")
        public var sellerReturnItemId: String
        @Named("sellerFulfillmentOrderItemId")
        public var sellerFulfillmentOrderItemId: String
        @Named("amazonShipmentId")
        public var amazonShipmentId: String
        @Named("returnReasonCode")
        public var returnReasonCode: String
        @Named("returnComment")
        public var returnComment: String?

        public init(sellerReturnItemId: String, sellerFulfillmentOrderItemId: String, amazonShipmentId: String, returnReasonCode: String, returnComment: String? = nil) {
            self.sellerReturnItemId = sellerReturnItemId
            self.sellerFulfillmentOrderItemId = sellerFulfillmentOrderItemId
            self.amazonShipmentId = amazonShipmentId
            self.returnReasonCode = returnReasonCode
            self.returnComment = returnComment
        }
    }
}
