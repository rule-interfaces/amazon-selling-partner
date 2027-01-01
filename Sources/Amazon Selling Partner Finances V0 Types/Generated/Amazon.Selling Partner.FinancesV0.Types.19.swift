public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdjustmentEvent: Hashable, Sendable, JSON.Coded {
        @Named("AdjustmentType")
        public var adjustmentType: String?
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("StoreName")
        public var storeName: String?
        @Named("AdjustmentAmount")
        public var adjustmentAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("AdjustmentItemList")
        public var adjustmentItemList: [Amazon.`Selling Partner`.FinancesV0.AdjustmentItem]?

        public init(
            adjustmentType: String? = nil,
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            storeName: String? = nil,
            adjustmentAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            adjustmentItemList: [Amazon.`Selling Partner`.FinancesV0.AdjustmentItem]? = nil
        ) {
            self.adjustmentType = adjustmentType
            self.postedDate = postedDate
            self.storeName = storeName
            self.adjustmentAmount = adjustmentAmount
            self.adjustmentItemList = adjustmentItemList
        }
    }
}
