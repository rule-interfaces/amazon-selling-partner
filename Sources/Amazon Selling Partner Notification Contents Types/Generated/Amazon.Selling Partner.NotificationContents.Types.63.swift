import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentTrackingMilestoneChangedTrackingDetail: Hashable, Sendable, JSON.Coded {
        public var identifier: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingIdentifier
        @Named("milestoneHistory")
        public var milestoneHistory: [Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestone]
        @Named("trackingUrl")
        public var trackingUrl: String?
        @Named("trackingEstimates")
        public var trackingEstimates: [Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingEstimate]?
        @Named("latestMilestone")
        public var latestMilestone: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestone?

        public init(
            identifier: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingIdentifier,
            milestoneHistory: [Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestone],
            trackingUrl: String? = nil,
            trackingEstimates: [Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingEstimate]? = nil,
            latestMilestone: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestone? = nil
        ) {
            self.identifier = identifier
            self.milestoneHistory = milestoneHistory
            self.trackingUrl = trackingUrl
            self.trackingEstimates = trackingEstimates
            self.latestMilestone = latestMilestone
        }
    }
}
