import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableDeliveryExperienceOption: Hashable, Sendable, JSON.Coded {
        @Named("DeliveryExperienceOption")
        public var deliveryExperienceOption: Amazon.SellingPartner.MerchantFulfillment.AvailableDeliveryExperienceOption.DeliveryExperienceOption
        @Named("Charge")
        public var charge: Amazon.SellingPartner.MerchantFulfillment.CurrencyAmount

        public init(
            deliveryExperienceOption: Amazon.SellingPartner.MerchantFulfillment.AvailableDeliveryExperienceOption.DeliveryExperienceOption,
            charge: Amazon.SellingPartner.MerchantFulfillment.CurrencyAmount
        ) {
            self.deliveryExperienceOption = deliveryExperienceOption
            self.charge = charge
        }
    }
}

extension Amazon.SellingPartner.MerchantFulfillment.AvailableDeliveryExperienceOption.DeliveryExperienceOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DeliveryConfirmationWithAdultSignature": .deliveryConfirmationWithAdultSignature
            case "DeliveryConfirmationWithSignature": .deliveryConfirmationWithSignature
            case "DeliveryConfirmationWithoutSignature": .deliveryConfirmationWithoutSignature
            case "NoTracking": .noTracking
            case "NoPreference": .noPreference
            case "DeliveryConfirmationWithIdentityCheck": .deliveryConfirmationWithIdentityCheck
            case "DeliveryConfirmationWithNameVerification": .deliveryConfirmationWithNameVerification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deliveryConfirmationWithAdultSignature: "DeliveryConfirmationWithAdultSignature"
        case .deliveryConfirmationWithSignature: "DeliveryConfirmationWithSignature"
        case .deliveryConfirmationWithoutSignature: "DeliveryConfirmationWithoutSignature"
        case .noTracking: "NoTracking"
        case .noPreference: "NoPreference"
        case .deliveryConfirmationWithIdentityCheck: "DeliveryConfirmationWithIdentityCheck"
        case .deliveryConfirmationWithNameVerification: "DeliveryConfirmationWithNameVerification"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.MerchantFulfillment.AvailableDeliveryExperienceOption {
    public enum DeliveryExperienceOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deliveryConfirmationWithAdultSignature
        case deliveryConfirmationWithSignature
        case deliveryConfirmationWithoutSignature
        case noTracking
        case noPreference
        case deliveryConfirmationWithIdentityCheck
        case deliveryConfirmationWithNameVerification
        case other(String)
    }
}
