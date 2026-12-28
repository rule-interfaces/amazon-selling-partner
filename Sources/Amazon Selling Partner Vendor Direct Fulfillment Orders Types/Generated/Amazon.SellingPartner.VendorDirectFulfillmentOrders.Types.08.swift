import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartyIdentification: Hashable, Sendable, JSON.Coded {
        @Named("partyId")
        public var partyId: String
        public var address: Amazon.SellingPartner.VendorDirectFulfillmentOrders.Address?
        @Named("taxInfo")
        public var taxInfo: Amazon.SellingPartner.VendorDirectFulfillmentOrders.TaxRegistrationDetails?

        public init(
            partyId: String,
            address: Amazon.SellingPartner.VendorDirectFulfillmentOrders.Address? = nil,
            taxInfo: Amazon.SellingPartner.VendorDirectFulfillmentOrders.TaxRegistrationDetails? = nil
        ) {
            self.partyId = partyId
            self.address = address
            self.taxInfo = taxInfo
        }
    }
}
