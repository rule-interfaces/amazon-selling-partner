import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftOption: Hashable, Sendable, JSON.Coded {
        @Named("giftMessage")
        public var giftMessage: String?
        @Named("giftWrapLevel")
        public var giftWrapLevel: String?

        public init(giftMessage: String? = nil, giftWrapLevel: String? = nil) {
            self.giftMessage = giftMessage
            self.giftWrapLevel = giftWrapLevel
        }
    }
}
