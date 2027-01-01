import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        @Named("subscriptionId")
        public var subscriptionId: String
        @Named("payloadVersion")
        public var payloadVersion: String
        @Named("destinationId")
        public var destinationId: String
        @Named("processingDirective")
        public var processingDirective: Amazon.`Selling Partner`.Notifications.ProcessingDirective?

        public init(subscriptionId: String, payloadVersion: String, destinationId: String, processingDirective: Amazon.`Selling Partner`.Notifications.ProcessingDirective? = nil) {
            self.subscriptionId = subscriptionId
            self.payloadVersion = payloadVersion
            self.destinationId = destinationId
            self.processingDirective = processingDirective
        }
    }
}
