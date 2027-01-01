import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryUpdate: Hashable, Sendable, JSON.Coded {
        @Named("sellingParty")
        public var sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.PartyIdentification
        @Named("isFullUpdate")
        public var isFullUpdate: Bool
        public var items: [Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.ItemDetails]

        public init(
            sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.PartyIdentification,
            isFullUpdate: Bool,
            items: [Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.ItemDetails]
        ) {
            self.sellingParty = sellingParty
            self.isFullUpdate = isFullUpdate
            self.items = items
        }
    }
}
