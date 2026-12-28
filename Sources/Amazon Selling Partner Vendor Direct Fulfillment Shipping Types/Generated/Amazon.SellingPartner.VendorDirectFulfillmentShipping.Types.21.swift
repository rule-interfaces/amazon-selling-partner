import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackedItem: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: Int64
        @Named("packedQuantity")
        public var packedQuantity: Amazon.SellingPartner.VendorDirectFulfillmentShipping.ItemQuantity
        @Named("buyerProductIdentifier")
        public var buyerProductIdentifier: String?
        @Named("pieceNumber")
        public var pieceNumber: Int64?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?

        public init(
            itemSequenceNumber: Int64,
            packedQuantity: Amazon.SellingPartner.VendorDirectFulfillmentShipping.ItemQuantity,
            buyerProductIdentifier: String? = nil,
            pieceNumber: Int64? = nil,
            vendorProductIdentifier: String? = nil
        ) {
            self.itemSequenceNumber = itemSequenceNumber
            self.packedQuantity = packedQuantity
            self.buyerProductIdentifier = buyerProductIdentifier
            self.pieceNumber = pieceNumber
            self.vendorProductIdentifier = vendorProductIdentifier
        }
    }
}
