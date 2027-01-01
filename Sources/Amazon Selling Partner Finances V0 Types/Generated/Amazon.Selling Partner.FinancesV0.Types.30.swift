public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TDSReimbursementEvent: Hashable, Sendable, JSON.Coded {
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("TDSOrderId")
        public var tdsOrderId: String?
        @Named("ReimbursedAmount")
        public var reimbursedAmount: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, tdsOrderId: String? = nil, reimbursedAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil) {
            self.postedDate = postedDate
            self.tdsOrderId = tdsOrderId
            self.reimbursedAmount = reimbursedAmount
        }
    }
}
