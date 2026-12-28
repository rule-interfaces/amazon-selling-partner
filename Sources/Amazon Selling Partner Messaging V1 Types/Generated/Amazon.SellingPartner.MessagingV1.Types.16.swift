import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.MessagingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSchemaResponse: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Amazon.SellingPartner.MessagingV1.GetSchemaResponse.Links?
        public var payload: JSON?
        public var errors: [Amazon.SellingPartner.MessagingV1.Error]?

        public init(links: Amazon.SellingPartner.MessagingV1.GetSchemaResponse.Links? = nil, payload: JSON? = nil, errors: [Amazon.SellingPartner.MessagingV1.Error]? = nil) {
            self.links = links
            self.payload = payload
            self.errors = errors
        }
    }
}

extension Amazon.SellingPartner.MessagingV1.GetSchemaResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Amazon.SellingPartner.MessagingV1.LinkObject

        public init(self _self: Amazon.SellingPartner.MessagingV1.LinkObject) {
            self.`self` = _self
        }
    }
}
