import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MessagingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMessagingActionResponse: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Amazon.`Selling Partner`.MessagingV1.GetMessagingActionResponse.Links?
        @Named("_embedded")
        public var embedded: Amazon.`Selling Partner`.MessagingV1.GetMessagingActionResponse.Embedded?
        public var payload: Amazon.`Selling Partner`.MessagingV1.MessagingAction?
        public var errors: [Amazon.`Selling Partner`.MessagingV1.Error]?

        public init(
            links: Amazon.`Selling Partner`.MessagingV1.GetMessagingActionResponse.Links? = nil,
            embedded: Amazon.`Selling Partner`.MessagingV1.GetMessagingActionResponse.Embedded? = nil,
            payload: Amazon.`Selling Partner`.MessagingV1.MessagingAction? = nil,
            errors: [Amazon.`Selling Partner`.MessagingV1.Error]? = nil
        ) {
            self.links = links
            self.embedded = embedded
            self.payload = payload
            self.errors = errors
        }
    }
}

extension Amazon.`Selling Partner`.MessagingV1.GetMessagingActionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Amazon.`Selling Partner`.MessagingV1.LinkObject
        public var schema: Amazon.`Selling Partner`.MessagingV1.LinkObject

        public init(self _self: Amazon.`Selling Partner`.MessagingV1.LinkObject, schema: Amazon.`Selling Partner`.MessagingV1.LinkObject) {
            self.`self` = _self
            self.schema = schema
        }
    }
}

extension Amazon.`Selling Partner`.MessagingV1.GetMessagingActionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var schema: Amazon.`Selling Partner`.MessagingV1.GetSchemaResponse?

        public init(schema: Amazon.`Selling Partner`.MessagingV1.GetSchemaResponse? = nil) {
            self.schema = schema
        }
    }
}
