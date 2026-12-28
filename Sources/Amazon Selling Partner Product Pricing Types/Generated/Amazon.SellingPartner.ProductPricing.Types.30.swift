import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Price: Hashable, Sendable, JSON.Coded {
        @Named("listingPrice")
        public var listingPrice: Amazon.SellingPartner.ProductPricing.MoneyType
        @Named("shippingPrice")
        public var shippingPrice: Amazon.SellingPartner.ProductPricing.MoneyType?
        public var points: Amazon.SellingPartner.ProductPricing.Points?

        public init(
            listingPrice: Amazon.SellingPartner.ProductPricing.MoneyType,
            shippingPrice: Amazon.SellingPartner.ProductPricing.MoneyType? = nil,
            points: Amazon.SellingPartner.ProductPricing.Points? = nil
        ) {
            self.listingPrice = listingPrice
            self.shippingPrice = shippingPrice
            self.points = points
        }
    }
}
