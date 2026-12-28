import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentSandboxData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartyIdentification: Hashable, Sendable, JSON.Coded {
        @Named("partyId")
        public var partyId: String

        public init(partyId: String) {
            self.partyId = partyId
        }
    }
}
