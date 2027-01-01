import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: String
        @Named("shippedQuantity")
        public var shippedQuantity: Amazon.`Selling Partner`.VendorShipments.ItemQuantity
        @Named("amazonProductIdentifier")
        public var amazonProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?
        @Named("itemDetails")
        public var itemDetails: Amazon.`Selling Partner`.VendorShipments.ItemDetails?

        public init(
            itemSequenceNumber: String,
            shippedQuantity: Amazon.`Selling Partner`.VendorShipments.ItemQuantity,
            amazonProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil,
            itemDetails: Amazon.`Selling Partner`.VendorShipments.ItemDetails? = nil
        ) {
            self.itemSequenceNumber = itemSequenceNumber
            self.shippedQuantity = shippedQuantity
            self.amazonProductIdentifier = amazonProductIdentifier
            self.vendorProductIdentifier = vendorProductIdentifier
            self.itemDetails = itemDetails
        }
    }
}
