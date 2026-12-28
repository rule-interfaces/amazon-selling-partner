import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingLabel: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("sellingParty")
        public var sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification
        @Named("labelFormat")
        public var labelFormat: Amazon.SellingPartner.VendorDirectFulfillmentShipping.ShippingLabel.LabelFormat
        @Named("labelData")
        public var labelData: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.LabelData]

        public init(
            purchaseOrderNumber: String,
            sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification,
            shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification,
            labelFormat: Amazon.SellingPartner.VendorDirectFulfillmentShipping.ShippingLabel.LabelFormat,
            labelData: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.LabelData]
        ) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.sellingParty = sellingParty
            self.shipFromParty = shipFromParty
            self.labelFormat = labelFormat
            self.labelData = labelData
        }
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.ShippingLabel.LabelFormat {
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

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.ShippingLabel {
    public enum LabelFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case zpl
        case other(String)
    }
}
