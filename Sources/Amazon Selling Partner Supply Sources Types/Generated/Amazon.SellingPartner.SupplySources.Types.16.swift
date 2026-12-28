import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReturnLocation: Hashable, Sendable, JSON.Coded {
        @Named("supplySourceId")
        public var supplySourceId: String?
        @Named("addressWithContact")
        public var addressWithContact: Amazon.SellingPartner.SupplySources.AddressWithContact?

        public init(supplySourceId: String? = nil, addressWithContact: Amazon.SellingPartner.SupplySources.AddressWithContact? = nil) {
            self.supplySourceId = supplySourceId
            self.addressWithContact = addressWithContact
        }
    }
}
