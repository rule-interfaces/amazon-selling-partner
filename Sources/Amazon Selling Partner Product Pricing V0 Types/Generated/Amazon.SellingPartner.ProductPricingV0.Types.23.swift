import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferType: Hashable, Sendable, JSON.Coded {
        @Named("BuyingPrice")
        public var buyingPrice: Amazon.SellingPartner.ProductPricingV0.PriceType
        @Named("RegularPrice")
        public var regularPrice: Amazon.SellingPartner.ProductPricingV0.MoneyType
        @Named("FulfillmentChannel")
        public var fulfillmentChannel: String
        @Named("ItemCondition")
        public var itemCondition: String
        @Named("ItemSubCondition")
        public var itemSubCondition: String
        @Named("SellerSKU")
        public var sellerSku: String
        @Named("offerType")
        public var offerType: Amazon.SellingPartner.ProductPricingV0.OfferType.OfferTypeValue?
        @Named("businessPrice")
        public var businessPrice: Amazon.SellingPartner.ProductPricingV0.MoneyType?
        @Named("quantityDiscountPrices")
        public var quantityDiscountPrices: [Amazon.SellingPartner.ProductPricingV0.QuantityDiscountPriceType]?

        public init(
            buyingPrice: Amazon.SellingPartner.ProductPricingV0.PriceType,
            regularPrice: Amazon.SellingPartner.ProductPricingV0.MoneyType,
            fulfillmentChannel: String,
            itemCondition: String,
            itemSubCondition: String,
            sellerSku: String,
            offerType: Amazon.SellingPartner.ProductPricingV0.OfferType.OfferTypeValue? = nil,
            businessPrice: Amazon.SellingPartner.ProductPricingV0.MoneyType? = nil,
            quantityDiscountPrices: [Amazon.SellingPartner.ProductPricingV0.QuantityDiscountPriceType]? = nil
        ) {
            self.buyingPrice = buyingPrice
            self.regularPrice = regularPrice
            self.fulfillmentChannel = fulfillmentChannel
            self.itemCondition = itemCondition
            self.itemSubCondition = itemSubCondition
            self.sellerSku = sellerSku
            self.offerType = offerType
            self.businessPrice = businessPrice
            self.quantityDiscountPrices = quantityDiscountPrices
        }
    }
}

extension Amazon.SellingPartner.ProductPricingV0.OfferType.OfferTypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "B2C": .b2c
            case "B2B": .b2b
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .b2c: "B2C"
        case .b2b: "B2B"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.ProductPricingV0.OfferType {
    public enum OfferTypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case b2c
        case b2b
        case other(String)
    }
}
