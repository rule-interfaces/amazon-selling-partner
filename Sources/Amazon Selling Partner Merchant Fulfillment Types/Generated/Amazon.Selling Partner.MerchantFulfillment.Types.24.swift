public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingService: Hashable, Sendable, JSON.Coded {
        @Named("ShippingServiceName")
        public var shippingServiceName: String
        @Named("CarrierName")
        public var carrierName: String
        @Named("ShippingServiceId")
        public var shippingServiceId: String
        @Named("ShippingServiceOfferId")
        public var shippingServiceOfferId: String
        @Named("ShipDate")
        public var shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("Rate")
        public var rate: Amazon.`Selling Partner`.MerchantFulfillment.CurrencyAmount
        @Named("RateWithAdjustments")
        public var rateWithAdjustments: Amazon.`Selling Partner`.MerchantFulfillment.CurrencyAmount
        @Named("ShippingServiceOptions")
        public var shippingServiceOptions: Amazon.`Selling Partner`.MerchantFulfillment.ShippingServiceOptions
        @Named("RequiresAdditionalSellerInputs")
        public var requiresAdditionalSellerInputs: Bool
        @Named("EarliestEstimatedDeliveryDate")
        public var earliestEstimatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("LatestEstimatedDeliveryDate")
        public var latestEstimatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("AdjustmentItemList")
        public var adjustmentItemList: [Amazon.`Selling Partner`.MerchantFulfillment.RateItem]?
        @Named("AvailableShippingServiceOptions")
        public var availableShippingServiceOptions: Amazon.`Selling Partner`.MerchantFulfillment.AvailableShippingServiceOptions?
        @Named("AvailableLabelFormats")
        public var availableLabelFormats: [Amazon.`Selling Partner`.MerchantFulfillment.ShippingService.AvailableLabelFormats]?
        @Named("AvailableFormatOptionsForLabel")
        public var availableFormatOptionsForLabel: [Amazon.`Selling Partner`.MerchantFulfillment.LabelFormatOption]?
        @Named("Benefits")
        public var benefits: Amazon.`Selling Partner`.MerchantFulfillment.Benefits?

        public init(
            shippingServiceName: String,
            carrierName: String,
            shippingServiceId: String,
            shippingServiceOfferId: String,
            shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            rate: Amazon.`Selling Partner`.MerchantFulfillment.CurrencyAmount,
            rateWithAdjustments: Amazon.`Selling Partner`.MerchantFulfillment.CurrencyAmount,
            shippingServiceOptions: Amazon.`Selling Partner`.MerchantFulfillment.ShippingServiceOptions,
            requiresAdditionalSellerInputs: Bool,
            earliestEstimatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            latestEstimatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            adjustmentItemList: [Amazon.`Selling Partner`.MerchantFulfillment.RateItem]? = nil,
            availableShippingServiceOptions: Amazon.`Selling Partner`.MerchantFulfillment.AvailableShippingServiceOptions? = nil,
            availableLabelFormats: [Amazon.`Selling Partner`.MerchantFulfillment.ShippingService.AvailableLabelFormats]? = nil,
            availableFormatOptionsForLabel: [Amazon.`Selling Partner`.MerchantFulfillment.LabelFormatOption]? = nil,
            benefits: Amazon.`Selling Partner`.MerchantFulfillment.Benefits? = nil
        ) {
            self.shippingServiceName = shippingServiceName
            self.carrierName = carrierName
            self.shippingServiceId = shippingServiceId
            self.shippingServiceOfferId = shippingServiceOfferId
            self.shipDate = shipDate
            self.rate = rate
            self.rateWithAdjustments = rateWithAdjustments
            self.shippingServiceOptions = shippingServiceOptions
            self.requiresAdditionalSellerInputs = requiresAdditionalSellerInputs
            self.earliestEstimatedDeliveryDate = earliestEstimatedDeliveryDate
            self.latestEstimatedDeliveryDate = latestEstimatedDeliveryDate
            self.adjustmentItemList = adjustmentItemList
            self.availableShippingServiceOptions = availableShippingServiceOptions
            self.availableLabelFormats = availableLabelFormats
            self.availableFormatOptionsForLabel = availableFormatOptionsForLabel
            self.benefits = benefits
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.ShippingService.AvailableLabelFormats {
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

extension Amazon.`Selling Partner`.MerchantFulfillment.ShippingService {
    public enum AvailableLabelFormats: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pdf
        case png
        case zpl203
        case zpl300
        case shippingServiceDefault
        case other(String)
    }
}
