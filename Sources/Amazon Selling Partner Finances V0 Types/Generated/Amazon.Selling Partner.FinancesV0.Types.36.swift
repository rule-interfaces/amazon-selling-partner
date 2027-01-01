public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapacityReservationBillingEvent: Hashable, Sendable, JSON.Coded {
        @Named("TransactionType")
        public var transactionType: String?
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Description")
        public var description: String?
        @Named("TransactionAmount")
        public var transactionAmount: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(
            transactionType: String? = nil,
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            transactionAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil
        ) {
            self.transactionType = transactionType
            self.postedDate = postedDate
            self.description = description
            self.transactionAmount = transactionAmount
        }
    }
}
