public import Amazon_Selling_Partner_Vendor_Invoices_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorInvoices.Path {
    public struct Invoices: Sendable {
        package let contract: AmazonSellingPartnerVendorInvoicesContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorInvoices.Path {
    public var invoices: Amazon.`Selling Partner`.VendorInvoices.Path.Invoices { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorInvoices.Path.Invoices {
    public func submit(
        invoices: [Amazon.`Selling Partner`.VendorInvoices.Invoice]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorInvoices.Failure) -> Amazon.`Selling Partner`.VendorInvoices.SubmitInvoicesResponse {
        try await self.contract.invoices.submit(AmazonSellingPartnerVendorInvoicesContracts.API.Invoices.Request.Submit(invoices: invoices)).body
    }

    public func submitReply(
        invoices: [Amazon.`Selling Partner`.VendorInvoices.Invoice]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorInvoices.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorInvoicesContracts.API.Invoices.Reply.SubmitHeaders, Amazon.`Selling Partner`.VendorInvoices.SubmitInvoicesResponse>
    {
        try await self.contract.invoices.submit(AmazonSellingPartnerVendorInvoicesContracts.API.Invoices.Request.Submit(invoices: invoices))
    }
}
