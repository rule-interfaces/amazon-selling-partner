import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItemBuyerInfo: Hashable, Sendable, JSON.Coded {
        @Named("OrderItemId")
        public var orderItemId: String
        @Named("BuyerCustomizedInfo")
        public var buyerCustomizedInfo: Amazon.SellingPartner.OrdersV0.BuyerCustomizedInfoDetail?
        @Named("GiftWrapPrice")
        public var giftWrapPrice: Amazon.SellingPartner.OrdersV0.Money?
        @Named("GiftWrapTax")
        public var giftWrapTax: Amazon.SellingPartner.OrdersV0.Money?
        @Named("GiftMessageText")
        public var giftMessageText: String?
        @Named("GiftWrapLevel")
        public var giftWrapLevel: String?

        public init(
            orderItemId: String,
            buyerCustomizedInfo: Amazon.SellingPartner.OrdersV0.BuyerCustomizedInfoDetail? = nil,
            giftWrapPrice: Amazon.SellingPartner.OrdersV0.Money? = nil,
            giftWrapTax: Amazon.SellingPartner.OrdersV0.Money? = nil,
            giftMessageText: String? = nil,
            giftWrapLevel: String? = nil
        ) {
            self.orderItemId = orderItemId
            self.buyerCustomizedInfo = buyerCustomizedInfo
            self.giftWrapPrice = giftWrapPrice
            self.giftWrapTax = giftWrapTax
            self.giftMessageText = giftMessageText
            self.giftWrapLevel = giftWrapLevel
        }
    }
}
