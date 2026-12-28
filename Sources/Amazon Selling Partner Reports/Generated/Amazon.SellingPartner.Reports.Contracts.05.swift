public import Amazon_Selling_Partner_Reports_Types

extension Amazon.SellingPartner.Reports {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerReportsContracts.API

        public init(_ api: AmazonSellingPartnerReportsContracts.API) { contract = api }
    }
}
