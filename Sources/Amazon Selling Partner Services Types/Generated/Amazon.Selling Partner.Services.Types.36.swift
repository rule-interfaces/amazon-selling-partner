import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Seller: Hashable, Sendable, JSON.Coded {
        @Named("sellerId")
        public var sellerId: String?

        public init(sellerId: String? = nil) {
            self.sellerId = sellerId
        }
    }
}
