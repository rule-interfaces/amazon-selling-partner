import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartyIdentification: Hashable, Sendable, JSON.Coded {
        @Named("partyId")
        public var partyId: String
        public var address: Amazon.SellingPartner.VendorShipments.Address?
        @Named("taxRegistrationDetails")
        public var taxRegistrationDetails: [Amazon.SellingPartner.VendorShipments.TaxRegistrationDetails]?

        public init(partyId: String, address: Amazon.SellingPartner.VendorShipments.Address? = nil, taxRegistrationDetails: [Amazon.SellingPartner.VendorShipments.TaxRegistrationDetails]? = nil) {
            self.partyId = partyId
            self.address = address
            self.taxRegistrationDetails = taxRegistrationDetails
        }
    }
}
