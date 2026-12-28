import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Solicitations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSchemaResponse: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Amazon.SellingPartner.Solicitations.GetSchemaResponse.Links?
        public var payload: JSON?
        public var errors: [Amazon.SellingPartner.Solicitations.Error]?

        public init(links: Amazon.SellingPartner.Solicitations.GetSchemaResponse.Links? = nil, payload: JSON? = nil, errors: [Amazon.SellingPartner.Solicitations.Error]? = nil) {
            self.links = links
            self.payload = payload
            self.errors = errors
        }
    }
}

extension Amazon.SellingPartner.Solicitations.GetSchemaResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Amazon.SellingPartner.Solicitations.LinkObject

        public init(self _self: Amazon.SellingPartner.Solicitations.LinkObject) {
            self.`self` = _self
        }
    }
}
