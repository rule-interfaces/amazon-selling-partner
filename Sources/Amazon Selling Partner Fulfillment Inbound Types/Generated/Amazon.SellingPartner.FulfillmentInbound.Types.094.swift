import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackingConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("boxPackingMethods")
        public var boxPackingMethods: [Amazon.SellingPartner.FulfillmentInbound.PackingConfiguration.BoxPackingMethods]?
        @Named("boxRequirements")
        public var boxRequirements: Amazon.SellingPartner.FulfillmentInbound.BoxRequirements?
        @Named("shippingRequirements")
        public var shippingRequirements: [Amazon.SellingPartner.FulfillmentInbound.ShippingRequirements]?

        public init(
            boxPackingMethods: [Amazon.SellingPartner.FulfillmentInbound.PackingConfiguration.BoxPackingMethods]? = nil,
            boxRequirements: Amazon.SellingPartner.FulfillmentInbound.BoxRequirements? = nil,
            shippingRequirements: [Amazon.SellingPartner.FulfillmentInbound.ShippingRequirements]? = nil
        ) {
            self.boxPackingMethods = boxPackingMethods
            self.boxRequirements = boxRequirements
            self.shippingRequirements = shippingRequirements
        }
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.PackingConfiguration.BoxPackingMethods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOX_CONTENT_PROVIDED": .boxContentProvided
            case "MANUAL_PROCESS": .manualProcess
            case "BARCODE_2D": .barcode2D
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boxContentProvided: "BOX_CONTENT_PROVIDED"
        case .manualProcess: "MANUAL_PROCESS"
        case .barcode2D: "BARCODE_2D"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.PackingConfiguration {
    public enum BoxPackingMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boxContentProvided
        case manualProcess
        case barcode2D
        case other(String)
    }
}
