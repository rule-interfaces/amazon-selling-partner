import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Solicitations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSolicitationActionsForOrderResponse: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Amazon.SellingPartner.Solicitations.GetSolicitationActionsForOrderResponse.Links?
        @Named("_embedded")
        public var embedded: Amazon.SellingPartner.Solicitations.GetSolicitationActionsForOrderResponse.Embedded?
        public var errors: [Amazon.SellingPartner.Solicitations.Error]?

        public init(
            links: Amazon.SellingPartner.Solicitations.GetSolicitationActionsForOrderResponse.Links? = nil,
            embedded: Amazon.SellingPartner.Solicitations.GetSolicitationActionsForOrderResponse.Embedded? = nil,
            errors: [Amazon.SellingPartner.Solicitations.Error]? = nil
        ) {
            self.links = links
            self.embedded = embedded
            self.errors = errors
        }
    }
}

extension Amazon.SellingPartner.Solicitations.GetSolicitationActionsForOrderResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Amazon.SellingPartner.Solicitations.LinkObject
        public var actions: [Amazon.SellingPartner.Solicitations.LinkObject]

        public init(self _self: Amazon.SellingPartner.Solicitations.LinkObject, actions: [Amazon.SellingPartner.Solicitations.LinkObject]) {
            self.`self` = _self
            self.actions = actions
        }
    }
}

extension Amazon.SellingPartner.Solicitations.GetSolicitationActionsForOrderResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var actions: [Amazon.SellingPartner.Solicitations.GetSolicitationActionResponse]

        public init(actions: [Amazon.SellingPartner.Solicitations.GetSolicitationActionResponse]) {
            self.actions = actions
        }
    }
}
