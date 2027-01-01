import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuyerCustomizedInfoDetail: Hashable, Sendable, JSON.Coded {
        @Named("CustomizedURL")
        public var customizedUrl: String?

        public init(customizedUrl: String? = nil) {
            self.customizedUrl = customizedUrl
        }
    }
}
