import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAFETReimbursementItem: Hashable, Sendable, JSON.Coded {
        @Named("itemChargeList")
        public var itemChargeList: [Amazon.`Selling Partner`.FinancesV0.ChargeComponent]?
        @Named("productDescription")
        public var productDescription: String?
        public var quantity: String?

        public init(itemChargeList: [Amazon.`Selling Partner`.FinancesV0.ChargeComponent]? = nil, productDescription: String? = nil, quantity: String? = nil) {
            self.itemChargeList = itemChargeList
            self.productDescription = productDescription
            self.quantity = quantity
        }
    }
}
