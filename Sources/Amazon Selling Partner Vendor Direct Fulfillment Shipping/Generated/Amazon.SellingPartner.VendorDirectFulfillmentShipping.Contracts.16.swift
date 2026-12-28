public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path {
    public struct CustomerInvoice: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API
        package let purchaseOrderNumber: String
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path {
    public func customerInvoice(_ purchaseOrderNumber: String) -> Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path.CustomerInvoice {
        .init(contract: contract, purchaseOrderNumber: purchaseOrderNumber)
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path.CustomerInvoice {
    public func get() async throws(Amazon.SellingPartner.VendorDirectFulfillmentShipping.Failure) -> Amazon.SellingPartner.VendorDirectFulfillmentShipping.CustomerInvoice {
        try await self.contract.customerInvoices.get(purchaseOrderNumber: self.purchaseOrderNumber).body
    }

    public func getReply() async throws(Amazon.SellingPartner.VendorDirectFulfillmentShipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.CustomerInvoices.Reply.GetHeaders, Amazon.SellingPartner.VendorDirectFulfillmentShipping.CustomerInvoice>
    {
        try await self.contract.customerInvoices.get(purchaseOrderNumber: self.purchaseOrderNumber)
    }
}
