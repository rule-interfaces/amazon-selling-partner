import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceToEstimateFees: Hashable, Sendable, JSON.Coded {
        @Named("ListingPrice")
        public var listingPrice: Amazon.SellingPartner.ProductFees.MoneyType
        @Named("Shipping")
        public var shipping: Amazon.SellingPartner.ProductFees.MoneyType?
        @Named("Points")
        public var points: Amazon.SellingPartner.ProductFees.Points?

        public init(listingPrice: Amazon.SellingPartner.ProductFees.MoneyType, shipping: Amazon.SellingPartner.ProductFees.MoneyType? = nil, points: Amazon.SellingPartner.ProductFees.Points? = nil) {
            self.listingPrice = listingPrice
            self.shipping = shipping
            self.points = points
        }
    }
}
