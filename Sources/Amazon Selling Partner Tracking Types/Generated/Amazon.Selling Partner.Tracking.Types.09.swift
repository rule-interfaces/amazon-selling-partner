public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Tracking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingMilestoneLocation: Hashable, Sendable, JSON.Coded {
        public var address: Amazon.`Selling Partner`.Tracking.TrackingMilestoneAddress?

        public init(address: Amazon.`Selling Partner`.Tracking.TrackingMilestoneAddress? = nil) {
            self.address = address
        }
    }
}
