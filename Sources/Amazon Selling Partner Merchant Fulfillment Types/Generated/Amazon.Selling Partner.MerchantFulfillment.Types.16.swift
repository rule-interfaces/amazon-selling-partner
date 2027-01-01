import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetEligibleShipmentServicesResult: Hashable, Sendable, JSON.Coded {
        @Named("ShippingServiceList")
        public var shippingServiceList: [Amazon.`Selling Partner`.MerchantFulfillment.ShippingService]
        @Named("RejectedShippingServiceList")
        public var rejectedShippingServiceList: [Amazon.`Selling Partner`.MerchantFulfillment.RejectedShippingService]?
        @Named("TemporarilyUnavailableCarrierList")
        public var temporarilyUnavailableCarrierList: [Amazon.`Selling Partner`.MerchantFulfillment.TemporarilyUnavailableCarrier]?
        @Named("TermsAndConditionsNotAcceptedCarrierList")
        public var termsAndConditionsNotAcceptedCarrierList: [Amazon.`Selling Partner`.MerchantFulfillment.TermsAndConditionsNotAcceptedCarrier]?

        public init(
            shippingServiceList: [Amazon.`Selling Partner`.MerchantFulfillment.ShippingService],
            rejectedShippingServiceList: [Amazon.`Selling Partner`.MerchantFulfillment.RejectedShippingService]? = nil,
            temporarilyUnavailableCarrierList: [Amazon.`Selling Partner`.MerchantFulfillment.TemporarilyUnavailableCarrier]? = nil,
            termsAndConditionsNotAcceptedCarrierList: [Amazon.`Selling Partner`.MerchantFulfillment.TermsAndConditionsNotAcceptedCarrier]? = nil
        ) {
            self.shippingServiceList = shippingServiceList
            self.rejectedShippingServiceList = rejectedShippingServiceList
            self.temporarilyUnavailableCarrierList = temporarilyUnavailableCarrierList
            self.termsAndConditionsNotAcceptedCarrierList = termsAndConditionsNotAcceptedCarrierList
        }
    }
}
