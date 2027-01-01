import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Points: Hashable, Sendable, JSON.Coded {
        @Named("PointsNumber")
        public var pointsNumber: Int32?
        @Named("PointsMonetaryValue")
        public var pointsMonetaryValue: Amazon.`Selling Partner`.ProductPricingV0.MoneyType?

        public init(pointsNumber: Int32? = nil, pointsMonetaryValue: Amazon.`Selling Partner`.ProductPricingV0.MoneyType? = nil) {
            self.pointsNumber = pointsNumber
            self.pointsMonetaryValue = pointsMonetaryValue
        }
    }
}
