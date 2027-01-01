import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationResourceSpecification: Hashable, Sendable, JSON.Coded {
        public var sqs: Amazon.`Selling Partner`.Notifications.SqsResource?
        @Named("eventBridge")
        public var eventBridge: Amazon.`Selling Partner`.Notifications.EventBridgeResourceSpecification?

        public init(sqs: Amazon.`Selling Partner`.Notifications.SqsResource? = nil, eventBridge: Amazon.`Selling Partner`.Notifications.EventBridgeResourceSpecification? = nil) {
            self.sqs = sqs
            self.eventBridge = eventBridge
        }
    }
}
