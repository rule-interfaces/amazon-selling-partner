public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdhocDisbursementEvent: Hashable, Sendable, JSON.Coded {
        @Named("TransactionType")
        public var transactionType: String?
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("TransactionId")
        public var transactionId: String?
        @Named("TransactionAmount")
        public var transactionAmount: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(
            transactionType: String? = nil,
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            transactionId: String? = nil,
            transactionAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil
        ) {
            self.transactionType = transactionType
            self.postedDate = postedDate
            self.transactionId = transactionId
            self.transactionAmount = transactionAmount
        }
    }
}
