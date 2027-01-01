import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Points: Hashable, Sendable, JSON.Coded {
        @Named("pointsNumber")
        public var pointsNumber: Int32?
        @Named("pointsMonetaryValue")
        public var pointsMonetaryValue: Amazon.`Selling Partner`.ProductPricing.MoneyType?

        public init(pointsNumber: Int32? = nil, pointsMonetaryValue: Amazon.`Selling Partner`.ProductPricing.MoneyType? = nil) {
            self.pointsNumber = pointsNumber
            self.pointsMonetaryValue = pointsMonetaryValue
        }
    }
}
