public import Amazon_Selling_Partner_Finances_Types

extension Amazon.SellingPartner.Finances {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerFinancesContracts.API

        public init(_ api: AmazonSellingPartnerFinancesContracts.API) { contract = api }
    }
}
