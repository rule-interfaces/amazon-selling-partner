import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingLabel: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("sellingParty")
        public var sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.PartyIdentification
        @Named("labelFormat")
        public var labelFormat: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShippingLabel.LabelFormat
        @Named("labelData")
        public var labelData: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.LabelData]

        public init(
            purchaseOrderNumber: String,
            sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.PartyIdentification,
            shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.PartyIdentification,
            labelFormat: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShippingLabel.LabelFormat,
            labelData: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.LabelData]
        ) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.sellingParty = sellingParty
            self.shipFromParty = shipFromParty
            self.labelFormat = labelFormat
            self.labelData = labelData
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShippingLabel.LabelFormat {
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

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShippingLabel {
    public enum LabelFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case zpl
        case other(String)
    }
}
