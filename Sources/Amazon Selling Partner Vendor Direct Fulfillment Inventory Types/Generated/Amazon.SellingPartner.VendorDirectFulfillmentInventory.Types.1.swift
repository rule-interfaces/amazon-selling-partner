import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryUpdate: Hashable, Sendable, JSON.Coded {
        @Named("sellingParty")
        public var sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentInventory.PartyIdentification
        @Named("isFullUpdate")
        public var isFullUpdate: Bool
        public var items: [Amazon.SellingPartner.VendorDirectFulfillmentInventory.ItemDetails]

        public init(
            sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentInventory.PartyIdentification,
            isFullUpdate: Bool,
            items: [Amazon.SellingPartner.VendorDirectFulfillmentInventory.ItemDetails]
        ) {
            self.sellingParty = sellingParty
            self.isFullUpdate = isFullUpdate
            self.items = items
        }
    }
}
