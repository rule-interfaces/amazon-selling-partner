import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationResource: Hashable, Sendable, JSON.Coded {
        public var sqs: Amazon.SellingPartner.Notifications.SqsResource?
        @Named("eventBridge")
        public var eventBridge: Amazon.SellingPartner.Notifications.EventBridgeResource?

        public init(sqs: Amazon.SellingPartner.Notifications.SqsResource? = nil, eventBridge: Amazon.SellingPartner.Notifications.EventBridgeResource? = nil) {
            self.sqs = sqs
            self.eventBridge = eventBridge
        }
    }
}
