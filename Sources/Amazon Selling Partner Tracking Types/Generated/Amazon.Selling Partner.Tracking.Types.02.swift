import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Tracking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingDetail: Hashable, Sendable, JSON.Coded {
        public var identifier: Amazon.`Selling Partner`.Tracking.TrackingIdentifier
        @Named("milestoneHistory")
        public var milestoneHistory: [Amazon.`Selling Partner`.Tracking.TrackingMilestone]
        @Named("trackingUrl")
        public var trackingUrl: String?
        @Named("trackingEstimates")
        public var trackingEstimates: [Amazon.`Selling Partner`.Tracking.TrackingEstimate]?
        @Named("latestMilestone")
        public var latestMilestone: Amazon.`Selling Partner`.Tracking.TrackingMilestone?

        public init(
            identifier: Amazon.`Selling Partner`.Tracking.TrackingIdentifier,
            milestoneHistory: [Amazon.`Selling Partner`.Tracking.TrackingMilestone],
            trackingUrl: String? = nil,
            trackingEstimates: [Amazon.`Selling Partner`.Tracking.TrackingEstimate]? = nil,
            latestMilestone: Amazon.`Selling Partner`.Tracking.TrackingMilestone? = nil
        ) {
            self.identifier = identifier
            self.milestoneHistory = milestoneHistory
            self.trackingUrl = trackingUrl
            self.trackingEstimates = trackingEstimates
            self.latestMilestone = latestMilestone
        }
    }
}
