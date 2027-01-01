import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartyIdentification: Hashable, Sendable, JSON.Coded {
        @Named("partyId")
        public var partyId: String
        public var address: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Address?
        @Named("taxRegistrationDetails")
        public var taxRegistrationDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.TaxRegistrationDetails]?

        public init(
            partyId: String,
            address: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Address? = nil,
            taxRegistrationDetails: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.TaxRegistrationDetails]? = nil
        ) {
            self.partyId = partyId
            self.address = address
            self.taxRegistrationDetails = taxRegistrationDetails
        }
    }
}
