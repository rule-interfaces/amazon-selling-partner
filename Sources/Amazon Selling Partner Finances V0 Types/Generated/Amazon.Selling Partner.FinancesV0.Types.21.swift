public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerReviewEnrollmentPaymentEvent: Hashable, Sendable, JSON.Coded {
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("EnrollmentId")
        public var enrollmentId: String?
        @Named("ParentASIN")
        public var parentAsin: String?
        @Named("FeeComponent")
        public var feeComponent: Amazon.`Selling Partner`.FinancesV0.FeeComponent?
        @Named("ChargeComponent")
        public var chargeComponent: Amazon.`Selling Partner`.FinancesV0.ChargeComponent?
        @Named("TotalAmount")
        public var totalAmount: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enrollmentId: String? = nil,
            parentAsin: String? = nil,
            feeComponent: Amazon.`Selling Partner`.FinancesV0.FeeComponent? = nil,
            chargeComponent: Amazon.`Selling Partner`.FinancesV0.ChargeComponent? = nil,
            totalAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil
        ) {
            self.postedDate = postedDate
            self.enrollmentId = enrollmentId
            self.parentAsin = parentAsin
            self.feeComponent = feeComponent
            self.chargeComponent = chargeComponent
            self.totalAmount = totalAmount
        }
    }
}
