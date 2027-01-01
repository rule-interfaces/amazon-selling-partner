public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Payments_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Path {
    public struct Invoices: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Path {
    public var invoices: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Path.Invoices { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Path.Invoices {
    public func submit(
        invoices: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.InvoiceDetail]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.SubmitInvoiceResponse {
        try await self.contract.invoices.submit(AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Request.Submit(invoices: invoices)).body
    }

    public func submitReply(
        invoices: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.InvoiceDetail]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Reply.SubmitHeaders,
            Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.SubmitInvoiceResponse
        >
    {
        try await self.contract.invoices.submit(AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Request.Submit(invoices: invoices))
    }
}
