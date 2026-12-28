import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointsGranted: Hashable, Sendable, JSON.Coded {
        @Named("pointsNumber")
        public var pointsNumber: Int64?
        @Named("pointsMonetaryValue")
        public var pointsMonetaryValue: Amazon.SellingPartner.Orders.Money?

        public init(pointsNumber: Int64? = nil, pointsMonetaryValue: Amazon.SellingPartner.Orders.Money? = nil) {
            self.pointsNumber = pointsNumber
            self.pointsMonetaryValue = pointsMonetaryValue
        }
    }
}
