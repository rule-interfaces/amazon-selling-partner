import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentTrackingMilestoneChangedBoundedInterval: Hashable, Sendable, JSON.Coded {
        @Named("startTime")
        public var startTime: String
        @Named("endTime")
        public var endTime: String

        public init(startTime: String, endTime: String) {
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}
