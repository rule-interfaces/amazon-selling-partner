public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_V1_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Path {
    public struct ShippingLabel: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API
        package let purchaseOrderNumber: String
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Path {
    public func shippingLabel(_ purchaseOrderNumber: String) -> Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Path.ShippingLabel {
        .init(contract: contract, purchaseOrderNumber: purchaseOrderNumber)
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Path.ShippingLabel {
    public func get() async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetShippingLabelResponse {
        try await self.contract.shippingLabels.get(purchaseOrderNumber: self.purchaseOrderNumber).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Reply.GetHeaders,
            Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetShippingLabelResponse
        >
    {
        try await self.contract.shippingLabels.get(purchaseOrderNumber: self.purchaseOrderNumber)
    }
}
