import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemDetails: Hashable, Sendable, JSON.Coded {
        @Named("availableQuantity")
        public var availableQuantity: Amazon.SellingPartner.VendorDirectFulfillmentInventory.ItemQuantity
        @Named("buyerProductIdentifier")
        public var buyerProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?
        @Named("isObsolete")
        public var isObsolete: Bool?

        public init(
            availableQuantity: Amazon.SellingPartner.VendorDirectFulfillmentInventory.ItemQuantity,
            buyerProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil,
            isObsolete: Bool? = nil
        ) {
            self.availableQuantity = availableQuantity
            self.buyerProductIdentifier = buyerProductIdentifier
            self.vendorProductIdentifier = vendorProductIdentifier
            self.isObsolete = isObsolete
        }
    }
}
