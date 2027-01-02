import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentTrackingMilestoneChangedTrackingMilestoneAddress: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var region: String?
        @Named("countryCode")
        public var countryCode: String?

        public init(city: String? = nil, region: String? = nil, countryCode: String? = nil) {
            self.city = city
            self.region = region
            self.countryCode = countryCode
        }
    }
}
