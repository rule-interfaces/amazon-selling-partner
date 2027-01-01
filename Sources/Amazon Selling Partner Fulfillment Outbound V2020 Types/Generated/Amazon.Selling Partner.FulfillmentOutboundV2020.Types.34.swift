import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("merchantSku")
        public var merchantSku: String

        public init(merchantSku: String) {
            self.merchantSku = merchantSku
        }
    }
}
