public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path {
    public struct ShippingLabel: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API
        package let purchaseOrderNumber: String
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path {
    public func shippingLabel(_ purchaseOrderNumber: String) -> Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path.ShippingLabel {
        .init(contract: contract, purchaseOrderNumber: purchaseOrderNumber)
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path.ShippingLabel {
    public func get() async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShippingLabel {
        try await self.contract.shippingLabels.get(purchaseOrderNumber: self.purchaseOrderNumber).body
    }

    public func create(
        sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
        shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
        containers: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Container]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShippingLabel {
        try await self.contract.shippingLabels.create(
            purchaseOrderNumber: self.purchaseOrderNumber,
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Request.Create(sellingParty: sellingParty, shipFromParty: shipFromParty, containers: containers)
        ).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Reply.GetHeaders, Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShippingLabel>
    {
        try await self.contract.shippingLabels.get(purchaseOrderNumber: self.purchaseOrderNumber)
    }

    public func createReply(
        sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
        shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
        containers: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Container]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Reply.CreateHeaders,
            Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShippingLabel
        >
    {
        try await self.contract.shippingLabels.create(
            purchaseOrderNumber: self.purchaseOrderNumber,
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Request.Create(sellingParty: sellingParty, shipFromParty: shipFromParty, containers: containers)
        )
    }
}
