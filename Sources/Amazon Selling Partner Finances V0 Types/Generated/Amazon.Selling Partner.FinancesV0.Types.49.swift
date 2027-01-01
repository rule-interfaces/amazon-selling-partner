public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxWithholdingPeriod: Hashable, Sendable, JSON.Coded {
        @Named("StartDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("EndDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}
