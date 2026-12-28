import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FinanceRemittance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRemittanceResponse: Hashable, Sendable, JSON.Coded {
        @Named("remittanceHeader")
        public var remittanceHeader: Amazon.SellingPartner.FinanceRemittance.RemittanceHeader?
        @Named("nextTokenForLineItems")
        public var nextTokenForLineItems: String?
        @Named("remittanceItems")
        public var remittanceItems: [Amazon.SellingPartner.FinanceRemittance.RemittanceItem]?

        public init(
            remittanceHeader: Amazon.SellingPartner.FinanceRemittance.RemittanceHeader? = nil,
            nextTokenForLineItems: String? = nil,
            remittanceItems: [Amazon.SellingPartner.FinanceRemittance.RemittanceItem]? = nil
        ) {
            self.remittanceHeader = remittanceHeader
            self.nextTokenForLineItems = nextTokenForLineItems
            self.remittanceItems = remittanceItems
        }
    }
}
