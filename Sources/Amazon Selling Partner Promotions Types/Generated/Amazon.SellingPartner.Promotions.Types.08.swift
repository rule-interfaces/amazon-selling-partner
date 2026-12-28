import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseRequirements: Hashable, Sendable, JSON.Coded {
        public var selection: Amazon.SellingPartner.Promotions.Selection
        public var condition: Amazon.SellingPartner.Promotions.PurchaseCondition
        @Named("claimCode")
        public var claimCode: Amazon.SellingPartner.Promotions.ClaimCode?

        public init(
            selection: Amazon.SellingPartner.Promotions.Selection,
            condition: Amazon.SellingPartner.Promotions.PurchaseCondition,
            claimCode: Amazon.SellingPartner.Promotions.ClaimCode? = nil
        ) {
            self.selection = selection
            self.condition = condition
            self.claimCode = claimCode
        }
    }
}
