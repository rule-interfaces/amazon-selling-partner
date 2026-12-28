public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Payments_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorDirectFulfillmentPayments.Path {
    public struct Invoices: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentPayments.Path {
    public var invoices: Amazon.SellingPartner.VendorDirectFulfillmentPayments.Path.Invoices { .init(contract: contract) }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentPayments.Path.Invoices {
    public func submit(
        invoices: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.InvoiceDetail]? = nil
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentPayments.Failure) -> Amazon.SellingPartner.VendorDirectFulfillmentPayments.SubmitInvoiceResponse {
        try await self.contract.invoices.submit(AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Request.Submit(invoices: invoices)).body
    }

    public func submitReply(
        invoices: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.InvoiceDetail]? = nil
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentPayments.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Reply.SubmitHeaders,
            Amazon.SellingPartner.VendorDirectFulfillmentPayments.SubmitInvoiceResponse
        >
    {
        try await self.contract.invoices.submit(AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Request.Submit(invoices: invoices))
    }
}
