public import Amazon_Selling_Partner_Invoices_Types

extension Amazon.SellingPartner.Invoices.Path {
    public struct Documents: Sendable {
        package let contract: AmazonSellingPartnerInvoicesContracts.API
    }
}

extension Amazon.SellingPartner.Invoices.Path {
    public var documents: Amazon.SellingPartner.Invoices.Path.Documents { .init(contract: contract) }
}
