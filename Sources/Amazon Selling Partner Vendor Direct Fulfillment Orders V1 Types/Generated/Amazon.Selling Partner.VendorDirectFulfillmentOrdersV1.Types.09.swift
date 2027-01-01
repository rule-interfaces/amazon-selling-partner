import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartyIdentification: Hashable, Sendable, JSON.Coded {
        @Named("partyId")
        public var partyId: String
        public var address: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Address?
        @Named("taxInfo")
        public var taxInfo: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.TaxRegistrationDetails?

        public init(
            partyId: String,
            address: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Address? = nil,
            taxInfo: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.TaxRegistrationDetails? = nil
        ) {
            self.partyId = partyId
            self.address = address
            self.taxInfo = taxInfo
        }
    }
}
