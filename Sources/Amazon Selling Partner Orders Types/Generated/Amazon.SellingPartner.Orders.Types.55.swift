import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemPacking: Hashable, Sendable, JSON.Coded {
        @Named("giftOption")
        public var giftOption: Amazon.SellingPartner.Orders.GiftOption?
        @Named("serialNumberRequirement")
        public var serialNumberRequirement: Amazon.SellingPartner.Orders.SerialNumberRequirement?

        public init(giftOption: Amazon.SellingPartner.Orders.GiftOption? = nil, serialNumberRequirement: Amazon.SellingPartner.Orders.SerialNumberRequirement? = nil) {
            self.giftOption = giftOption
            self.serialNumberRequirement = serialNumberRequirement
        }
    }
}
