import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessingDirective: Hashable, Sendable, JSON.Coded {
        @Named("eventFilter")
        public var eventFilter: Amazon.SellingPartner.Notifications.EventFilter?
        @Named("filterExpression")
        public var filterExpression: String?

        public init(eventFilter: Amazon.SellingPartner.Notifications.EventFilter? = nil, filterExpression: String? = nil) {
            self.eventFilter = eventFilter
            self.filterExpression = filterExpression
        }
    }
}
