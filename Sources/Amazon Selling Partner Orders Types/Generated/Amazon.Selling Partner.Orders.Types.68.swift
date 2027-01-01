import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointsGranted: Hashable, Sendable, JSON.Coded {
        @Named("pointsNumber")
        public var pointsNumber: Int64?
        @Named("pointsMonetaryValue")
        public var pointsMonetaryValue: Amazon.`Selling Partner`.Orders.Money?

        public init(pointsNumber: Int64? = nil, pointsMonetaryValue: Amazon.`Selling Partner`.Orders.Money? = nil) {
            self.pointsNumber = pointsNumber
            self.pointsMonetaryValue = pointsMonetaryValue
        }
    }
}
