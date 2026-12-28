public import Amazon_Selling_Partner_Transfers_Types

extension Amazon.SellingPartner.Transfers {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerTransfersContracts.API

        public init(_ api: AmazonSellingPartnerTransfersContracts.API) { contract = api }
    }
}
