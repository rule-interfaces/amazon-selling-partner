import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableShippingServiceOptions: Hashable, Sendable, JSON.Coded {
        @Named("AvailableCarrierWillPickUpOptions")
        public var availableCarrierWillPickUpOptions: [Amazon.`Selling Partner`.MerchantFulfillment.AvailableCarrierWillPickUpOption]
        @Named("AvailableDeliveryExperienceOptions")
        public var availableDeliveryExperienceOptions: [Amazon.`Selling Partner`.MerchantFulfillment.AvailableDeliveryExperienceOption]

        public init(
            availableCarrierWillPickUpOptions: [Amazon.`Selling Partner`.MerchantFulfillment.AvailableCarrierWillPickUpOption],
            availableDeliveryExperienceOptions: [Amazon.`Selling Partner`.MerchantFulfillment.AvailableDeliveryExperienceOption]
        ) {
            self.availableCarrierWillPickUpOptions = availableCarrierWillPickUpOptions
            self.availableDeliveryExperienceOptions = availableDeliveryExperienceOptions
        }
    }
}
