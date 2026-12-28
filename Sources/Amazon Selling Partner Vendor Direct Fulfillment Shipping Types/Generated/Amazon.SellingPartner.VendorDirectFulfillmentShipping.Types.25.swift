import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerLabel: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var format: Amazon.SellingPartner.VendorDirectFulfillmentShipping.ContainerLabel.Format
        @Named("containerTrackingNumber")
        public var containerTrackingNumber: String?

        public init(content: String, format: Amazon.SellingPartner.VendorDirectFulfillmentShipping.ContainerLabel.Format, containerTrackingNumber: String? = nil) {
            self.content = content
            self.format = format
            self.containerTrackingNumber = containerTrackingNumber
        }
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.ContainerLabel.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PNG": .png
            case "ZPL": .zpl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .png: "PNG"
        case .zpl: "ZPL"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.ContainerLabel {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case zpl
        case other(String)
    }
}
