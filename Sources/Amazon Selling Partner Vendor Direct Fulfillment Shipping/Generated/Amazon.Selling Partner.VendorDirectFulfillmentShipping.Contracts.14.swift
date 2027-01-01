public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path {
    public struct ContainerLabel: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path {
    public var containerLabel: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path.ContainerLabel { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path.ContainerLabel {
    public func create(
        sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
        shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
        vendorContainerId: String,
        packages: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Package]
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.CreateContainerLabelResponse {
        try await self.contract.containerLabel.create(
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Request.Create(
                sellingParty: sellingParty,
                shipFromParty: shipFromParty,
                vendorContainerId: vendorContainerId,
                packages: packages
            )
        ).body
    }

    public func createReply(
        sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
        shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PartyIdentification,
        vendorContainerId: String,
        packages: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Package]
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Reply.CreateHeaders,
            Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.CreateContainerLabelResponse
        >
    {
        try await self.contract.containerLabel.create(
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Request.Create(
                sellingParty: sellingParty,
                shipFromParty: shipFromParty,
                vendorContainerId: vendorContainerId,
                packages: packages
            )
        )
    }
}
