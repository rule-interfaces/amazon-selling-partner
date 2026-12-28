import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentSandboxData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderScenarioRequest: Hashable, Sendable, JSON.Coded {
        @Named("sellingParty")
        public var sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.PartyIdentification

        public init(
            sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.PartyIdentification,
            shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.PartyIdentification
        ) {
            self.sellingParty = sellingParty
            self.shipFromParty = shipFromParty
        }
    }
}
