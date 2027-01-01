import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("amazonSku")
        public var amazonSku: String

        public init(amazonSku: String) {
            self.amazonSku = amazonSku
        }
    }
}
