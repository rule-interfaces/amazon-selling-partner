import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinanceRemittance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRemittanceResponse: Hashable, Sendable, JSON.Coded {
        @Named("remittanceHeader")
        public var remittanceHeader: Amazon.`Selling Partner`.FinanceRemittance.RemittanceHeader?
        @Named("nextTokenForLineItems")
        public var nextTokenForLineItems: String?
        @Named("remittanceItems")
        public var remittanceItems: [Amazon.`Selling Partner`.FinanceRemittance.RemittanceItem]?

        public init(
            remittanceHeader: Amazon.`Selling Partner`.FinanceRemittance.RemittanceHeader? = nil,
            nextTokenForLineItems: String? = nil,
            remittanceItems: [Amazon.`Selling Partner`.FinanceRemittance.RemittanceItem]? = nil
        ) {
            self.remittanceHeader = remittanceHeader
            self.nextTokenForLineItems = nextTokenForLineItems
            self.remittanceItems = remittanceItems
        }
    }
}
