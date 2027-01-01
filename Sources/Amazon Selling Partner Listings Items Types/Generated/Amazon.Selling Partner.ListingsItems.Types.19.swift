import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplenishmentDiscount: Hashable, Sendable, JSON.Coded {
        @Named("discountPercentage")
        public var discountPercentage: Int64

        public init(discountPercentage: Int64) {
            self.discountPercentage = discountPercentage
        }
    }
}
