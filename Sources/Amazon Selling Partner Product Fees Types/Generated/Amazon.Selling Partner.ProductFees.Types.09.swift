public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeesEstimate: Hashable, Sendable, JSON.Coded {
        @Named("TimeOfFeesEstimation")
        public var timeOfFeesEstimation: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("TotalFeesEstimate")
        public var totalFeesEstimate: Amazon.`Selling Partner`.ProductFees.MoneyType?
        @Named("FeeDetailList")
        public var feeDetailList: [Amazon.`Selling Partner`.ProductFees.FeeDetail]?

        public init(
            timeOfFeesEstimation: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            totalFeesEstimate: Amazon.`Selling Partner`.ProductFees.MoneyType? = nil,
            feeDetailList: [Amazon.`Selling Partner`.ProductFees.FeeDetail]? = nil
        ) {
            self.timeOfFeesEstimation = timeOfFeesEstimation
            self.totalFeesEstimate = totalFeesEstimate
            self.feeDetailList = feeDetailList
        }
    }
}
