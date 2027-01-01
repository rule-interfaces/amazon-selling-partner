import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointsGrantedDetail: Hashable, Sendable, JSON.Coded {
        @Named("PointsNumber")
        public var pointsNumber: Int64?
        @Named("PointsMonetaryValue")
        public var pointsMonetaryValue: Amazon.`Selling Partner`.OrdersV0.Money?

        public init(pointsNumber: Int64? = nil, pointsMonetaryValue: Amazon.`Selling Partner`.OrdersV0.Money? = nil) {
            self.pointsNumber = pointsNumber
            self.pointsMonetaryValue = pointsMonetaryValue
        }
    }
}
