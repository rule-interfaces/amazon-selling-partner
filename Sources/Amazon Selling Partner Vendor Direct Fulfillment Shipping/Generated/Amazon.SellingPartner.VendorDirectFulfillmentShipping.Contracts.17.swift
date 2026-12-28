public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path {
    public struct PackingSlip: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API
        package let purchaseOrderNumber: String
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path {
    public func packingSlip(_ purchaseOrderNumber: String) -> Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path.PackingSlip {
        .init(contract: contract, purchaseOrderNumber: purchaseOrderNumber)
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path.PackingSlip {
    public func get() async throws(Amazon.SellingPartner.VendorDirectFulfillmentShipping.Failure) -> Amazon.SellingPartner.VendorDirectFulfillmentShipping.PackingSlip {
        try await self.contract.packingSlips.get(purchaseOrderNumber: self.purchaseOrderNumber).body
    }

    public func getReply() async throws(Amazon.SellingPartner.VendorDirectFulfillmentShipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.PackingSlips.Reply.GetHeaders, Amazon.SellingPartner.VendorDirectFulfillmentShipping.PackingSlip>
    {
        try await self.contract.packingSlips.get(purchaseOrderNumber: self.purchaseOrderNumber)
    }
}
