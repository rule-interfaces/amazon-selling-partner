import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.MessagingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMessagingActionsForOrderResponse: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Amazon.SellingPartner.MessagingV1.GetMessagingActionsForOrderResponse.Links?
        @Named("_embedded")
        public var embedded: Amazon.SellingPartner.MessagingV1.GetMessagingActionsForOrderResponse.Embedded?
        public var errors: [Amazon.SellingPartner.MessagingV1.Error]?

        public init(
            links: Amazon.SellingPartner.MessagingV1.GetMessagingActionsForOrderResponse.Links? = nil,
            embedded: Amazon.SellingPartner.MessagingV1.GetMessagingActionsForOrderResponse.Embedded? = nil,
            errors: [Amazon.SellingPartner.MessagingV1.Error]? = nil
        ) {
            self.links = links
            self.embedded = embedded
            self.errors = errors
        }
    }
}

extension Amazon.SellingPartner.MessagingV1.GetMessagingActionsForOrderResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Amazon.SellingPartner.MessagingV1.LinkObject
        public var actions: [Amazon.SellingPartner.MessagingV1.LinkObject]

        public init(self _self: Amazon.SellingPartner.MessagingV1.LinkObject, actions: [Amazon.SellingPartner.MessagingV1.LinkObject]) {
            self.`self` = _self
            self.actions = actions
        }
    }
}

extension Amazon.SellingPartner.MessagingV1.GetMessagingActionsForOrderResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var actions: [Amazon.SellingPartner.MessagingV1.GetMessagingActionResponse]

        public init(actions: [Amazon.SellingPartner.MessagingV1.GetMessagingActionResponse]) {
            self.actions = actions
        }
    }
}
