import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItem: Hashable, Sendable, JSON.Coded {
        @Named("ASIN")
        public var asin: String
        @Named("OrderItemId")
        public var orderItemId: String
        @Named("QuantityOrdered")
        public var quantityOrdered: Int64
        @Named("SellerSKU")
        public var sellerSku: String?
        @Named("AssociatedItems")
        public var associatedItems: [Amazon.`Selling Partner`.OrdersV0.AssociatedItem]?
        @Named("Title")
        public var title: String?
        @Named("QuantityShipped")
        public var quantityShipped: Int64?
        @Named("ProductInfo")
        public var productInfo: Amazon.`Selling Partner`.OrdersV0.ProductInfoDetail?
        @Named("PointsGranted")
        public var pointsGranted: Amazon.`Selling Partner`.OrdersV0.PointsGrantedDetail?
        @Named("ItemPrice")
        public var itemPrice: Amazon.`Selling Partner`.OrdersV0.Money?
        @Named("ShippingPrice")
        public var shippingPrice: Amazon.`Selling Partner`.OrdersV0.Money?
        @Named("ItemTax")
        public var itemTax: Amazon.`Selling Partner`.OrdersV0.Money?
        @Named("ShippingTax")
        public var shippingTax: Amazon.`Selling Partner`.OrdersV0.Money?
        @Named("ShippingDiscount")
        public var shippingDiscount: Amazon.`Selling Partner`.OrdersV0.Money?
        @Named("ShippingDiscountTax")
        public var shippingDiscountTax: Amazon.`Selling Partner`.OrdersV0.Money?
        @Named("PromotionDiscount")
        public var promotionDiscount: Amazon.`Selling Partner`.OrdersV0.Money?
        @Named("PromotionDiscountTax")
        public var promotionDiscountTax: Amazon.`Selling Partner`.OrdersV0.Money?
        @Named("PromotionIds")
        public var promotionIds: [String]?
        @Named("CODFee")
        public var codFee: Amazon.`Selling Partner`.OrdersV0.Money?
        @Named("CODFeeDiscount")
        public var codFeeDiscount: Amazon.`Selling Partner`.OrdersV0.Money?
        @Named("IsGift")
        public var isGift: String?
        @Named("ConditionNote")
        public var conditionNote: String?
        @Named("ConditionId")
        public var conditionId: String?
        @Named("ConditionSubtypeId")
        public var conditionSubtypeId: String?
        @Named("ScheduledDeliveryStartDate")
        public var scheduledDeliveryStartDate: String?
        @Named("ScheduledDeliveryEndDate")
        public var scheduledDeliveryEndDate: String?
        @Named("PriceDesignation")
        public var priceDesignation: String?
        @Named("TaxCollection")
        public var taxCollection: Amazon.`Selling Partner`.OrdersV0.TaxCollection?
        @Named("SerialNumberRequired")
        public var serialNumberRequired: Bool?
        @Named("IsTransparency")
        public var isTransparency: Bool?
        @Named("IossNumber")
        public var iossNumber: String?
        @Named("StoreChainStoreId")
        public var storeChainStoreId: String?
        @Named("DeemedResellerCategory")
        public var deemedResellerCategory: Amazon.`Selling Partner`.OrdersV0.OrderItem.DeemedResellerCategory?
        @Named("BuyerInfo")
        public var buyerInfo: Amazon.`Selling Partner`.OrdersV0.ItemBuyerInfo?
        @Named("BuyerRequestedCancel")
        public var buyerRequestedCancel: Amazon.`Selling Partner`.OrdersV0.BuyerRequestedCancel?
        @Named("SerialNumbers")
        public var serialNumbers: [String]?
        @Named("SubstitutionPreferences")
        public var substitutionPreferences: Amazon.`Selling Partner`.OrdersV0.SubstitutionPreferences?
        @Named("Measurement")
        public var measurement: Amazon.`Selling Partner`.OrdersV0.Measurement?
        @Named("ShippingConstraints")
        public var shippingConstraints: Amazon.`Selling Partner`.OrdersV0.ShippingConstraints?
        @Named("AmazonPrograms")
        public var amazonPrograms: Amazon.`Selling Partner`.OrdersV0.AmazonPrograms?

        @inline(never)
        public init(
            asin: String,
            orderItemId: String,
            quantityOrdered: Int64,
            sellerSku: String? = nil,
            associatedItems: [Amazon.`Selling Partner`.OrdersV0.AssociatedItem]? = nil,
            title: String? = nil,
            quantityShipped: Int64? = nil,
            productInfo: Amazon.`Selling Partner`.OrdersV0.ProductInfoDetail? = nil,
            pointsGranted: Amazon.`Selling Partner`.OrdersV0.PointsGrantedDetail? = nil,
            itemPrice: Amazon.`Selling Partner`.OrdersV0.Money? = nil,
            shippingPrice: Amazon.`Selling Partner`.OrdersV0.Money? = nil,
            itemTax: Amazon.`Selling Partner`.OrdersV0.Money? = nil,
            shippingTax: Amazon.`Selling Partner`.OrdersV0.Money? = nil,
            shippingDiscount: Amazon.`Selling Partner`.OrdersV0.Money? = nil,
            shippingDiscountTax: Amazon.`Selling Partner`.OrdersV0.Money? = nil,
            promotionDiscount: Amazon.`Selling Partner`.OrdersV0.Money? = nil,
            promotionDiscountTax: Amazon.`Selling Partner`.OrdersV0.Money? = nil,
            promotionIds: [String]? = nil,
            codFee: Amazon.`Selling Partner`.OrdersV0.Money? = nil,
            codFeeDiscount: Amazon.`Selling Partner`.OrdersV0.Money? = nil,
            isGift: String? = nil,
            conditionNote: String? = nil,
            conditionId: String? = nil,
            conditionSubtypeId: String? = nil,
            scheduledDeliveryStartDate: String? = nil,
            scheduledDeliveryEndDate: String? = nil,
            priceDesignation: String? = nil,
            taxCollection: Amazon.`Selling Partner`.OrdersV0.TaxCollection? = nil,
            serialNumberRequired: Bool? = nil,
            isTransparency: Bool? = nil,
            iossNumber: String? = nil,
            storeChainStoreId: String? = nil,
            deemedResellerCategory: Amazon.`Selling Partner`.OrdersV0.OrderItem.DeemedResellerCategory? = nil,
            buyerInfo: Amazon.`Selling Partner`.OrdersV0.ItemBuyerInfo? = nil,
            buyerRequestedCancel: Amazon.`Selling Partner`.OrdersV0.BuyerRequestedCancel? = nil,
            serialNumbers: [String]? = nil,
            substitutionPreferences: Amazon.`Selling Partner`.OrdersV0.SubstitutionPreferences? = nil,
            measurement: Amazon.`Selling Partner`.OrdersV0.Measurement? = nil,
            shippingConstraints: Amazon.`Selling Partner`.OrdersV0.ShippingConstraints? = nil,
            amazonPrograms: Amazon.`Selling Partner`.OrdersV0.AmazonPrograms? = nil
        ) {
            self.asin = asin
            self.orderItemId = orderItemId
            self.quantityOrdered = quantityOrdered
            self.sellerSku = sellerSku
            self.associatedItems = associatedItems
            self.title = title
            self.quantityShipped = quantityShipped
            self.productInfo = productInfo
            self.pointsGranted = pointsGranted
            self.itemPrice = itemPrice
            self.shippingPrice = shippingPrice
            self.itemTax = itemTax
            self.shippingTax = shippingTax
            self.shippingDiscount = shippingDiscount
            self.shippingDiscountTax = shippingDiscountTax
            self.promotionDiscount = promotionDiscount
            self.promotionDiscountTax = promotionDiscountTax
            self.promotionIds = promotionIds
            self.codFee = codFee
            self.codFeeDiscount = codFeeDiscount
            self.isGift = isGift
            self.conditionNote = conditionNote
            self.conditionId = conditionId
            self.conditionSubtypeId = conditionSubtypeId
            self.scheduledDeliveryStartDate = scheduledDeliveryStartDate
            self.scheduledDeliveryEndDate = scheduledDeliveryEndDate
            self.priceDesignation = priceDesignation
            self.taxCollection = taxCollection
            self.serialNumberRequired = serialNumberRequired
            self.isTransparency = isTransparency
            self.iossNumber = iossNumber
            self.storeChainStoreId = storeChainStoreId
            self.deemedResellerCategory = deemedResellerCategory
            self.buyerInfo = buyerInfo
            self.buyerRequestedCancel = buyerRequestedCancel
            self.serialNumbers = serialNumbers
            self.substitutionPreferences = substitutionPreferences
            self.measurement = measurement
            self.shippingConstraints = shippingConstraints
            self.amazonPrograms = amazonPrograms
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.OrderItem.DeemedResellerCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IOSS": .ioss
            case "UOSS": .uoss
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ioss: "IOSS"
        case .uoss: "UOSS"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.OrderItem {
    public enum DeemedResellerCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ioss
        case uoss
        case other(String)
    }
}
