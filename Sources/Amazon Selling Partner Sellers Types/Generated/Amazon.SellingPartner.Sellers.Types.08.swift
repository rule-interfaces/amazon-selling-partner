import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Sellers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Business: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("registeredBusinessAddress")
        public var registeredBusinessAddress: Amazon.SellingPartner.Sellers.Address
        @Named("companyRegistrationNumber")
        public var companyRegistrationNumber: String?
        @Named("companyTaxIdentificationNumber")
        public var companyTaxIdentificationNumber: String?
        @Named("nonLatinName")
        public var nonLatinName: String?

        public init(
            name: String,
            registeredBusinessAddress: Amazon.SellingPartner.Sellers.Address,
            companyRegistrationNumber: String? = nil,
            companyTaxIdentificationNumber: String? = nil,
            nonLatinName: String? = nil
        ) {
            self.name = name
            self.registeredBusinessAddress = registeredBusinessAddress
            self.companyRegistrationNumber = companyRegistrationNumber
            self.companyTaxIdentificationNumber = companyTaxIdentificationNumber
            self.nonLatinName = nonLatinName
        }
    }
}
