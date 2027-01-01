import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFulfillmentOrderItem: Hashable, Sendable, JSON.Coded {
        @Named("sellerFulfillmentOrderItemId")
        public var sellerFulfillmentOrderItemId: String
        public var quantity: Int32
        @Named("sellerSku")
        public var sellerSku: String?
        @Named("giftMessage")
        public var giftMessage: String?
        @Named("displayableComment")
        public var displayableComment: String?
        @Named("fulfillmentNetworkSku")
        public var fulfillmentNetworkSku: String?
        @Named("orderItemDisposition")
        public var orderItemDisposition: String?
        @Named("perUnitDeclaredValue")
        public var perUnitDeclaredValue: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money?
        @Named("perUnitPrice")
        public var perUnitPrice: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money?
        @Named("perUnitTax")
        public var perUnitTax: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money?

        public init(
            sellerFulfillmentOrderItemId: String,
            quantity: Int32,
            sellerSku: String? = nil,
            giftMessage: String? = nil,
            displayableComment: String? = nil,
            fulfillmentNetworkSku: String? = nil,
            orderItemDisposition: String? = nil,
            perUnitDeclaredValue: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money? = nil,
            perUnitPrice: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money? = nil,
            perUnitTax: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money? = nil
        ) {
            self.sellerFulfillmentOrderItemId = sellerFulfillmentOrderItemId
            self.quantity = quantity
            self.sellerSku = sellerSku
            self.giftMessage = giftMessage
            self.displayableComment = displayableComment
            self.fulfillmentNetworkSku = fulfillmentNetworkSku
            self.orderItemDisposition = orderItemDisposition
            self.perUnitDeclaredValue = perUnitDeclaredValue
            self.perUnitPrice = perUnitPrice
            self.perUnitTax = perUnitTax
        }
    }
}
