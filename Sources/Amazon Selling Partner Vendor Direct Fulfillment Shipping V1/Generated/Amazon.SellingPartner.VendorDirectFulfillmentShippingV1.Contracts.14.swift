public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_V1_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.Path {
    public struct CustomerInvoice: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API
        package let purchaseOrderNumber: String
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.Path {
    public func customerInvoice(_ purchaseOrderNumber: String) -> Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.Path.CustomerInvoice {
        .init(contract: contract, purchaseOrderNumber: purchaseOrderNumber)
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.Path.CustomerInvoice {
    public func get() async throws(Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.Failure) -> Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.GetCustomerInvoiceResponse {
        try await self.contract.customerInvoices.get(purchaseOrderNumber: self.purchaseOrderNumber).body
    }

    public func getReply() async throws(Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Reply.GetHeaders,
            Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.GetCustomerInvoiceResponse
        >
    {
        try await self.contract.customerInvoices.get(purchaseOrderNumber: self.purchaseOrderNumber)
    }
}
