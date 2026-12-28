import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableShippingServiceOptions: Hashable, Sendable, JSON.Coded {
        @Named("AvailableCarrierWillPickUpOptions")
        public var availableCarrierWillPickUpOptions: [Amazon.SellingPartner.MerchantFulfillment.AvailableCarrierWillPickUpOption]
        @Named("AvailableDeliveryExperienceOptions")
        public var availableDeliveryExperienceOptions: [Amazon.SellingPartner.MerchantFulfillment.AvailableDeliveryExperienceOption]

        public init(
            availableCarrierWillPickUpOptions: [Amazon.SellingPartner.MerchantFulfillment.AvailableCarrierWillPickUpOption],
            availableDeliveryExperienceOptions: [Amazon.SellingPartner.MerchantFulfillment.AvailableDeliveryExperienceOption]
        ) {
            self.availableCarrierWillPickUpOptions = availableCarrierWillPickUpOptions
            self.availableDeliveryExperienceOptions = availableDeliveryExperienceOptions
        }
    }
}
