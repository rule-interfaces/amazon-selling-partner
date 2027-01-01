import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableCarrierWillPickUpOption: Hashable, Sendable, JSON.Coded {
        @Named("CarrierWillPickUpOption")
        public var carrierWillPickUpOption: Amazon.`Selling Partner`.MerchantFulfillment.AvailableCarrierWillPickUpOption.CarrierWillPickUpOption
        @Named("Charge")
        public var charge: Amazon.`Selling Partner`.MerchantFulfillment.CurrencyAmount

        public init(
            carrierWillPickUpOption: Amazon.`Selling Partner`.MerchantFulfillment.AvailableCarrierWillPickUpOption.CarrierWillPickUpOption,
            charge: Amazon.`Selling Partner`.MerchantFulfillment.CurrencyAmount
        ) {
            self.carrierWillPickUpOption = carrierWillPickUpOption
            self.charge = charge
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.AvailableCarrierWillPickUpOption.CarrierWillPickUpOption {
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

extension Amazon.`Selling Partner`.MerchantFulfillment.AvailableCarrierWillPickUpOption {
    public enum CarrierWillPickUpOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case carrierWillPickUp
        case shipperWillDropOff
        case noPreference
        case other(String)
    }
}
