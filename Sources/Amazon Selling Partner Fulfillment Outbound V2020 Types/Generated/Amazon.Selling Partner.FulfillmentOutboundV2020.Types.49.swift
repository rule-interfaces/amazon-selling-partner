public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentOrderItem: Hashable, Sendable, JSON.Coded {
        @Named("sellerSku")
        public var sellerSku: String
        @Named("sellerFulfillmentOrderItemId")
        public var sellerFulfillmentOrderItemId: String
        public var quantity: Int32
        @Named("cancelledQuantity")
        public var cancelledQuantity: Int32
        @Named("unfulfillableQuantity")
        public var unfulfillableQuantity: Int32
        @Named("giftMessage")
        public var giftMessage: String?
        @Named("displayableComment")
        public var displayableComment: String?
        @Named("fulfillmentNetworkSku")
        public var fulfillmentNetworkSku: String?
        @Named("orderItemDisposition")
        public var orderItemDisposition: String?
        @Named("estimatedShipDate")
        public var estimatedShipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("estimatedArrivalDate")
        public var estimatedArrivalDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("perUnitPrice")
        public var perUnitPrice: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money?
        @Named("perUnitTax")
        public var perUnitTax: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money?
        @Named("perUnitDeclaredValue")
        public var perUnitDeclaredValue: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money?

        public init(
            sellerSku: String,
            sellerFulfillmentOrderItemId: String,
            quantity: Int32,
            cancelledQuantity: Int32,
            unfulfillableQuantity: Int32,
            giftMessage: String? = nil,
            displayableComment: String? = nil,
            fulfillmentNetworkSku: String? = nil,
            orderItemDisposition: String? = nil,
            estimatedShipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            estimatedArrivalDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            perUnitPrice: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money? = nil,
            perUnitTax: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money? = nil,
            perUnitDeclaredValue: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money? = nil
        ) {
            self.sellerSku = sellerSku
            self.sellerFulfillmentOrderItemId = sellerFulfillmentOrderItemId
            self.quantity = quantity
            self.cancelledQuantity = cancelledQuantity
            self.unfulfillableQuantity = unfulfillableQuantity
            self.giftMessage = giftMessage
            self.displayableComment = displayableComment
            self.fulfillmentNetworkSku = fulfillmentNetworkSku
            self.orderItemDisposition = orderItemDisposition
            self.estimatedShipDate = estimatedShipDate
            self.estimatedArrivalDate = estimatedArrivalDate
            self.perUnitPrice = perUnitPrice
            self.perUnitTax = perUnitTax
            self.perUnitDeclaredValue = perUnitDeclaredValue
        }
    }
}
