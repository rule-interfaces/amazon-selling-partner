import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingOfferingFilter: Hashable, Sendable, JSON.Coded {
        @Named("IncludePackingSlipWithLabel")
        public var includePackingSlipWithLabel: Bool?
        @Named("IncludeComplexShippingOptions")
        public var includeComplexShippingOptions: Bool?
        @Named("CarrierWillPickUp")
        public var carrierWillPickUp: Amazon.SellingPartner.MerchantFulfillment.ShippingOfferingFilter.CarrierWillPickUp?
        @Named("DeliveryExperience")
        public var deliveryExperience: Amazon.SellingPartner.MerchantFulfillment.ShippingOfferingFilter.DeliveryExperience?

        public init(
            includePackingSlipWithLabel: Bool? = nil,
            includeComplexShippingOptions: Bool? = nil,
            carrierWillPickUp: Amazon.SellingPartner.MerchantFulfillment.ShippingOfferingFilter.CarrierWillPickUp? = nil,
            deliveryExperience: Amazon.SellingPartner.MerchantFulfillment.ShippingOfferingFilter.DeliveryExperience? = nil
        ) {
            self.includePackingSlipWithLabel = includePackingSlipWithLabel
            self.includeComplexShippingOptions = includeComplexShippingOptions
            self.carrierWillPickUp = carrierWillPickUp
            self.deliveryExperience = deliveryExperience
        }
    }
}

extension Amazon.SellingPartner.MerchantFulfillment.ShippingOfferingFilter.CarrierWillPickUp {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CarrierWillPickUp": .carrierWillPickUp
            case "ShipperWillDropOff": .shipperWillDropOff
            case "NoPreference": .noPreference
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .carrierWillPickUp: "CarrierWillPickUp"
        case .shipperWillDropOff: "ShipperWillDropOff"
        case .noPreference: "NoPreference"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.MerchantFulfillment.ShippingOfferingFilter.DeliveryExperience {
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

extension Amazon.SellingPartner.MerchantFulfillment.ShippingOfferingFilter {
    public enum CarrierWillPickUp: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case carrierWillPickUp
        case shipperWillDropOff
        case noPreference
        case other(String)
    }
}

extension Amazon.SellingPartner.MerchantFulfillment.ShippingOfferingFilter {
    public enum DeliveryExperience: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
