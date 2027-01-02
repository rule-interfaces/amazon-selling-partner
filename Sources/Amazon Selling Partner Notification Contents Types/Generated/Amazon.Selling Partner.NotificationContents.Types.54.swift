import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentTrackingMilestoneChangedShipmentTrackingMilestoneChangedNotification: Hashable, Sendable, JSON.Coded {
        @Named("trackingDetail")
        public var trackingDetail: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingDetail

        public init(trackingDetail: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingDetail) {
            self.trackingDetail = trackingDetail
        }
    }
}
