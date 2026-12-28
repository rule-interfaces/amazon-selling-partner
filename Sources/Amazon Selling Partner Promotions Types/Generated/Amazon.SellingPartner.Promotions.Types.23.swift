import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelectionRules: Hashable, Sendable, JSON.Coded {
        @Named("excludedItems")
        public var excludedItems: [Amazon.SellingPartner.Promotions.Item]?

        public init(excludedItems: [Amazon.SellingPartner.Promotions.Item]? = nil) {
            self.excludedItems = excludedItems
        }
    }
}
