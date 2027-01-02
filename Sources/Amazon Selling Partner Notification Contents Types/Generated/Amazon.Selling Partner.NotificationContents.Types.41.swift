import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentTrackingMilestoneChangedPayload: Hashable, Sendable, JSON.Coded {
        @Named("shipmentTrackingMilestoneChangedNotification")
        public var shipmentTrackingMilestoneChangedNotification: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedShipmentTrackingMilestoneChangedNotification

        public init(shipmentTrackingMilestoneChangedNotification: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedShipmentTrackingMilestoneChangedNotification) {
            self.shipmentTrackingMilestoneChangedNotification = shipmentTrackingMilestoneChangedNotification
        }
    }
}
