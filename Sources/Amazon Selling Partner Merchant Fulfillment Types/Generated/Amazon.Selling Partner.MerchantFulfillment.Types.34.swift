import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelFormatOption: Hashable, Sendable, JSON.Coded {
        @Named("IncludePackingSlipWithLabel")
        public var includePackingSlipWithLabel: Bool?
        @Named("LabelFormat")
        public var labelFormat: Amazon.`Selling Partner`.MerchantFulfillment.LabelFormatOption.LabelFormat?

        public init(includePackingSlipWithLabel: Bool? = nil, labelFormat: Amazon.`Selling Partner`.MerchantFulfillment.LabelFormatOption.LabelFormat? = nil) {
            self.includePackingSlipWithLabel = includePackingSlipWithLabel
            self.labelFormat = labelFormat
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.LabelFormatOption.LabelFormat {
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

extension Amazon.`Selling Partner`.MerchantFulfillment.LabelFormatOption {
    public enum LabelFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pdf
        case png
        case zpl203
        case zpl300
        case shippingServiceDefault
        case other(String)
    }
}
