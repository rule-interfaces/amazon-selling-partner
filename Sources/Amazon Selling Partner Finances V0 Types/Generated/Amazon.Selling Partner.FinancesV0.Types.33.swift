public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChargeRefundEvent: Hashable, Sendable, JSON.Coded {
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("ReasonCode")
        public var reasonCode: String?
        @Named("ReasonCodeDescription")
        public var reasonCodeDescription: String?
        @Named("ChargeRefundTransactions")
        public var chargeRefundTransactions: [Amazon.`Selling Partner`.FinancesV0.ChargeRefundTransaction]?

        public init(
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reasonCode: String? = nil,
            reasonCodeDescription: String? = nil,
            chargeRefundTransactions: [Amazon.`Selling Partner`.FinancesV0.ChargeRefundTransaction]? = nil
        ) {
            self.postedDate = postedDate
            self.reasonCode = reasonCode
            self.reasonCodeDescription = reasonCodeDescription
            self.chargeRefundTransactions = chargeRefundTransactions
        }
    }
}
