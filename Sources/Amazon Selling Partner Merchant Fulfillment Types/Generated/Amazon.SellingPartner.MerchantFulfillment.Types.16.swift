import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetEligibleShipmentServicesResult: Hashable, Sendable, JSON.Coded {
        @Named("ShippingServiceList")
        public var shippingServiceList: [Amazon.SellingPartner.MerchantFulfillment.ShippingService]
        @Named("RejectedShippingServiceList")
        public var rejectedShippingServiceList: [Amazon.SellingPartner.MerchantFulfillment.RejectedShippingService]?
        @Named("TemporarilyUnavailableCarrierList")
        public var temporarilyUnavailableCarrierList: [Amazon.SellingPartner.MerchantFulfillment.TemporarilyUnavailableCarrier]?
        @Named("TermsAndConditionsNotAcceptedCarrierList")
        public var termsAndConditionsNotAcceptedCarrierList: [Amazon.SellingPartner.MerchantFulfillment.TermsAndConditionsNotAcceptedCarrier]?

        public init(
            shippingServiceList: [Amazon.SellingPartner.MerchantFulfillment.ShippingService],
            rejectedShippingServiceList: [Amazon.SellingPartner.MerchantFulfillment.RejectedShippingService]? = nil,
            temporarilyUnavailableCarrierList: [Amazon.SellingPartner.MerchantFulfillment.TemporarilyUnavailableCarrier]? = nil,
            termsAndConditionsNotAcceptedCarrierList: [Amazon.SellingPartner.MerchantFulfillment.TermsAndConditionsNotAcceptedCarrier]? = nil
        ) {
            self.shippingServiceList = shippingServiceList
            self.rejectedShippingServiceList = rejectedShippingServiceList
            self.temporarilyUnavailableCarrierList = temporarilyUnavailableCarrierList
            self.termsAndConditionsNotAcceptedCarrierList = termsAndConditionsNotAcceptedCarrierList
        }
    }
}
