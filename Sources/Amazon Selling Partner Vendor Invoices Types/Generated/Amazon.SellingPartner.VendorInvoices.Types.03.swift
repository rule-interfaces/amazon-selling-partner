import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartyIdentification: Hashable, Sendable, JSON.Coded {
        @Named("partyId")
        public var partyId: String
        public var address: Amazon.SellingPartner.VendorInvoices.Address?
        @Named("taxRegistrationDetails")
        public var taxRegistrationDetails: [Amazon.SellingPartner.VendorInvoices.TaxRegistrationDetails]?
        @Named("additionalPartyIdentifications")
        public var additionalPartyIdentifications: [Amazon.SellingPartner.VendorInvoices.AdditionalPartyIdentification]?

        public init(
            partyId: String,
            address: Amazon.SellingPartner.VendorInvoices.Address? = nil,
            taxRegistrationDetails: [Amazon.SellingPartner.VendorInvoices.TaxRegistrationDetails]? = nil,
            additionalPartyIdentifications: [Amazon.SellingPartner.VendorInvoices.AdditionalPartyIdentification]? = nil
        ) {
            self.partyId = partyId
            self.address = address
            self.taxRegistrationDetails = taxRegistrationDetails
            self.additionalPartyIdentifications = additionalPartyIdentifications
        }
    }
}
