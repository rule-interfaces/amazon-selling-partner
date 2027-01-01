import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Box: Hashable, Sendable, JSON.Coded {
        @Named("packageId")
        public var packageId: String
        @Named("boxId")
        public var boxId: String?
        @Named("contentInformationSource")
        public var contentInformationSource: Amazon.`Selling Partner`.FulfillmentInbound.Box.ContentInformationSource?
        @Named("destinationRegion")
        public var destinationRegion: Amazon.`Selling Partner`.FulfillmentInbound.Region?
        public var dimensions: Amazon.`Selling Partner`.FulfillmentInbound.Dimensions?
        @Named("externalContainerIdentifier")
        public var externalContainerIdentifier: String?
        @Named("externalContainerIdentifierType")
        public var externalContainerIdentifierType: String?
        public var items: [Amazon.`Selling Partner`.FulfillmentInbound.Item]?
        public var quantity: Int64?
        @Named("templateName")
        public var templateName: String?
        public var weight: Amazon.`Selling Partner`.FulfillmentInbound.Weight?

        public init(
            packageId: String,
            boxId: String? = nil,
            contentInformationSource: Amazon.`Selling Partner`.FulfillmentInbound.Box.ContentInformationSource? = nil,
            destinationRegion: Amazon.`Selling Partner`.FulfillmentInbound.Region? = nil,
            dimensions: Amazon.`Selling Partner`.FulfillmentInbound.Dimensions? = nil,
            externalContainerIdentifier: String? = nil,
            externalContainerIdentifierType: String? = nil,
            items: [Amazon.`Selling Partner`.FulfillmentInbound.Item]? = nil,
            quantity: Int64? = nil,
            templateName: String? = nil,
            weight: Amazon.`Selling Partner`.FulfillmentInbound.Weight? = nil
        ) {
            self.packageId = packageId
            self.boxId = boxId
            self.contentInformationSource = contentInformationSource
            self.destinationRegion = destinationRegion
            self.dimensions = dimensions
            self.externalContainerIdentifier = externalContainerIdentifier
            self.externalContainerIdentifierType = externalContainerIdentifierType
            self.items = items
            self.quantity = quantity
            self.templateName = templateName
            self.weight = weight
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Box.ContentInformationSource {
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

extension Amazon.`Selling Partner`.FulfillmentInbound.Box {
    public enum ContentInformationSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boxContentProvided
        case manualProcess
        case barcode2D
        case other(String)
    }
}
