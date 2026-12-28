public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Tracking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingMilestoneLocation: Hashable, Sendable, JSON.Coded {
        public var address: Amazon.SellingPartner.Tracking.TrackingMilestoneAddress?

        public init(address: Amazon.SellingPartner.Tracking.TrackingMilestoneAddress? = nil) {
            self.address = address
        }
    }
}
