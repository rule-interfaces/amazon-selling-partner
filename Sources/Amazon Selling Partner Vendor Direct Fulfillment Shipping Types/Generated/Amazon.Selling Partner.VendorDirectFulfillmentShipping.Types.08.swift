import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentStatusUpdate: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("sellingParty")
        public var sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification
        @Named("statusUpdateDetails")
        public var statusUpdateDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.StatusUpdateDetails

        @inline(never)
        public init(
            purchaseOrderNumber: String,
            sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
            shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
            statusUpdateDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.StatusUpdateDetails
        ) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.sellingParty = sellingParty
            self.shipFromParty = shipFromParty
            self.statusUpdateDetails = statusUpdateDetails
        }
    }
}
