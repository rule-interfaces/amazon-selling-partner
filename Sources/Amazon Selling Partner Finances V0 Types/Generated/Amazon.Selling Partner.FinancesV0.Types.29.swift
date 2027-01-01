public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrialShipmentEvent: Hashable, Sendable, JSON.Coded {
        @Named("AmazonOrderId")
        public var amazonOrderId: String?
        @Named("FinancialEventGroupId")
        public var financialEventGroupId: String?
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("SKU")
        public var sku: String?
        @Named("FeeList")
        public var feeList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]?

        public init(
            amazonOrderId: String? = nil,
            financialEventGroupId: String? = nil,
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sku: String? = nil,
            feeList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]? = nil
        ) {
            self.amazonOrderId = amazonOrderId
            self.financialEventGroupId = financialEventGroupId
            self.postedDate = postedDate
            self.sku = sku
            self.feeList = feeList
        }
    }
}
