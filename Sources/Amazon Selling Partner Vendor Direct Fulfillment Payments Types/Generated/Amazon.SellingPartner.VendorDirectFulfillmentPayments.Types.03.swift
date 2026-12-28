import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartyIdentification: Hashable, Sendable, JSON.Coded {
        @Named("partyId")
        public var partyId: String
        public var address: Amazon.SellingPartner.VendorDirectFulfillmentPayments.Address?
        @Named("taxRegistrationDetails")
        public var taxRegistrationDetails: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.TaxRegistrationDetail]?
        @Named("additionalPartyIdentifications")
        public var additionalPartyIdentifications: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.AdditionalPartyIdentification]?

        public init(
            partyId: String,
            address: Amazon.SellingPartner.VendorDirectFulfillmentPayments.Address? = nil,
            taxRegistrationDetails: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.TaxRegistrationDetail]? = nil,
            additionalPartyIdentifications: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.AdditionalPartyIdentification]? = nil
        ) {
            self.partyId = partyId
            self.address = address
            self.taxRegistrationDetails = taxRegistrationDetails
            self.additionalPartyIdentifications = additionalPartyIdentifications
        }
    }
}
