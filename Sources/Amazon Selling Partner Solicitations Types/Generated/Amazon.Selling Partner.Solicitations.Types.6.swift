import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Solicitations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSchemaResponse: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Amazon.`Selling Partner`.Solicitations.GetSchemaResponse.Links?
        public var payload: JSON?
        public var errors: [Amazon.`Selling Partner`.Solicitations.Error]?

        public init(links: Amazon.`Selling Partner`.Solicitations.GetSchemaResponse.Links? = nil, payload: JSON? = nil, errors: [Amazon.`Selling Partner`.Solicitations.Error]? = nil) {
            self.links = links
            self.payload = payload
            self.errors = errors
        }
    }
}

extension Amazon.`Selling Partner`.Solicitations.GetSchemaResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Amazon.`Selling Partner`.Solicitations.LinkObject

        public init(self _self: Amazon.`Selling Partner`.Solicitations.LinkObject) {
            self.`self` = _self
        }
    }
}
