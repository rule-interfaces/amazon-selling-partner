import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentOrderStatusProductIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("amazonSku")
        public var amazonSku: String
        @Rest
        public var additional: [String: JSON]

        public init(amazonSku: String, additional: [String: JSON] = [:]) {
            self.amazonSku = amazonSku
            self.additional = additional
        }
    }
}
