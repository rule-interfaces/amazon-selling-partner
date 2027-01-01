public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MessagingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var buyer: Amazon.`Selling Partner`.MessagingV1.GetAttributesResponse.Buyer?
        public var errors: [Amazon.`Selling Partner`.MessagingV1.Error]?

        public init(buyer: Amazon.`Selling Partner`.MessagingV1.GetAttributesResponse.Buyer? = nil, errors: [Amazon.`Selling Partner`.MessagingV1.Error]? = nil) {
            self.buyer = buyer
            self.errors = errors
        }
    }
}

extension Amazon.`Selling Partner`.MessagingV1.GetAttributesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Buyer: Hashable, Sendable, JSON.Coded {
        public var locale: String?

        public init(locale: String? = nil) {
            self.locale = locale
        }
    }
}
