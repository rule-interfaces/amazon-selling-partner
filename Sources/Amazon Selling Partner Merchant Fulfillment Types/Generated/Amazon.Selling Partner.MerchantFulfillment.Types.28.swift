import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Label: Hashable, Sendable, JSON.Coded {
        @Named("Dimensions")
        public var dimensions: Amazon.`Selling Partner`.MerchantFulfillment.LabelDimensions
        @Named("FileContents")
        public var fileContents: Amazon.`Selling Partner`.MerchantFulfillment.FileContents
        @Named("CustomTextForLabel")
        public var customTextForLabel: String?
        @Named("LabelFormat")
        public var labelFormat: Amazon.`Selling Partner`.MerchantFulfillment.Label.LabelFormat?
        @Named("StandardIdForLabel")
        public var standardIdForLabel: String?

        public init(
            dimensions: Amazon.`Selling Partner`.MerchantFulfillment.LabelDimensions,
            fileContents: Amazon.`Selling Partner`.MerchantFulfillment.FileContents,
            customTextForLabel: String? = nil,
            labelFormat: Amazon.`Selling Partner`.MerchantFulfillment.Label.LabelFormat? = nil,
            standardIdForLabel: String? = nil
        ) {
            self.dimensions = dimensions
            self.fileContents = fileContents
            self.customTextForLabel = customTextForLabel
            self.labelFormat = labelFormat
            self.standardIdForLabel = standardIdForLabel
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.Label.LabelFormat {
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

extension Amazon.`Selling Partner`.MerchantFulfillment.Label {
    public enum LabelFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pdf
        case png
        case zpl203
        case zpl300
        case shippingServiceDefault
        case other(String)
    }
}
