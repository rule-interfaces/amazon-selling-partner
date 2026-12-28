import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: String
        @Named("shippedQuantity")
        public var shippedQuantity: Amazon.SellingPartner.VendorShipments.ItemQuantity
        @Named("amazonProductIdentifier")
        public var amazonProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?
        @Named("itemDetails")
        public var itemDetails: Amazon.SellingPartner.VendorShipments.ItemDetails?

        public init(
            itemSequenceNumber: String,
            shippedQuantity: Amazon.SellingPartner.VendorShipments.ItemQuantity,
            amazonProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil,
            itemDetails: Amazon.SellingPartner.VendorShipments.ItemDetails? = nil
        ) {
            self.itemSequenceNumber = itemSequenceNumber
            self.shippedQuantity = shippedQuantity
            self.amazonProductIdentifier = amazonProductIdentifier
            self.vendorProductIdentifier = vendorProductIdentifier
            self.itemDetails = itemDetails
        }
    }
}
