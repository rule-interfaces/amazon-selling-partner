import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemPointsCost: Hashable, Sendable, JSON.Coded {
        @Named("pointsGranted")
        public var pointsGranted: Amazon.SellingPartner.Orders.PointsGranted?

        public init(pointsGranted: Amazon.SellingPartner.Orders.PointsGranted? = nil) {
            self.pointsGranted = pointsGranted
        }
    }
}
