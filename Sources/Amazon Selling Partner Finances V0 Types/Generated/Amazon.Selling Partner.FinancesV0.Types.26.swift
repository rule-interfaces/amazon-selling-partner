public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AffordabilityExpenseEvent: Hashable, Sendable, JSON.Coded {
        @Named("TaxTypeCGST")
        public var taxTypeCgst: Amazon.`Selling Partner`.FinancesV0.Currency
        @Named("TaxTypeSGST")
        public var taxTypeSgst: Amazon.`Selling Partner`.FinancesV0.Currency
        @Named("TaxTypeIGST")
        public var taxTypeIgst: Amazon.`Selling Partner`.FinancesV0.Currency
        @Named("AmazonOrderId")
        public var amazonOrderId: String?
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("MarketplaceId")
        public var marketplaceId: String?
        @Named("TransactionType")
        public var transactionType: String?
        @Named("BaseExpense")
        public var baseExpense: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("TotalExpense")
        public var totalExpense: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(
            taxTypeCgst: Amazon.`Selling Partner`.FinancesV0.Currency,
            taxTypeSgst: Amazon.`Selling Partner`.FinancesV0.Currency,
            taxTypeIgst: Amazon.`Selling Partner`.FinancesV0.Currency,
            amazonOrderId: String? = nil,
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            marketplaceId: String? = nil,
            transactionType: String? = nil,
            baseExpense: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            totalExpense: Amazon.`Selling Partner`.FinancesV0.Currency? = nil
        ) {
            self.taxTypeCgst = taxTypeCgst
            self.taxTypeSgst = taxTypeSgst
            self.taxTypeIgst = taxTypeIgst
            self.amazonOrderId = amazonOrderId
            self.postedDate = postedDate
            self.marketplaceId = marketplaceId
            self.transactionType = transactionType
            self.baseExpense = baseExpense
            self.totalExpense = totalExpense
        }
    }
}
