import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartyIdentification: Hashable, Sendable, JSON.Coded {
        @Named("partyId")
        public var partyId: String
        public var address: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Address?
        @Named("taxRegistrationDetails")
        public var taxRegistrationDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TaxRegistrationDetail]?
        @Named("additionalPartyIdentifications")
        public var additionalPartyIdentifications: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.AdditionalPartyIdentification]?

        public init(
            partyId: String,
            address: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Address? = nil,
            taxRegistrationDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TaxRegistrationDetail]? = nil,
            additionalPartyIdentifications: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.AdditionalPartyIdentification]? = nil
        ) {
            self.partyId = partyId
            self.address = address
            self.taxRegistrationDetails = taxRegistrationDetails
            self.additionalPartyIdentifications = additionalPartyIdentifications
        }
    }
}
