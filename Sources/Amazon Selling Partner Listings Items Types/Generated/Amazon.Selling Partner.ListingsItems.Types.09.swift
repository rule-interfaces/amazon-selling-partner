import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemProcurement: Hashable, Sendable, JSON.Coded {
        @Named("costPrice")
        public var costPrice: Amazon.`Selling Partner`.ListingsItems.Money

        public init(costPrice: Amazon.`Selling Partner`.ListingsItems.Money) {
            self.costPrice = costPrice
        }
    }
}
