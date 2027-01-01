import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelectionRules: Hashable, Sendable, JSON.Coded {
        @Named("excludedItems")
        public var excludedItems: [Amazon.`Selling Partner`.Promotions.Item]?

        public init(excludedItems: [Amazon.`Selling Partner`.Promotions.Item]? = nil) {
            self.excludedItems = excludedItems
        }
    }
}
