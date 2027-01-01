import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Price: Hashable, Sendable, JSON.Coded {
        @Named("listingPrice")
        public var listingPrice: Amazon.`Selling Partner`.ProductPricing.MoneyType
        @Named("shippingPrice")
        public var shippingPrice: Amazon.`Selling Partner`.ProductPricing.MoneyType?
        public var points: Amazon.`Selling Partner`.ProductPricing.Points?

        public init(
            listingPrice: Amazon.`Selling Partner`.ProductPricing.MoneyType,
            shippingPrice: Amazon.`Selling Partner`.ProductPricing.MoneyType? = nil,
            points: Amazon.`Selling Partner`.ProductPricing.Points? = nil
        ) {
            self.listingPrice = listingPrice
            self.shippingPrice = shippingPrice
            self.points = points
        }
    }
}
