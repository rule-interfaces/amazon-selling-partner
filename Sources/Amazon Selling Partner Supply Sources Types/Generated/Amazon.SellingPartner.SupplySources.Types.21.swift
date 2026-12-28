import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressWithContact: Hashable, Sendable, JSON.Coded {
        @Named("contactDetails")
        public var contactDetails: Amazon.SellingPartner.SupplySources.ContactDetails?
        public var address: Amazon.SellingPartner.SupplySources.Address?

        public init(contactDetails: Amazon.SellingPartner.SupplySources.ContactDetails? = nil, address: Amazon.SellingPartner.SupplySources.Address? = nil) {
            self.contactDetails = contactDetails
            self.address = address
        }
    }
}
