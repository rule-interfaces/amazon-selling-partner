import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReturnLocation: Hashable, Sendable, JSON.Coded {
        @Named("supplySourceId")
        public var supplySourceId: String?
        @Named("addressWithContact")
        public var addressWithContact: Amazon.`Selling Partner`.SupplySources.AddressWithContact?

        public init(supplySourceId: String? = nil, addressWithContact: Amazon.`Selling Partner`.SupplySources.AddressWithContact? = nil) {
            self.supplySourceId = supplySourceId
            self.addressWithContact = addressWithContact
        }
    }
}
