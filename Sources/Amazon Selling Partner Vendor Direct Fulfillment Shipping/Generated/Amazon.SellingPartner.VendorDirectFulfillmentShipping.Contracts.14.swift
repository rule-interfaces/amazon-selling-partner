public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path {
    public struct ContainerLabel: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path {
    public var containerLabel: Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path.ContainerLabel { .init(contract: contract) }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path.ContainerLabel {
    public func create(
        sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification,
        shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification,
        vendorContainerId: String,
        packages: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.Package]
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentShipping.Failure) -> Amazon.SellingPartner.VendorDirectFulfillmentShipping.CreateContainerLabelResponse {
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
        sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification,
        shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentShipping.PartyIdentification,
        vendorContainerId: String,
        packages: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.Package]
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentShipping.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Reply.CreateHeaders,
            Amazon.SellingPartner.VendorDirectFulfillmentShipping.CreateContainerLabelResponse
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
