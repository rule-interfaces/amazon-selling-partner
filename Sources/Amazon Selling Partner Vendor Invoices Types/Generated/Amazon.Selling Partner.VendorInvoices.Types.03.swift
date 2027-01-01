import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartyIdentification: Hashable, Sendable, JSON.Coded {
        @Named("partyId")
        public var partyId: String
        public var address: Amazon.`Selling Partner`.VendorInvoices.Address?
        @Named("taxRegistrationDetails")
        public var taxRegistrationDetails: [Amazon.`Selling Partner`.VendorInvoices.TaxRegistrationDetails]?
        @Named("additionalPartyIdentifications")
        public var additionalPartyIdentifications: [Amazon.`Selling Partner`.VendorInvoices.AdditionalPartyIdentification]?

        public init(
            partyId: String,
            address: Amazon.`Selling Partner`.VendorInvoices.Address? = nil,
            taxRegistrationDetails: [Amazon.`Selling Partner`.VendorInvoices.TaxRegistrationDetails]? = nil,
            additionalPartyIdentifications: [Amazon.`Selling Partner`.VendorInvoices.AdditionalPartyIdentification]? = nil
        ) {
            self.partyId = partyId
            self.address = address
            self.taxRegistrationDetails = taxRegistrationDetails
            self.additionalPartyIdentifications = additionalPartyIdentifications
        }
    }
}
