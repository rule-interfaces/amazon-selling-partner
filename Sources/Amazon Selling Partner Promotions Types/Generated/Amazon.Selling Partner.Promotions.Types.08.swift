import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseRequirements: Hashable, Sendable, JSON.Coded {
        public var selection: Amazon.`Selling Partner`.Promotions.Selection
        public var condition: Amazon.`Selling Partner`.Promotions.PurchaseCondition
        @Named("claimCode")
        public var claimCode: Amazon.`Selling Partner`.Promotions.ClaimCode?

        public init(
            selection: Amazon.`Selling Partner`.Promotions.Selection,
            condition: Amazon.`Selling Partner`.Promotions.PurchaseCondition,
            claimCode: Amazon.`Selling Partner`.Promotions.ClaimCode? = nil
        ) {
            self.selection = selection
            self.condition = condition
            self.claimCode = claimCode
        }
    }
}
