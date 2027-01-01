import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MessagingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMessagingActionsForOrderResponse: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Amazon.`Selling Partner`.MessagingV1.GetMessagingActionsForOrderResponse.Links?
        @Named("_embedded")
        public var embedded: Amazon.`Selling Partner`.MessagingV1.GetMessagingActionsForOrderResponse.Embedded?
        public var errors: [Amazon.`Selling Partner`.MessagingV1.Error]?

        public init(
            links: Amazon.`Selling Partner`.MessagingV1.GetMessagingActionsForOrderResponse.Links? = nil,
            embedded: Amazon.`Selling Partner`.MessagingV1.GetMessagingActionsForOrderResponse.Embedded? = nil,
            errors: [Amazon.`Selling Partner`.MessagingV1.Error]? = nil
        ) {
            self.links = links
            self.embedded = embedded
            self.errors = errors
        }
    }
}

extension Amazon.`Selling Partner`.MessagingV1.GetMessagingActionsForOrderResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Amazon.`Selling Partner`.MessagingV1.LinkObject
        public var actions: [Amazon.`Selling Partner`.MessagingV1.LinkObject]

        public init(self _self: Amazon.`Selling Partner`.MessagingV1.LinkObject, actions: [Amazon.`Selling Partner`.MessagingV1.LinkObject]) {
            self.`self` = _self
            self.actions = actions
        }
    }
}

extension Amazon.`Selling Partner`.MessagingV1.GetMessagingActionsForOrderResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var actions: [Amazon.`Selling Partner`.MessagingV1.GetMessagingActionResponse]

        public init(actions: [Amazon.`Selling Partner`.MessagingV1.GetMessagingActionResponse]) {
            self.actions = actions
        }
    }
}
