public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentTrackingMilestoneChangedTrackingMilestoneLocation: Hashable, Sendable, JSON.Coded {
        public var address: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestoneAddress?

        public init(address: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestoneAddress? = nil) {
            self.address = address
        }
    }
}
