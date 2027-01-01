import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Carrier: Hashable, Sendable, JSON.Coded {
        @Named("alphaCode")
        public var alphaCode: String?
        public var name: String?

        public init(alphaCode: String? = nil, name: String? = nil) {
            self.alphaCode = alphaCode
            self.name = name
        }
    }
}
