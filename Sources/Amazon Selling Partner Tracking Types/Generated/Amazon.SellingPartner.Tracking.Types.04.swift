import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Tracking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingEstimate: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("estimatedInterval")
        public var estimatedInterval: Amazon.SellingPartner.Tracking.BoundedInterval
        @Named("lastUpdatedTime")
        public var lastUpdatedTime: String

        public init(type: String, estimatedInterval: Amazon.SellingPartner.Tracking.BoundedInterval, lastUpdatedTime: String) {
            self.type = type
            self.estimatedInterval = estimatedInterval
            self.lastUpdatedTime = lastUpdatedTime
        }
    }
}
