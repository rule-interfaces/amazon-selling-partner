import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductInfoDetail: Hashable, Sendable, JSON.Coded {
        @Named("NumberOfItems")
        public var numberOfItems: String?

        public init(numberOfItems: String? = nil) {
            self.numberOfItems = numberOfItems
        }
    }
}
