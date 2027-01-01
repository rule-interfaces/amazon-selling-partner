import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentItem: Hashable, Sendable, JSON.Coded {
        @Named("ASIN")
        public var asin: String?
        @Named("SellerSKU")
        public var sellerSku: String?
        @Named("OrderItemId")
        public var orderItemId: String?
        @Named("Title")
        public var title: String?
        @Named("QuantityOrdered")
        public var quantityOrdered: Int64?
        @Named("ItemPrice")
        public var itemPrice: Amazon.`Selling Partner`.ShipmentInvoicing.Money?
        @Named("ShippingPrice")
        public var shippingPrice: Amazon.`Selling Partner`.ShipmentInvoicing.Money?
        @Named("GiftWrapPrice")
        public var giftWrapPrice: Amazon.`Selling Partner`.ShipmentInvoicing.Money?
        @Named("ShippingDiscount")
        public var shippingDiscount: Amazon.`Selling Partner`.ShipmentInvoicing.Money?
        @Named("PromotionDiscount")
        public var promotionDiscount: Amazon.`Selling Partner`.ShipmentInvoicing.Money?
        @Named("SerialNumbers")
        public var serialNumbers: [String]?

        public init(
            asin: String? = nil,
            sellerSku: String? = nil,
            orderItemId: String? = nil,
            title: String? = nil,
            quantityOrdered: Int64? = nil,
            itemPrice: Amazon.`Selling Partner`.ShipmentInvoicing.Money? = nil,
            shippingPrice: Amazon.`Selling Partner`.ShipmentInvoicing.Money? = nil,
            giftWrapPrice: Amazon.`Selling Partner`.ShipmentInvoicing.Money? = nil,
            shippingDiscount: Amazon.`Selling Partner`.ShipmentInvoicing.Money? = nil,
            promotionDiscount: Amazon.`Selling Partner`.ShipmentInvoicing.Money? = nil,
            serialNumbers: [String]? = nil
        ) {
            self.asin = asin
            self.sellerSku = sellerSku
            self.orderItemId = orderItemId
            self.title = title
            self.quantityOrdered = quantityOrdered
            self.itemPrice = itemPrice
            self.shippingPrice = shippingPrice
            self.giftWrapPrice = giftWrapPrice
            self.shippingDiscount = shippingDiscount
            self.promotionDiscount = promotionDiscount
            self.serialNumbers = serialNumbers
        }
    }
}
