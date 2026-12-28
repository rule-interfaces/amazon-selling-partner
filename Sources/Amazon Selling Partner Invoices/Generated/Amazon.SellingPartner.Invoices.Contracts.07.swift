public import Amazon_Selling_Partner_Invoices_Types

extension Amazon.SellingPartner.Invoices {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerInvoicesContracts.API

        public init(_ api: AmazonSellingPartnerInvoicesContracts.API) { contract = api }
    }
}
