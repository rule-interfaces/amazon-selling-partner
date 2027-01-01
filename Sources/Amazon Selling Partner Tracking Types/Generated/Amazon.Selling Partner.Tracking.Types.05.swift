import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Tracking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingMilestone: Hashable, Sendable, JSON.Coded {
        public var status: Amazon.`Selling Partner`.Tracking.TrackingMilestoneStatus
        @Named("occurredAt")
        public var occurredAt: String
        public var location: Amazon.`Selling Partner`.Tracking.TrackingMilestoneLocation?

        public init(status: Amazon.`Selling Partner`.Tracking.TrackingMilestoneStatus, occurredAt: String, location: Amazon.`Selling Partner`.Tracking.TrackingMilestoneLocation? = nil) {
            self.status = status
            self.occurredAt = occurredAt
            self.location = location
        }
    }
}
