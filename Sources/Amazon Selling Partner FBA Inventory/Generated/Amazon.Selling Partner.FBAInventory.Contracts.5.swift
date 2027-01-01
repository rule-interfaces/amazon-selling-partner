public import Amazon_Selling_Partner_FBA_Inventory_Types

extension Amazon.`Selling Partner`.FBAInventory {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerFBAInventoryContracts.API

        public init(_ api: AmazonSellingPartnerFBAInventoryContracts.API) { contract = api }
    }
}
