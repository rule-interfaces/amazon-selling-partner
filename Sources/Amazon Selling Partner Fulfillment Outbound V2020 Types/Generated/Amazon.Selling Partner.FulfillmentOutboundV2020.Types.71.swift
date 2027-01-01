public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryMessage: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var locale: String?

        public init(text: String? = nil, locale: String? = nil) {
            self.text = text
            self.locale = locale
        }
    }
}
