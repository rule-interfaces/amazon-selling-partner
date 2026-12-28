import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialEvents: Hashable, Sendable, JSON.Coded {
        @Named("ShipmentEventList")
        public var shipmentEventList: [Amazon.SellingPartner.FinancesV0.ShipmentEvent]?
        @Named("ShipmentSettleEventList")
        public var shipmentSettleEventList: [Amazon.SellingPartner.FinancesV0.ShipmentEvent]?
        @Named("RefundEventList")
        public var refundEventList: [Amazon.SellingPartner.FinancesV0.ShipmentEvent]?
        @Named("GuaranteeClaimEventList")
        public var guaranteeClaimEventList: [Amazon.SellingPartner.FinancesV0.ShipmentEvent]?
        @Named("EBTRefundReimbursementOnlyEventList")
        public var ebtRefundReimbursementOnlyEventList: [Amazon.SellingPartner.FinancesV0.EBTRefundReimbursementOnlyEvent]?
        @Named("ChargebackEventList")
        public var chargebackEventList: [Amazon.SellingPartner.FinancesV0.ShipmentEvent]?
        @Named("PayWithAmazonEventList")
        public var payWithAmazonEventList: [Amazon.SellingPartner.FinancesV0.PayWithAmazonEvent]?
        @Named("ServiceProviderCreditEventList")
        public var serviceProviderCreditEventList: [Amazon.SellingPartner.FinancesV0.SolutionProviderCreditEvent]?
        @Named("RetrochargeEventList")
        public var retrochargeEventList: [Amazon.SellingPartner.FinancesV0.RetrochargeEvent]?
        @Named("RentalTransactionEventList")
        public var rentalTransactionEventList: [Amazon.SellingPartner.FinancesV0.RentalTransactionEvent]?
        @Named("ProductAdsPaymentEventList")
        public var productAdsPaymentEventList: [Amazon.SellingPartner.FinancesV0.ProductAdsPaymentEvent]?
        @Named("ServiceFeeEventList")
        public var serviceFeeEventList: [Amazon.SellingPartner.FinancesV0.ServiceFeeEvent]?
        @Named("SellerDealPaymentEventList")
        public var sellerDealPaymentEventList: [Amazon.SellingPartner.FinancesV0.SellerDealPaymentEvent]?
        @Named("DebtRecoveryEventList")
        public var debtRecoveryEventList: [Amazon.SellingPartner.FinancesV0.DebtRecoveryEvent]?
        @Named("LoanServicingEventList")
        public var loanServicingEventList: [Amazon.SellingPartner.FinancesV0.LoanServicingEvent]?
        @Named("AdjustmentEventList")
        public var adjustmentEventList: [Amazon.SellingPartner.FinancesV0.AdjustmentEvent]?
        @Named("SAFETReimbursementEventList")
        public var safetReimbursementEventList: [Amazon.SellingPartner.FinancesV0.SAFETReimbursementEvent]?
        @Named("SellerReviewEnrollmentPaymentEventList")
        public var sellerReviewEnrollmentPaymentEventList: [Amazon.SellingPartner.FinancesV0.SellerReviewEnrollmentPaymentEvent]?
        @Named("FBALiquidationEventList")
        public var fbaLiquidationEventList: [Amazon.SellingPartner.FinancesV0.FBALiquidationEvent]?
        @Named("CouponPaymentEventList")
        public var couponPaymentEventList: [Amazon.SellingPartner.FinancesV0.CouponPaymentEvent]?
        @Named("ImagingServicesFeeEventList")
        public var imagingServicesFeeEventList: [Amazon.SellingPartner.FinancesV0.ImagingServicesFeeEvent]?
        @Named("NetworkComminglingTransactionEventList")
        public var networkComminglingTransactionEventList: [Amazon.SellingPartner.FinancesV0.NetworkComminglingTransactionEvent]?
        @Named("AffordabilityExpenseEventList")
        public var affordabilityExpenseEventList: [Amazon.SellingPartner.FinancesV0.AffordabilityExpenseEvent]?
        @Named("AffordabilityExpenseReversalEventList")
        public var affordabilityExpenseReversalEventList: [Amazon.SellingPartner.FinancesV0.AffordabilityExpenseEvent]?
        @Named("RemovalShipmentEventList")
        public var removalShipmentEventList: [Amazon.SellingPartner.FinancesV0.RemovalShipmentEvent]?
        @Named("RemovalShipmentAdjustmentEventList")
        public var removalShipmentAdjustmentEventList: [Amazon.SellingPartner.FinancesV0.RemovalShipmentAdjustmentEvent]?
        @Named("TrialShipmentEventList")
        public var trialShipmentEventList: [Amazon.SellingPartner.FinancesV0.TrialShipmentEvent]?
        @Named("TDSReimbursementEventList")
        public var tdsReimbursementEventList: [Amazon.SellingPartner.FinancesV0.TDSReimbursementEvent]?
        @Named("AdhocDisbursementEventList")
        public var adhocDisbursementEventList: [Amazon.SellingPartner.FinancesV0.AdhocDisbursementEvent]?
        @Named("TaxWithholdingEventList")
        public var taxWithholdingEventList: [Amazon.SellingPartner.FinancesV0.TaxWithholdingEvent]?
        @Named("ChargeRefundEventList")
        public var chargeRefundEventList: [Amazon.SellingPartner.FinancesV0.ChargeRefundEvent]?
        @Named("FailedAdhocDisbursementEventList")
        public var failedAdhocDisbursementEventList: [Amazon.SellingPartner.FinancesV0.FailedAdhocDisbursementEvent]?
        @Named("ValueAddedServiceChargeEventList")
        public var valueAddedServiceChargeEventList: [Amazon.SellingPartner.FinancesV0.ValueAddedServiceChargeEvent]?
        @Named("CapacityReservationBillingEventList")
        public var capacityReservationBillingEventList: [Amazon.SellingPartner.FinancesV0.CapacityReservationBillingEvent]?

        public init(
            shipmentEventList: [Amazon.SellingPartner.FinancesV0.ShipmentEvent]? = nil,
            shipmentSettleEventList: [Amazon.SellingPartner.FinancesV0.ShipmentEvent]? = nil,
            refundEventList: [Amazon.SellingPartner.FinancesV0.ShipmentEvent]? = nil,
            guaranteeClaimEventList: [Amazon.SellingPartner.FinancesV0.ShipmentEvent]? = nil,
            ebtRefundReimbursementOnlyEventList: [Amazon.SellingPartner.FinancesV0.EBTRefundReimbursementOnlyEvent]? = nil,
            chargebackEventList: [Amazon.SellingPartner.FinancesV0.ShipmentEvent]? = nil,
            payWithAmazonEventList: [Amazon.SellingPartner.FinancesV0.PayWithAmazonEvent]? = nil,
            serviceProviderCreditEventList: [Amazon.SellingPartner.FinancesV0.SolutionProviderCreditEvent]? = nil,
            retrochargeEventList: [Amazon.SellingPartner.FinancesV0.RetrochargeEvent]? = nil,
            rentalTransactionEventList: [Amazon.SellingPartner.FinancesV0.RentalTransactionEvent]? = nil,
            productAdsPaymentEventList: [Amazon.SellingPartner.FinancesV0.ProductAdsPaymentEvent]? = nil,
            serviceFeeEventList: [Amazon.SellingPartner.FinancesV0.ServiceFeeEvent]? = nil,
            sellerDealPaymentEventList: [Amazon.SellingPartner.FinancesV0.SellerDealPaymentEvent]? = nil,
            debtRecoveryEventList: [Amazon.SellingPartner.FinancesV0.DebtRecoveryEvent]? = nil,
            loanServicingEventList: [Amazon.SellingPartner.FinancesV0.LoanServicingEvent]? = nil,
            adjustmentEventList: [Amazon.SellingPartner.FinancesV0.AdjustmentEvent]? = nil,
            safetReimbursementEventList: [Amazon.SellingPartner.FinancesV0.SAFETReimbursementEvent]? = nil,
            sellerReviewEnrollmentPaymentEventList: [Amazon.SellingPartner.FinancesV0.SellerReviewEnrollmentPaymentEvent]? = nil,
            fbaLiquidationEventList: [Amazon.SellingPartner.FinancesV0.FBALiquidationEvent]? = nil,
            couponPaymentEventList: [Amazon.SellingPartner.FinancesV0.CouponPaymentEvent]? = nil,
            imagingServicesFeeEventList: [Amazon.SellingPartner.FinancesV0.ImagingServicesFeeEvent]? = nil,
            networkComminglingTransactionEventList: [Amazon.SellingPartner.FinancesV0.NetworkComminglingTransactionEvent]? = nil,
            affordabilityExpenseEventList: [Amazon.SellingPartner.FinancesV0.AffordabilityExpenseEvent]? = nil,
            affordabilityExpenseReversalEventList: [Amazon.SellingPartner.FinancesV0.AffordabilityExpenseEvent]? = nil,
            removalShipmentEventList: [Amazon.SellingPartner.FinancesV0.RemovalShipmentEvent]? = nil,
            removalShipmentAdjustmentEventList: [Amazon.SellingPartner.FinancesV0.RemovalShipmentAdjustmentEvent]? = nil,
            trialShipmentEventList: [Amazon.SellingPartner.FinancesV0.TrialShipmentEvent]? = nil,
            tdsReimbursementEventList: [Amazon.SellingPartner.FinancesV0.TDSReimbursementEvent]? = nil,
            adhocDisbursementEventList: [Amazon.SellingPartner.FinancesV0.AdhocDisbursementEvent]? = nil,
            taxWithholdingEventList: [Amazon.SellingPartner.FinancesV0.TaxWithholdingEvent]? = nil,
            chargeRefundEventList: [Amazon.SellingPartner.FinancesV0.ChargeRefundEvent]? = nil,
            failedAdhocDisbursementEventList: [Amazon.SellingPartner.FinancesV0.FailedAdhocDisbursementEvent]? = nil,
            valueAddedServiceChargeEventList: [Amazon.SellingPartner.FinancesV0.ValueAddedServiceChargeEvent]? = nil,
            capacityReservationBillingEventList: [Amazon.SellingPartner.FinancesV0.CapacityReservationBillingEvent]? = nil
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
