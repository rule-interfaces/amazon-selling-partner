import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceToEstimateFees: Hashable, Sendable, JSON.Coded {
        @Named("ListingPrice")
        public var listingPrice: Amazon.`Selling Partner`.ProductFees.MoneyType
        @Named("Shipping")
        public var shipping: Amazon.`Selling Partner`.ProductFees.MoneyType?
        @Named("Points")
        public var points: Amazon.`Selling Partner`.ProductFees.Points?

        public init(
            listingPrice: Amazon.`Selling Partner`.ProductFees.MoneyType,
            shipping: Amazon.`Selling Partner`.ProductFees.MoneyType? = nil,
            points: Amazon.`Selling Partner`.ProductFees.Points? = nil
        ) {
            self.listingPrice = listingPrice
            self.shipping = shipping
            self.points = points
        }
    }
}
