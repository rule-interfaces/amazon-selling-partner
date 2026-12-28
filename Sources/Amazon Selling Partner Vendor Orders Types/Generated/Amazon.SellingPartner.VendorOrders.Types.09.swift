import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartyIdentification: Hashable, Sendable, JSON.Coded {
        @Named("partyId")
        public var partyId: String
        public var address: Amazon.SellingPartner.VendorOrders.Address?
        @Named("taxInfo")
        public var taxInfo: Amazon.SellingPartner.VendorOrders.TaxRegistrationDetails?

        public init(partyId: String, address: Amazon.SellingPartner.VendorOrders.Address? = nil, taxInfo: Amazon.SellingPartner.VendorOrders.TaxRegistrationDetails? = nil) {
            self.partyId = partyId
            self.address = address
            self.taxInfo = taxInfo
        }
    }
}
