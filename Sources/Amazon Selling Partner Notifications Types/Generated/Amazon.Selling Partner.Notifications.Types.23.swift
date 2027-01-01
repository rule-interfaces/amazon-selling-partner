import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationResource: Hashable, Sendable, JSON.Coded {
        public var sqs: Amazon.`Selling Partner`.Notifications.SqsResource?
        @Named("eventBridge")
        public var eventBridge: Amazon.`Selling Partner`.Notifications.EventBridgeResource?

        public init(sqs: Amazon.`Selling Partner`.Notifications.SqsResource? = nil, eventBridge: Amazon.`Selling Partner`.Notifications.EventBridgeResource? = nil) {
            self.sqs = sqs
            self.eventBridge = eventBridge
        }
    }
}
