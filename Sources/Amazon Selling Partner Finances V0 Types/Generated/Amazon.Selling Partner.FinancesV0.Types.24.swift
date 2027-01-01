public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagingServicesFeeEvent: Hashable, Sendable, JSON.Coded {
        @Named("ImagingRequestBillingItemID")
        public var imagingRequestBillingItemId: String?
        @Named("ASIN")
        public var asin: String?
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("FeeList")
        public var feeList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]?

        public init(
            imagingRequestBillingItemId: String? = nil,
            asin: String? = nil,
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            feeList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]? = nil
        ) {
            self.imagingRequestBillingItemId = imagingRequestBillingItemId
            self.asin = asin
            self.postedDate = postedDate
            self.feeList = feeList
        }
    }
}
