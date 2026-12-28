import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Tracking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingMilestone: Hashable, Sendable, JSON.Coded {
        public var status: Amazon.SellingPartner.Tracking.TrackingMilestoneStatus
        @Named("occurredAt")
        public var occurredAt: String
        public var location: Amazon.SellingPartner.Tracking.TrackingMilestoneLocation?

        public init(status: Amazon.SellingPartner.Tracking.TrackingMilestoneStatus, occurredAt: String, location: Amazon.SellingPartner.Tracking.TrackingMilestoneLocation? = nil) {
            self.status = status
            self.occurredAt = occurredAt
            self.location = location
        }
    }
}
