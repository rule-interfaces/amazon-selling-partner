import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderTaxRegistration: Hashable, Sendable, JSON.Coded {
        @Named("entityType")
        public var entityType: String?
        @Named("legalName")
        public var legalName: String?
        @Named("taxRegistrationType")
        public var taxRegistrationType: String?
        @Named("taxRegistrationNumber")
        public var taxRegistrationNumber: String?
        @Named("taxRegistrationAddress")
        public var taxRegistrationAddress: Amazon.`Selling Partner`.Orders.CustomerAddress?
        @Named("taxRegistrationAttributes")
        public var taxRegistrationAttributes: [Amazon.`Selling Partner`.Orders.TaxRegistrationAttribute]?

        public init(
            entityType: String? = nil,
            legalName: String? = nil,
            taxRegistrationType: String? = nil,
            taxRegistrationNumber: String? = nil,
            taxRegistrationAddress: Amazon.`Selling Partner`.Orders.CustomerAddress? = nil,
            taxRegistrationAttributes: [Amazon.`Selling Partner`.Orders.TaxRegistrationAttribute]? = nil
        ) {
            self.entityType = entityType
            self.legalName = legalName
            self.taxRegistrationType = taxRegistrationType
            self.taxRegistrationNumber = taxRegistrationNumber
            self.taxRegistrationAddress = taxRegistrationAddress
            self.taxRegistrationAttributes = taxRegistrationAttributes
        }
    }
}
