import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialEvents: Hashable, Sendable, JSON.Coded {
        @Named("ShipmentEventList")
        public var shipmentEventList: [Amazon.`Selling Partner`.FinancesV0.ShipmentEvent]?
        @Named("ShipmentSettleEventList")
        public var shipmentSettleEventList: [Amazon.`Selling Partner`.FinancesV0.ShipmentEvent]?
        @Named("RefundEventList")
        public var refundEventList: [Amazon.`Selling Partner`.FinancesV0.ShipmentEvent]?
        @Named("GuaranteeClaimEventList")
        public var guaranteeClaimEventList: [Amazon.`Selling Partner`.FinancesV0.ShipmentEvent]?
        @Named("EBTRefundReimbursementOnlyEventList")
        public var ebtRefundReimbursementOnlyEventList: [Amazon.`Selling Partner`.FinancesV0.EBTRefundReimbursementOnlyEvent]?
        @Named("ChargebackEventList")
        public var chargebackEventList: [Amazon.`Selling Partner`.FinancesV0.ShipmentEvent]?
        @Named("PayWithAmazonEventList")
        public var payWithAmazonEventList: [Amazon.`Selling Partner`.FinancesV0.PayWithAmazonEvent]?
        @Named("ServiceProviderCreditEventList")
        public var serviceProviderCreditEventList: [Amazon.`Selling Partner`.FinancesV0.SolutionProviderCreditEvent]?
        @Named("RetrochargeEventList")
        public var retrochargeEventList: [Amazon.`Selling Partner`.FinancesV0.RetrochargeEvent]?
        @Named("RentalTransactionEventList")
        public var rentalTransactionEventList: [Amazon.`Selling Partner`.FinancesV0.RentalTransactionEvent]?
        @Named("ProductAdsPaymentEventList")
        public var productAdsPaymentEventList: [Amazon.`Selling Partner`.FinancesV0.ProductAdsPaymentEvent]?
        @Named("ServiceFeeEventList")
        public var serviceFeeEventList: [Amazon.`Selling Partner`.FinancesV0.ServiceFeeEvent]?
        @Named("SellerDealPaymentEventList")
        public var sellerDealPaymentEventList: [Amazon.`Selling Partner`.FinancesV0.SellerDealPaymentEvent]?
        @Named("DebtRecoveryEventList")
        public var debtRecoveryEventList: [Amazon.`Selling Partner`.FinancesV0.DebtRecoveryEvent]?
        @Named("LoanServicingEventList")
        public var loanServicingEventList: [Amazon.`Selling Partner`.FinancesV0.LoanServicingEvent]?
        @Named("AdjustmentEventList")
        public var adjustmentEventList: [Amazon.`Selling Partner`.FinancesV0.AdjustmentEvent]?
        @Named("SAFETReimbursementEventList")
        public var safetReimbursementEventList: [Amazon.`Selling Partner`.FinancesV0.SAFETReimbursementEvent]?
        @Named("SellerReviewEnrollmentPaymentEventList")
        public var sellerReviewEnrollmentPaymentEventList: [Amazon.`Selling Partner`.FinancesV0.SellerReviewEnrollmentPaymentEvent]?
        @Named("FBALiquidationEventList")
        public var fbaLiquidationEventList: [Amazon.`Selling Partner`.FinancesV0.FBALiquidationEvent]?
        @Named("CouponPaymentEventList")
        public var couponPaymentEventList: [Amazon.`Selling Partner`.FinancesV0.CouponPaymentEvent]?
        @Named("ImagingServicesFeeEventList")
        public var imagingServicesFeeEventList: [Amazon.`Selling Partner`.FinancesV0.ImagingServicesFeeEvent]?
        @Named("NetworkComminglingTransactionEventList")
        public var networkComminglingTransactionEventList: [Amazon.`Selling Partner`.FinancesV0.NetworkComminglingTransactionEvent]?
        @Named("AffordabilityExpenseEventList")
        public var affordabilityExpenseEventList: [Amazon.`Selling Partner`.FinancesV0.AffordabilityExpenseEvent]?
        @Named("AffordabilityExpenseReversalEventList")
        public var affordabilityExpenseReversalEventList: [Amazon.`Selling Partner`.FinancesV0.AffordabilityExpenseEvent]?
        @Named("RemovalShipmentEventList")
        public var removalShipmentEventList: [Amazon.`Selling Partner`.FinancesV0.RemovalShipmentEvent]?
        @Named("RemovalShipmentAdjustmentEventList")
        public var removalShipmentAdjustmentEventList: [Amazon.`Selling Partner`.FinancesV0.RemovalShipmentAdjustmentEvent]?
        @Named("TrialShipmentEventList")
        public var trialShipmentEventList: [Amazon.`Selling Partner`.FinancesV0.TrialShipmentEvent]?
        @Named("TDSReimbursementEventList")
        public var tdsReimbursementEventList: [Amazon.`Selling Partner`.FinancesV0.TDSReimbursementEvent]?
        @Named("AdhocDisbursementEventList")
        public var adhocDisbursementEventList: [Amazon.`Selling Partner`.FinancesV0.AdhocDisbursementEvent]?
        @Named("TaxWithholdingEventList")
        public var taxWithholdingEventList: [Amazon.`Selling Partner`.FinancesV0.TaxWithholdingEvent]?
        @Named("ChargeRefundEventList")
        public var chargeRefundEventList: [Amazon.`Selling Partner`.FinancesV0.ChargeRefundEvent]?
        @Named("FailedAdhocDisbursementEventList")
        public var failedAdhocDisbursementEventList: [Amazon.`Selling Partner`.FinancesV0.FailedAdhocDisbursementEvent]?
        @Named("ValueAddedServiceChargeEventList")
        public var valueAddedServiceChargeEventList: [Amazon.`Selling Partner`.FinancesV0.ValueAddedServiceChargeEvent]?
        @Named("CapacityReservationBillingEventList")
        public var capacityReservationBillingEventList: [Amazon.`Selling Partner`.FinancesV0.CapacityReservationBillingEvent]?

        public init(
            shipmentEventList: [Amazon.`Selling Partner`.FinancesV0.ShipmentEvent]? = nil,
            shipmentSettleEventList: [Amazon.`Selling Partner`.FinancesV0.ShipmentEvent]? = nil,
            refundEventList: [Amazon.`Selling Partner`.FinancesV0.ShipmentEvent]? = nil,
            guaranteeClaimEventList: [Amazon.`Selling Partner`.FinancesV0.ShipmentEvent]? = nil,
            ebtRefundReimbursementOnlyEventList: [Amazon.`Selling Partner`.FinancesV0.EBTRefundReimbursementOnlyEvent]? = nil,
            chargebackEventList: [Amazon.`Selling Partner`.FinancesV0.ShipmentEvent]? = nil,
            payWithAmazonEventList: [Amazon.`Selling Partner`.FinancesV0.PayWithAmazonEvent]? = nil,
            serviceProviderCreditEventList: [Amazon.`Selling Partner`.FinancesV0.SolutionProviderCreditEvent]? = nil,
            retrochargeEventList: [Amazon.`Selling Partner`.FinancesV0.RetrochargeEvent]? = nil,
            rentalTransactionEventList: [Amazon.`Selling Partner`.FinancesV0.RentalTransactionEvent]? = nil,
            productAdsPaymentEventList: [Amazon.`Selling Partner`.FinancesV0.ProductAdsPaymentEvent]? = nil,
            serviceFeeEventList: [Amazon.`Selling Partner`.FinancesV0.ServiceFeeEvent]? = nil,
            sellerDealPaymentEventList: [Amazon.`Selling Partner`.FinancesV0.SellerDealPaymentEvent]? = nil,
            debtRecoveryEventList: [Amazon.`Selling Partner`.FinancesV0.DebtRecoveryEvent]? = nil,
            loanServicingEventList: [Amazon.`Selling Partner`.FinancesV0.LoanServicingEvent]? = nil,
            adjustmentEventList: [Amazon.`Selling Partner`.FinancesV0.AdjustmentEvent]? = nil,
            safetReimbursementEventList: [Amazon.`Selling Partner`.FinancesV0.SAFETReimbursementEvent]? = nil,
            sellerReviewEnrollmentPaymentEventList: [Amazon.`Selling Partner`.FinancesV0.SellerReviewEnrollmentPaymentEvent]? = nil,
            fbaLiquidationEventList: [Amazon.`Selling Partner`.FinancesV0.FBALiquidationEvent]? = nil,
            couponPaymentEventList: [Amazon.`Selling Partner`.FinancesV0.CouponPaymentEvent]? = nil,
            imagingServicesFeeEventList: [Amazon.`Selling Partner`.FinancesV0.ImagingServicesFeeEvent]? = nil,
            networkComminglingTransactionEventList: [Amazon.`Selling Partner`.FinancesV0.NetworkComminglingTransactionEvent]? = nil,
            affordabilityExpenseEventList: [Amazon.`Selling Partner`.FinancesV0.AffordabilityExpenseEvent]? = nil,
            affordabilityExpenseReversalEventList: [Amazon.`Selling Partner`.FinancesV0.AffordabilityExpenseEvent]? = nil,
            removalShipmentEventList: [Amazon.`Selling Partner`.FinancesV0.RemovalShipmentEvent]? = nil,
            removalShipmentAdjustmentEventList: [Amazon.`Selling Partner`.FinancesV0.RemovalShipmentAdjustmentEvent]? = nil,
            trialShipmentEventList: [Amazon.`Selling Partner`.FinancesV0.TrialShipmentEvent]? = nil,
            tdsReimbursementEventList: [Amazon.`Selling Partner`.FinancesV0.TDSReimbursementEvent]? = nil,
            adhocDisbursementEventList: [Amazon.`Selling Partner`.FinancesV0.AdhocDisbursementEvent]? = nil,
            taxWithholdingEventList: [Amazon.`Selling Partner`.FinancesV0.TaxWithholdingEvent]? = nil,
            chargeRefundEventList: [Amazon.`Selling Partner`.FinancesV0.ChargeRefundEvent]? = nil,
            failedAdhocDisbursementEventList: [Amazon.`Selling Partner`.FinancesV0.FailedAdhocDisbursementEvent]? = nil,
            valueAddedServiceChargeEventList: [Amazon.`Selling Partner`.FinancesV0.ValueAddedServiceChargeEvent]? = nil,
            capacityReservationBillingEventList: [Amazon.`Selling Partner`.FinancesV0.CapacityReservationBillingEvent]? = nil
        ) {
            self.shipmentEventList = shipmentEventList
            self.shipmentSettleEventList = shipmentSettleEventList
            self.refundEventList = refundEventList
            self.guaranteeClaimEventList = guaranteeClaimEventList
            self.ebtRefundReimbursementOnlyEventList = ebtRefundReimbursementOnlyEventList
            self.chargebackEventList = chargebackEventList
            self.payWithAmazonEventList = payWithAmazonEventList
            self.serviceProviderCreditEventList = serviceProviderCreditEventList
            self.retrochargeEventList = retrochargeEventList
            self.rentalTransactionEventList = rentalTransactionEventList
            self.productAdsPaymentEventList = productAdsPaymentEventList
            self.serviceFeeEventList = serviceFeeEventList
            self.sellerDealPaymentEventList = sellerDealPaymentEventList
            self.debtRecoveryEventList = debtRecoveryEventList
            self.loanServicingEventList = loanServicingEventList
            self.adjustmentEventList = adjustmentEventList
            self.safetReimbursementEventList = safetReimbursementEventList
            self.sellerReviewEnrollmentPaymentEventList = sellerReviewEnrollmentPaymentEventList
            self.fbaLiquidationEventList = fbaLiquidationEventList
            self.couponPaymentEventList = couponPaymentEventList
            self.imagingServicesFeeEventList = imagingServicesFeeEventList
            self.networkComminglingTransactionEventList = networkComminglingTransactionEventList
            self.affordabilityExpenseEventList = affordabilityExpenseEventList
            self.affordabilityExpenseReversalEventList = affordabilityExpenseReversalEventList
            self.removalShipmentEventList = removalShipmentEventList
            self.removalShipmentAdjustmentEventList = removalShipmentAdjustmentEventList
            self.trialShipmentEventList = trialShipmentEventList
            self.tdsReimbursementEventList = tdsReimbursementEventList
            self.adhocDisbursementEventList = adhocDisbursementEventList
            self.taxWithholdingEventList = taxWithholdingEventList
            self.chargeRefundEventList = chargeRefundEventList
            self.failedAdhocDisbursementEventList = failedAdhocDisbursementEventList
            self.valueAddedServiceChargeEventList = valueAddedServiceChargeEventList
            self.capacityReservationBillingEventList = capacityReservationBillingEventList
        }
    }
}
