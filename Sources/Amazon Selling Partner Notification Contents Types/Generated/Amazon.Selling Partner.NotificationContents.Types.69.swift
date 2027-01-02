import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentTrackingMilestoneChangedTrackingEstimate: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("estimatedInterval")
        public var estimatedInterval: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedBoundedInterval
        @Named("lastUpdatedTime")
        public var lastUpdatedTime: String

        public init(type: String, estimatedInterval: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedBoundedInterval, lastUpdatedTime: String) {
            self.type = type
            self.estimatedInterval = estimatedInterval
            self.lastUpdatedTime = lastUpdatedTime
        }
    }
}
