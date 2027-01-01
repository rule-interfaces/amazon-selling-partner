import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuyerTaxInformation: Hashable, Sendable, JSON.Coded {
        @Named("BuyerLegalCompanyName")
        public var buyerLegalCompanyName: String?
        @Named("BuyerBusinessAddress")
        public var buyerBusinessAddress: String?
        @Named("BuyerTaxRegistrationId")
        public var buyerTaxRegistrationId: String?
        @Named("BuyerTaxOffice")
        public var buyerTaxOffice: String?

        public init(buyerLegalCompanyName: String? = nil, buyerBusinessAddress: String? = nil, buyerTaxRegistrationId: String? = nil, buyerTaxOffice: String? = nil) {
            self.buyerLegalCompanyName = buyerLegalCompanyName
            self.buyerBusinessAddress = buyerBusinessAddress
            self.buyerTaxRegistrationId = buyerTaxRegistrationId
            self.buyerTaxOffice = buyerTaxOffice
        }
    }
}
