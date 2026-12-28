import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.MessagingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMessagingActionResponse: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Amazon.SellingPartner.MessagingV1.GetMessagingActionResponse.Links?
        @Named("_embedded")
        public var embedded: Amazon.SellingPartner.MessagingV1.GetMessagingActionResponse.Embedded?
        public var payload: Amazon.SellingPartner.MessagingV1.MessagingAction?
        public var errors: [Amazon.SellingPartner.MessagingV1.Error]?

        public init(
            links: Amazon.SellingPartner.MessagingV1.GetMessagingActionResponse.Links? = nil,
            embedded: Amazon.SellingPartner.MessagingV1.GetMessagingActionResponse.Embedded? = nil,
            payload: Amazon.SellingPartner.MessagingV1.MessagingAction? = nil,
            errors: [Amazon.SellingPartner.MessagingV1.Error]? = nil
        ) {
            self.links = links
            self.embedded = embedded
            self.payload = payload
            self.errors = errors
        }
    }
}

extension Amazon.SellingPartner.MessagingV1.GetMessagingActionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Amazon.SellingPartner.MessagingV1.LinkObject
        public var schema: Amazon.SellingPartner.MessagingV1.LinkObject

        public init(self _self: Amazon.SellingPartner.MessagingV1.LinkObject, schema: Amazon.SellingPartner.MessagingV1.LinkObject) {
            self.`self` = _self
            self.schema = schema
        }
    }
}

extension Amazon.SellingPartner.MessagingV1.GetMessagingActionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var schema: Amazon.SellingPartner.MessagingV1.GetSchemaResponse?

        public init(schema: Amazon.SellingPartner.MessagingV1.GetSchemaResponse? = nil) {
            self.schema = schema
        }
    }
}
