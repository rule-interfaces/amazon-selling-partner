import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DetailPageTrafficEventPayload: Hashable, Sendable, JSON.Coded {
        @Named("detailPageTrafficEvents")
        public var detailPageTrafficEvents: [Amazon.`Selling Partner`.NotificationContents.DetailPageTrafficEventDetailPageTrafficEvent]

        public init(detailPageTrafficEvents: [Amazon.`Selling Partner`.NotificationContents.DetailPageTrafficEventDetailPageTrafficEvent]) {
            self.detailPageTrafficEvents = detailPageTrafficEvents
        }
    }
}
