import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartyIdentification: Hashable, Sendable, JSON.Coded {
        @Named("partyId")
        public var partyId: String
        public var address: Amazon.SellingPartner.VendorDirectFulfillmentShipping.Address?
        @Named("taxRegistrationDetails")
        public var taxRegistrationDetails: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.TaxRegistrationDetails]?

        public init(
            partyId: String,
            address: Amazon.SellingPartner.VendorDirectFulfillmentShipping.Address? = nil,
            taxRegistrationDetails: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.TaxRegistrationDetails]? = nil
        ) {
            self.partyId = partyId
            self.address = address
            self.taxRegistrationDetails = taxRegistrationDetails
        }
    }
}
