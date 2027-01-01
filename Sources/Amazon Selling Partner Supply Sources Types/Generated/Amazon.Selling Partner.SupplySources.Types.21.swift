import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressWithContact: Hashable, Sendable, JSON.Coded {
        @Named("contactDetails")
        public var contactDetails: Amazon.`Selling Partner`.SupplySources.ContactDetails?
        public var address: Amazon.`Selling Partner`.SupplySources.Address?

        public init(contactDetails: Amazon.`Selling Partner`.SupplySources.ContactDetails? = nil, address: Amazon.`Selling Partner`.SupplySources.Address? = nil) {
            self.contactDetails = contactDetails
            self.address = address
        }
    }
}
