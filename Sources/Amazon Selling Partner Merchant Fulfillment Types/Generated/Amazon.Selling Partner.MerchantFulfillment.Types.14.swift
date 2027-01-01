import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingServiceOptions: Hashable, Sendable, JSON.Coded {
        @Named("DeliveryExperience")
        public var deliveryExperience: Amazon.`Selling Partner`.MerchantFulfillment.ShippingServiceOptions.DeliveryExperience
        @Named("CarrierWillPickUp")
        public var carrierWillPickUp: Bool
        @Named("DeclaredValue")
        public var declaredValue: Amazon.`Selling Partner`.MerchantFulfillment.CurrencyAmount?
        @Named("CarrierWillPickUpOption")
        public var carrierWillPickUpOption: Amazon.`Selling Partner`.MerchantFulfillment.ShippingServiceOptions.CarrierWillPickUpOption?
        @Named("LabelFormat")
        public var labelFormat: Amazon.`Selling Partner`.MerchantFulfillment.ShippingServiceOptions.LabelFormat?

        public init(
            deliveryExperience: Amazon.`Selling Partner`.MerchantFulfillment.ShippingServiceOptions.DeliveryExperience,
            carrierWillPickUp: Bool,
            declaredValue: Amazon.`Selling Partner`.MerchantFulfillment.CurrencyAmount? = nil,
            carrierWillPickUpOption: Amazon.`Selling Partner`.MerchantFulfillment.ShippingServiceOptions.CarrierWillPickUpOption? = nil,
            labelFormat: Amazon.`Selling Partner`.MerchantFulfillment.ShippingServiceOptions.LabelFormat? = nil
        ) {
            self.deliveryExperience = deliveryExperience
            self.carrierWillPickUp = carrierWillPickUp
            self.declaredValue = declaredValue
            self.carrierWillPickUpOption = carrierWillPickUpOption
            self.labelFormat = labelFormat
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.ShippingServiceOptions.DeliveryExperience {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DeliveryConfirmationWithAdultSignature": .deliveryConfirmationWithAdultSignature
            case "DeliveryConfirmationWithSignature": .deliveryConfirmationWithSignature
            case "DeliveryConfirmationWithoutSignature": .deliveryConfirmationWithoutSignature
            case "NoTracking": .noTracking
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
        case .deliveryConfirmationWithIdentityCheck: "DeliveryConfirmationWithIdentityCheck"
        case .deliveryConfirmationWithNameVerification: "DeliveryConfirmationWithNameVerification"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.ShippingServiceOptions.CarrierWillPickUpOption {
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

extension Amazon.`Selling Partner`.MerchantFulfillment.ShippingServiceOptions.LabelFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PDF": .pdf
            case "PNG": .png
            case "ZPL203": .zpl203
            case "ZPL300": .zpl300
            case "ShippingServiceDefault": .shippingServiceDefault
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pdf: "PDF"
        case .png: "PNG"
        case .zpl203: "ZPL203"
        case .zpl300: "ZPL300"
        case .shippingServiceDefault: "ShippingServiceDefault"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.ShippingServiceOptions {
    public enum DeliveryExperience: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deliveryConfirmationWithAdultSignature
        case deliveryConfirmationWithSignature
        case deliveryConfirmationWithoutSignature
        case noTracking
        case deliveryConfirmationWithIdentityCheck
        case deliveryConfirmationWithNameVerification
        case other(String)
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.ShippingServiceOptions {
    public enum CarrierWillPickUpOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case carrierWillPickUp
        case shipperWillDropOff
        case noPreference
        case other(String)
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.ShippingServiceOptions {
    public enum LabelFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pdf
        case png
        case zpl203
        case zpl300
        case shippingServiceDefault
        case other(String)
    }
}
