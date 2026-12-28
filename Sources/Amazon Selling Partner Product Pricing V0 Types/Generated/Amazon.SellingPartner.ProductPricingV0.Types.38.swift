import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceType: Hashable, Sendable, JSON.Coded {
        @Named("ListingPrice")
        public var listingPrice: Amazon.SellingPartner.ProductPricingV0.MoneyType
        @Named("LandedPrice")
        public var landedPrice: Amazon.SellingPartner.ProductPricingV0.MoneyType?
        @Named("Shipping")
        public var shipping: Amazon.SellingPartner.ProductPricingV0.MoneyType?
        @Named("Points")
        public var points: Amazon.SellingPartner.ProductPricingV0.Points?

        public init(
            listingPrice: Amazon.SellingPartner.ProductPricingV0.MoneyType,
            landedPrice: Amazon.SellingPartner.ProductPricingV0.MoneyType? = nil,
            shipping: Amazon.SellingPartner.ProductPricingV0.MoneyType? = nil,
            points: Amazon.SellingPartner.ProductPricingV0.Points? = nil
        ) {
            self.listingPrice = listingPrice
            self.landedPrice = landedPrice
            self.shipping = shipping
            self.points = points
        }
    }
}
