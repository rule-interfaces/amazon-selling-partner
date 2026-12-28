public import Amazon_Selling_Partner_Action_Items_Types

extension Amazon.SellingPartner.ActionItems {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerActionItemsContracts.API

        public init(_ api: AmazonSellingPartnerActionItemsContracts.API) { contract = api }
    }
}
