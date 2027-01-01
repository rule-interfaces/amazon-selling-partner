import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFulfillmentOrderItem: Hashable, Sendable, JSON.Coded {
        @Named("sellerSku")
        public var sellerSku: String
        @Named("sellerFulfillmentOrderItemId")
        public var sellerFulfillmentOrderItemId: String
        public var quantity: Int32
        @Named("giftMessage")
        public var giftMessage: String?
        @Named("displayableComment")
        public var displayableComment: String?
        @Named("fulfillmentNetworkSku")
        public var fulfillmentNetworkSku: String?
        @Named("perUnitDeclaredValue")
        public var perUnitDeclaredValue: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money?
        @Named("perUnitPrice")
        public var perUnitPrice: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money?
        @Named("perUnitTax")
        public var perUnitTax: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money?

        public init(
            sellerSku: String,
            sellerFulfillmentOrderItemId: String,
            quantity: Int32,
            giftMessage: String? = nil,
            displayableComment: String? = nil,
            fulfillmentNetworkSku: String? = nil,
            perUnitDeclaredValue: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money? = nil,
            perUnitPrice: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money? = nil,
            perUnitTax: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money? = nil
        ) {
            self.sellerSku = sellerSku
            self.sellerFulfillmentOrderItemId = sellerFulfillmentOrderItemId
            self.quantity = quantity
            self.giftMessage = giftMessage
            self.displayableComment = displayableComment
            self.fulfillmentNetworkSku = fulfillmentNetworkSku
            self.perUnitDeclaredValue = perUnitDeclaredValue
            self.perUnitPrice = perUnitPrice
            self.perUnitTax = perUnitTax
        }
    }
}
