import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationResourceSpecification: Hashable, Sendable, JSON.Coded {
        public var sqs: Amazon.SellingPartner.Notifications.SqsResource?
        @Named("eventBridge")
        public var eventBridge: Amazon.SellingPartner.Notifications.EventBridgeResourceSpecification?

        public init(sqs: Amazon.SellingPartner.Notifications.SqsResource? = nil, eventBridge: Amazon.SellingPartner.Notifications.EventBridgeResourceSpecification? = nil) {
            self.sqs = sqs
            self.eventBridge = eventBridge
        }
    }
}
