public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CouponPaymentEvent: Hashable, Sendable, JSON.Coded {
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("CouponId")
        public var couponId: String?
        @Named("SellerCouponDescription")
        public var sellerCouponDescription: String?
        @Named("ClipOrRedemptionCount")
        public var clipOrRedemptionCount: Int64?
        @Named("PaymentEventId")
        public var paymentEventId: String?
        @Named("FeeComponent")
        public var feeComponent: Amazon.`Selling Partner`.FinancesV0.FeeComponent?
        @Named("ChargeComponent")
        public var chargeComponent: Amazon.`Selling Partner`.FinancesV0.ChargeComponent?
        @Named("TotalAmount")
        public var totalAmount: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            couponId: String? = nil,
            sellerCouponDescription: String? = nil,
            clipOrRedemptionCount: Int64? = nil,
            paymentEventId: String? = nil,
            feeComponent: Amazon.`Selling Partner`.FinancesV0.FeeComponent? = nil,
            chargeComponent: Amazon.`Selling Partner`.FinancesV0.ChargeComponent? = nil,
            totalAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil
        ) {
            self.postedDate = postedDate
            self.couponId = couponId
            self.sellerCouponDescription = sellerCouponDescription
            self.clipOrRedemptionCount = clipOrRedemptionCount
            self.paymentEventId = paymentEventId
            self.feeComponent = feeComponent
            self.chargeComponent = chargeComponent
            self.totalAmount = totalAmount
        }
    }
}
