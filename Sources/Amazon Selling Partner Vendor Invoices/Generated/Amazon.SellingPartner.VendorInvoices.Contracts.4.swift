public import Amazon_Selling_Partner_Vendor_Invoices_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorInvoices.Path {
    public struct Invoices: Sendable {
        package let contract: AmazonSellingPartnerVendorInvoicesContracts.API
    }
}

extension Amazon.SellingPartner.VendorInvoices.Path {
    public var invoices: Amazon.SellingPartner.VendorInvoices.Path.Invoices { .init(contract: contract) }
}

extension Amazon.SellingPartner.VendorInvoices.Path.Invoices {
    public func submit(
        invoices: [Amazon.SellingPartner.VendorInvoices.Invoice]? = nil
    ) async throws(Amazon.SellingPartner.VendorInvoices.Failure) -> Amazon.SellingPartner.VendorInvoices.SubmitInvoicesResponse {
        try await self.contract.invoices.submit(AmazonSellingPartnerVendorInvoicesContracts.API.Invoices.Request.Submit(invoices: invoices)).body
    }

    public func submitReply(
        invoices: [Amazon.SellingPartner.VendorInvoices.Invoice]? = nil
    ) async throws(Amazon.SellingPartner.VendorInvoices.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorInvoicesContracts.API.Invoices.Reply.SubmitHeaders, Amazon.SellingPartner.VendorInvoices.SubmitInvoicesResponse>
    {
        try await self.contract.invoices.submit(AmazonSellingPartnerVendorInvoicesContracts.API.Invoices.Request.Submit(invoices: invoices))
    }
}
