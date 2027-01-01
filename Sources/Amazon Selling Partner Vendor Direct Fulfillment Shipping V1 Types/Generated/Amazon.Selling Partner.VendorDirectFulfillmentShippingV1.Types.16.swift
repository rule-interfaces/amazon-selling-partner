import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Container: Hashable, Sendable, JSON.Coded {
        @Named("containerType")
        public var containerType: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Container.ContainerType
        @Named("containerIdentifier")
        public var containerIdentifier: String
        public var weight: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Weight
        @Named("packedItems")
        public var packedItems: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.PackedItem]
        @Named("trackingNumber")
        public var trackingNumber: String?
        @Named("manifestId")
        public var manifestId: String?
        @Named("manifestDate")
        public var manifestDate: String?
        @Named("shipMethod")
        public var shipMethod: String?
        @Named("scacCode")
        public var scacCode: String?
        public var carrier: String?
        @Named("containerSequenceNumber")
        public var containerSequenceNumber: Int64?
        public var dimensions: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Dimensions?

        public init(
            containerType: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Container.ContainerType,
            containerIdentifier: String,
            weight: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Weight,
            packedItems: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.PackedItem],
            trackingNumber: String? = nil,
            manifestId: String? = nil,
            manifestDate: String? = nil,
            shipMethod: String? = nil,
            scacCode: String? = nil,
            carrier: String? = nil,
            containerSequenceNumber: Int64? = nil,
            dimensions: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Dimensions? = nil
        ) {
            self.containerType = containerType
            self.containerIdentifier = containerIdentifier
            self.weight = weight
            self.packedItems = packedItems
            self.trackingNumber = trackingNumber
            self.manifestId = manifestId
            self.manifestDate = manifestDate
            self.shipMethod = shipMethod
            self.scacCode = scacCode
            self.carrier = carrier
            self.containerSequenceNumber = containerSequenceNumber
            self.dimensions = dimensions
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Container.ContainerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "carton": .carton
            case "pallet": .pallet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .carton: "carton"
        case .pallet: "pallet"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Container {
    public enum ContainerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case carton
        case pallet
        case other(String)
    }
}
