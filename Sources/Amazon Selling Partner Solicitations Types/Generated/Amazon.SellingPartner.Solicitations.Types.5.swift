import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Solicitations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSolicitationActionResponse: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Amazon.SellingPartner.Solicitations.GetSolicitationActionResponse.Links?
        @Named("_embedded")
        public var embedded: Amazon.SellingPartner.Solicitations.GetSolicitationActionResponse.Embedded?
        public var payload: Amazon.SellingPartner.Solicitations.SolicitationsAction?
        public var errors: [Amazon.SellingPartner.Solicitations.Error]?

        public init(
            links: Amazon.SellingPartner.Solicitations.GetSolicitationActionResponse.Links? = nil,
            embedded: Amazon.SellingPartner.Solicitations.GetSolicitationActionResponse.Embedded? = nil,
            payload: Amazon.SellingPartner.Solicitations.SolicitationsAction? = nil,
            errors: [Amazon.SellingPartner.Solicitations.Error]? = nil
        ) {
            self.links = links
            self.embedded = embedded
            self.payload = payload
            self.errors = errors
        }
    }
}

extension Amazon.SellingPartner.Solicitations.GetSolicitationActionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var schema: Amazon.SellingPartner.Solicitations.LinkObject
        public var `self`: Amazon.SellingPartner.Solicitations.LinkObject?

        public init(schema: Amazon.SellingPartner.Solicitations.LinkObject, self _self: Amazon.SellingPartner.Solicitations.LinkObject? = nil) {
            self.schema = schema
            self.`self` = _self
        }
    }
}

extension Amazon.SellingPartner.Solicitations.GetSolicitationActionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var schema: Amazon.SellingPartner.Solicitations.GetSchemaResponse?

        public init(schema: Amazon.SellingPartner.Solicitations.GetSchemaResponse? = nil) {
            self.schema = schema
        }
    }
}
