import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemPointsCost: Hashable, Sendable, JSON.Coded {
        @Named("pointsGranted")
        public var pointsGranted: Amazon.`Selling Partner`.Orders.PointsGranted?

        public init(pointsGranted: Amazon.`Selling Partner`.Orders.PointsGranted? = nil) {
            self.pointsGranted = pointsGranted
        }
    }
}
