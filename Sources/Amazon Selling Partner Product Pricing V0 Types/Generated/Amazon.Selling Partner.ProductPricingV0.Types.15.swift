import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferDetail: Hashable, Sendable, JSON.Coded {
        @Named("SubCondition")
        public var subCondition: String
        @Named("ShippingTime")
        public var shippingTime: Amazon.`Selling Partner`.ProductPricingV0.DetailedShippingTimeType
        @Named("ListingPrice")
        public var listingPrice: Amazon.`Selling Partner`.ProductPricingV0.MoneyType
        @Named("Shipping")
        public var shipping: Amazon.`Selling Partner`.ProductPricingV0.MoneyType
        @Named("IsFulfilledByAmazon")
        public var isFulfilledByAmazon: Bool
        @Named("MyOffer")
        public var myOffer: Bool?
        @Named("offerType")
        public var offerType: Amazon.`Selling Partner`.ProductPricingV0.OfferDetail.OfferType?
        @Named("SellerId")
        public var sellerId: String?
        @Named("ConditionNotes")
        public var conditionNotes: String?
        @Named("SellerFeedbackRating")
        public var sellerFeedbackRating: Amazon.`Selling Partner`.ProductPricingV0.SellerFeedbackType?
        @Named("quantityDiscountPrices")
        public var quantityDiscountPrices: [Amazon.`Selling Partner`.ProductPricingV0.QuantityDiscountPriceType]?
        @Named("Points")
        public var points: Amazon.`Selling Partner`.ProductPricingV0.Points?
        @Named("ShipsFrom")
        public var shipsFrom: Amazon.`Selling Partner`.ProductPricingV0.ShipsFromType?
        @Named("PrimeInformation")
        public var primeInformation: Amazon.`Selling Partner`.ProductPricingV0.PrimeInformationType?
        @Named("IsBuyBoxWinner")
        public var isBuyBoxWinner: Bool?
        @Named("IsFeaturedMerchant")
        public var isFeaturedMerchant: Bool?

        public init(
            subCondition: String,
            shippingTime: Amazon.`Selling Partner`.ProductPricingV0.DetailedShippingTimeType,
            listingPrice: Amazon.`Selling Partner`.ProductPricingV0.MoneyType,
            shipping: Amazon.`Selling Partner`.ProductPricingV0.MoneyType,
            isFulfilledByAmazon: Bool,
            myOffer: Bool? = nil,
            offerType: Amazon.`Selling Partner`.ProductPricingV0.OfferDetail.OfferType? = nil,
            sellerId: String? = nil,
            conditionNotes: String? = nil,
            sellerFeedbackRating: Amazon.`Selling Partner`.ProductPricingV0.SellerFeedbackType? = nil,
            quantityDiscountPrices: [Amazon.`Selling Partner`.ProductPricingV0.QuantityDiscountPriceType]? = nil,
            points: Amazon.`Selling Partner`.ProductPricingV0.Points? = nil,
            shipsFrom: Amazon.`Selling Partner`.ProductPricingV0.ShipsFromType? = nil,
            primeInformation: Amazon.`Selling Partner`.ProductPricingV0.PrimeInformationType? = nil,
            isBuyBoxWinner: Bool? = nil,
            isFeaturedMerchant: Bool? = nil
        ) {
            self.subCondition = subCondition
            self.shippingTime = shippingTime
            self.listingPrice = listingPrice
            self.shipping = shipping
            self.isFulfilledByAmazon = isFulfilledByAmazon
            self.myOffer = myOffer
            self.offerType = offerType
            self.sellerId = sellerId
            self.conditionNotes = conditionNotes
            self.sellerFeedbackRating = sellerFeedbackRating
            self.quantityDiscountPrices = quantityDiscountPrices
            self.points = points
            self.shipsFrom = shipsFrom
            self.primeInformation = primeInformation
            self.isBuyBoxWinner = isBuyBoxWinner
            self.isFeaturedMerchant = isFeaturedMerchant
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.OfferDetail.OfferType {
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

extension Amazon.`Selling Partner`.ProductPricingV0.OfferDetail {
    public enum OfferType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case b2c
        case b2b
        case other(String)
    }
}
