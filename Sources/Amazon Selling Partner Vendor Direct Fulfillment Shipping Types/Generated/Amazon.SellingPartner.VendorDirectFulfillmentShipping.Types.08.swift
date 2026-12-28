import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentStatusUpdate: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("sellingParty")
        public var sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification
        @Named("statusUpdateDetails")
        public var statusUpdateDetails: Amazon.SellingPartner.VendorDirectFulfillmentShipping.StatusUpdateDetails

        @inline(never)
        public init(
            purchaseOrderNumber: String,
            sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification,
            shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification,
            statusUpdateDetails: Amazon.SellingPartner.VendorDirectFulfillmentShipping.StatusUpdateDetails
        ) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.sellingParty = sellingParty
            self.shipFromParty = shipFromParty
            self.statusUpdateDetails = statusUpdateDetails
        }
    }
}
