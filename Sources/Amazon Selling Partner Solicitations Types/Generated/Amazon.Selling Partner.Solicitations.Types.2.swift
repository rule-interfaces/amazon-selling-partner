import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Solicitations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSolicitationActionsForOrderResponse: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Amazon.`Selling Partner`.Solicitations.GetSolicitationActionsForOrderResponse.Links?
        @Named("_embedded")
        public var embedded: Amazon.`Selling Partner`.Solicitations.GetSolicitationActionsForOrderResponse.Embedded?
        public var errors: [Amazon.`Selling Partner`.Solicitations.Error]?

        public init(
            links: Amazon.`Selling Partner`.Solicitations.GetSolicitationActionsForOrderResponse.Links? = nil,
            embedded: Amazon.`Selling Partner`.Solicitations.GetSolicitationActionsForOrderResponse.Embedded? = nil,
            errors: [Amazon.`Selling Partner`.Solicitations.Error]? = nil
        ) {
            self.links = links
            self.embedded = embedded
            self.errors = errors
        }
    }
}

extension Amazon.`Selling Partner`.Solicitations.GetSolicitationActionsForOrderResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Amazon.`Selling Partner`.Solicitations.LinkObject
        public var actions: [Amazon.`Selling Partner`.Solicitations.LinkObject]

        public init(self _self: Amazon.`Selling Partner`.Solicitations.LinkObject, actions: [Amazon.`Selling Partner`.Solicitations.LinkObject]) {
            self.`self` = _self
            self.actions = actions
        }
    }
}

extension Amazon.`Selling Partner`.Solicitations.GetSolicitationActionsForOrderResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var actions: [Amazon.`Selling Partner`.Solicitations.GetSolicitationActionResponse]

        public init(actions: [Amazon.`Selling Partner`.Solicitations.GetSolicitationActionResponse]) {
            self.actions = actions
        }
    }
}
