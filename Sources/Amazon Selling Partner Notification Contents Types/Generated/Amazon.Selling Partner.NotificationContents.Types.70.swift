import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentTrackingMilestoneChangedTrackingMilestone: Hashable, Sendable, JSON.Coded {
        public var status: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestoneStatus
        @Named("occurredAt")
        public var occurredAt: String
        public var location: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestoneLocation?

        public init(
            status: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestoneStatus,
            occurredAt: String,
            location: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestoneLocation? = nil
        ) {
            self.status = status
            self.occurredAt = occurredAt
            self.location = location
        }
    }
}
