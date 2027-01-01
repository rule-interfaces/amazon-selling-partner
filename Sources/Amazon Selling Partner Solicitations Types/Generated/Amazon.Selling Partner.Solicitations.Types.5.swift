import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Solicitations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSolicitationActionResponse: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Amazon.`Selling Partner`.Solicitations.GetSolicitationActionResponse.Links?
        @Named("_embedded")
        public var embedded: Amazon.`Selling Partner`.Solicitations.GetSolicitationActionResponse.Embedded?
        public var payload: Amazon.`Selling Partner`.Solicitations.SolicitationsAction?
        public var errors: [Amazon.`Selling Partner`.Solicitations.Error]?

        public init(
            links: Amazon.`Selling Partner`.Solicitations.GetSolicitationActionResponse.Links? = nil,
            embedded: Amazon.`Selling Partner`.Solicitations.GetSolicitationActionResponse.Embedded? = nil,
            payload: Amazon.`Selling Partner`.Solicitations.SolicitationsAction? = nil,
            errors: [Amazon.`Selling Partner`.Solicitations.Error]? = nil
        ) {
            self.links = links
            self.embedded = embedded
            self.payload = payload
            self.errors = errors
        }
    }
}

extension Amazon.`Selling Partner`.Solicitations.GetSolicitationActionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var schema: Amazon.`Selling Partner`.Solicitations.LinkObject
        public var `self`: Amazon.`Selling Partner`.Solicitations.LinkObject?

        public init(schema: Amazon.`Selling Partner`.Solicitations.LinkObject, self _self: Amazon.`Selling Partner`.Solicitations.LinkObject? = nil) {
            self.schema = schema
            self.`self` = _self
        }
    }
}

extension Amazon.`Selling Partner`.Solicitations.GetSolicitationActionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var schema: Amazon.`Selling Partner`.Solicitations.GetSchemaResponse?

        public init(schema: Amazon.`Selling Partner`.Solicitations.GetSchemaResponse? = nil) {
            self.schema = schema
        }
    }
}
