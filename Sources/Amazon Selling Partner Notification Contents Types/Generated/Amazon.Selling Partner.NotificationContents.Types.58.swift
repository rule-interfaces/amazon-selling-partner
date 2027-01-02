import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingHealthPoints: Hashable, Sendable, JSON.Coded {
        @Named("pointsNumber")
        public var pointsNumber: Int64

        public init(pointsNumber: Int64) {
            self.pointsNumber = pointsNumber
        }
    }
}
