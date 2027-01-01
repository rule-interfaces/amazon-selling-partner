public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkComminglingTransactionEvent: Hashable, Sendable, JSON.Coded {
        @Named("TransactionType")
        public var transactionType: String?
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("NetCoTransactionID")
        public var netCoTransactionId: String?
        @Named("SwapReason")
        public var swapReason: String?
        @Named("ASIN")
        public var asin: String?
        @Named("MarketplaceId")
        public var marketplaceId: String?
        @Named("TaxExclusiveAmount")
        public var taxExclusiveAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("TaxAmount")
        public var taxAmount: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(
            transactionType: String? = nil,
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            netCoTransactionId: String? = nil,
            swapReason: String? = nil,
            asin: String? = nil,
            marketplaceId: String? = nil,
            taxExclusiveAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            taxAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil
        ) {
            self.transactionType = transactionType
            self.postedDate = postedDate
            self.netCoTransactionId = netCoTransactionId
            self.swapReason = swapReason
            self.asin = asin
            self.marketplaceId = marketplaceId
            self.taxExclusiveAmount = taxExclusiveAmount
            self.taxAmount = taxAmount
        }
    }
}
