import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoxUpdateInput: Hashable, Sendable, JSON.Coded {
        @Named("contentInformationSource")
        public var contentInformationSource: Amazon.`Selling Partner`.FulfillmentInbound.BoxUpdateInput.ContentInformationSource
        public var dimensions: Amazon.`Selling Partner`.FulfillmentInbound.Dimensions
        public var quantity: Int64
        public var weight: Amazon.`Selling Partner`.FulfillmentInbound.Weight
        public var items: [Amazon.`Selling Partner`.FulfillmentInbound.ItemInput]?
        @Named("packageId")
        public var packageId: String?

        public init(
            contentInformationSource: Amazon.`Selling Partner`.FulfillmentInbound.BoxUpdateInput.ContentInformationSource,
            dimensions: Amazon.`Selling Partner`.FulfillmentInbound.Dimensions,
            quantity: Int64,
            weight: Amazon.`Selling Partner`.FulfillmentInbound.Weight,
            items: [Amazon.`Selling Partner`.FulfillmentInbound.ItemInput]? = nil,
            packageId: String? = nil
        ) {
            self.contentInformationSource = contentInformationSource
            self.dimensions = dimensions
            self.quantity = quantity
            self.weight = weight
            self.items = items
            self.packageId = packageId
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.BoxUpdateInput.ContentInformationSource {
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

extension Amazon.`Selling Partner`.FulfillmentInbound.BoxUpdateInput {
    public enum ContentInformationSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boxContentProvided
        case manualProcess
        case barcode2D
        case other(String)
    }
}
