import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Tracking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingDetail: Hashable, Sendable, JSON.Coded {
        public var identifier: Amazon.SellingPartner.Tracking.TrackingIdentifier
        @Named("milestoneHistory")
        public var milestoneHistory: [Amazon.SellingPartner.Tracking.TrackingMilestone]
        @Named("trackingUrl")
        public var trackingUrl: String?
        @Named("trackingEstimates")
        public var trackingEstimates: [Amazon.SellingPartner.Tracking.TrackingEstimate]?
        @Named("latestMilestone")
        public var latestMilestone: Amazon.SellingPartner.Tracking.TrackingMilestone?

        public init(
            identifier: Amazon.SellingPartner.Tracking.TrackingIdentifier,
            milestoneHistory: [Amazon.SellingPartner.Tracking.TrackingMilestone],
            trackingUrl: String? = nil,
            trackingEstimates: [Amazon.SellingPartner.Tracking.TrackingEstimate]? = nil,
            latestMilestone: Amazon.SellingPartner.Tracking.TrackingMilestone? = nil
        ) {
            self.identifier = identifier
            self.milestoneHistory = milestoneHistory
            self.trackingUrl = trackingUrl
            self.trackingEstimates = trackingEstimates
            self.latestMilestone = latestMilestone
        }
    }
}
