public import Amazon_Selling_Partner_Invoices_Types

extension Amazon.`Selling Partner`.Invoices.Path {
    public struct Documents: Sendable {
        package let contract: AmazonSellingPartnerInvoicesContracts.API
    }
}

extension Amazon.`Selling Partner`.Invoices.Path {
    public var documents: Amazon.`Selling Partner`.Invoices.Path.Documents { .init(contract: contract) }
}
