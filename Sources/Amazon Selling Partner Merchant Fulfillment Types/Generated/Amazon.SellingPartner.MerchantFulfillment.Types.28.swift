import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Label: Hashable, Sendable, JSON.Coded {
        @Named("Dimensions")
        public var dimensions: Amazon.SellingPartner.MerchantFulfillment.LabelDimensions
        @Named("FileContents")
        public var fileContents: Amazon.SellingPartner.MerchantFulfillment.FileContents
        @Named("CustomTextForLabel")
        public var customTextForLabel: String?
        @Named("LabelFormat")
        public var labelFormat: Amazon.SellingPartner.MerchantFulfillment.Label.LabelFormat?
        @Named("StandardIdForLabel")
        public var standardIdForLabel: String?

        public init(
            dimensions: Amazon.SellingPartner.MerchantFulfillment.LabelDimensions,
            fileContents: Amazon.SellingPartner.MerchantFulfillment.FileContents,
            customTextForLabel: String? = nil,
            labelFormat: Amazon.SellingPartner.MerchantFulfillment.Label.LabelFormat? = nil,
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

extension Amazon.SellingPartner.MerchantFulfillment.Label.LabelFormat {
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

extension Amazon.SellingPartner.MerchantFulfillment.Label {
    public enum LabelFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pdf
        case png
        case zpl203
        case zpl300
        case shippingServiceDefault
        case other(String)
    }
}
