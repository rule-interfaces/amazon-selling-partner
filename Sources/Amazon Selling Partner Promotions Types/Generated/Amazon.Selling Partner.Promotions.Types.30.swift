import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariableFee: Hashable, Sendable, JSON.Coded {
        @Named("salesPercentage")
        public var salesPercentage: Double
        @Named("feeCapAmount")
        public var feeCapAmount: Amazon.`Selling Partner`.Promotions.Currency?

        public init(salesPercentage: Double, feeCapAmount: Amazon.`Selling Partner`.Promotions.Currency? = nil) {
            self.salesPercentage = salesPercentage
            self.feeCapAmount = feeCapAmount
        }
    }
}
