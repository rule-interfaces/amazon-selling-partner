import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemPacking: Hashable, Sendable, JSON.Coded {
        @Named("giftOption")
        public var giftOption: Amazon.`Selling Partner`.Orders.GiftOption?
        @Named("serialNumberRequirement")
        public var serialNumberRequirement: Amazon.`Selling Partner`.Orders.SerialNumberRequirement?

        public init(giftOption: Amazon.`Selling Partner`.Orders.GiftOption? = nil, serialNumberRequirement: Amazon.`Selling Partner`.Orders.SerialNumberRequirement? = nil) {
            self.giftOption = giftOption
            self.serialNumberRequirement = serialNumberRequirement
        }
    }
}
