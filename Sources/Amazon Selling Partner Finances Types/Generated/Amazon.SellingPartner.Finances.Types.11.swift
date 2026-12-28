import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Breakdown: Hashable, Sendable, JSON.Coded {
        @Named("breakdownType")
        public var breakdownType: String?
        @Named("breakdownAmount")
        public var breakdownAmount: Amazon.SellingPartner.Finances.Currency?
        public var breakdowns: [Amazon.SellingPartner.Finances.Breakdown]?

        public init(breakdownType: String? = nil, breakdownAmount: Amazon.SellingPartner.Finances.Currency? = nil, breakdowns: [Amazon.SellingPartner.Finances.Breakdown]? = nil) {
            self.breakdownType = breakdownType
            self.breakdownAmount = breakdownAmount
            self.breakdowns = breakdowns
        }
    }
}
