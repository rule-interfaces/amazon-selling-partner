import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoanServicingEvent: Hashable, Sendable, JSON.Coded {
        @Named("LoanAmount")
        public var loanAmount: Amazon.SellingPartner.FinancesV0.Currency?
        @Named("SourceBusinessEventType")
        public var sourceBusinessEventType: String?

        public init(loanAmount: Amazon.SellingPartner.FinancesV0.Currency? = nil, sourceBusinessEventType: String? = nil) {
            self.loanAmount = loanAmount
            self.sourceBusinessEventType = sourceBusinessEventType
        }
    }
}
