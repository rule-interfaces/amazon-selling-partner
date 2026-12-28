import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemProcurement: Hashable, Sendable, JSON.Coded {
        @Named("costPrice")
        public var costPrice: Amazon.SellingPartner.ListingsItems.Money

        public init(costPrice: Amazon.SellingPartner.ListingsItems.Money) {
            self.costPrice = costPrice
        }
    }
}
