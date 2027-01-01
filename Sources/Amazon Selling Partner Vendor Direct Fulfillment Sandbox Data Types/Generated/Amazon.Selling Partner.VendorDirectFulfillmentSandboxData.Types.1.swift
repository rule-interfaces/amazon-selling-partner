import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderScenarioRequest: Hashable, Sendable, JSON.Coded {
        @Named("sellingParty")
        public var sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.PartyIdentification

        public init(
            sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.PartyIdentification,
            shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.PartyIdentification
        ) {
            self.sellingParty = sellingParty
            self.shipFromParty = shipFromParty
        }
    }
}
