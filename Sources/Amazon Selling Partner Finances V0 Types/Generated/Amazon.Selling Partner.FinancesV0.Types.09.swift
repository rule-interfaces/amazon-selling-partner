public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EBTRefundReimbursementOnlyEvent: Hashable, Sendable, JSON.Coded {
        @Named("OrderId")
        public var orderId: String?
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Amount")
        public var amount: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(orderId: String? = nil, postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, amount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil) {
            self.orderId = orderId
            self.postedDate = postedDate
            self.amount = amount
        }
    }
}
