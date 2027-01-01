import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingLabel: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("sellingParty")
        public var sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification
        @Named("labelFormat")
        public var labelFormat: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShippingLabel.LabelFormat
        @Named("labelData")
        public var labelData: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.LabelData]

        public init(
            purchaseOrderNumber: String,
            sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
            shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
            labelFormat: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShippingLabel.LabelFormat,
            labelData: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.LabelData]
        ) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.sellingParty = sellingParty
            self.shipFromParty = shipFromParty
            self.labelFormat = labelFormat
            self.labelData = labelData
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShippingLabel.LabelFormat {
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

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShippingLabel {
    public enum LabelFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case zpl
        case other(String)
    }
}
