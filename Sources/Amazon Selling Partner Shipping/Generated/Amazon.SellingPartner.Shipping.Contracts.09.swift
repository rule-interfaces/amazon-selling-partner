public import Amazon_Selling_Partner_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Shipping.Path {
    public struct Shipments: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API
    }
}

extension Amazon.SellingPartner.Shipping.Path {
    public var shipments: Amazon.SellingPartner.Shipping.Path.Shipments { .init(contract: contract) }
}

extension Amazon.SellingPartner.Shipping.Path.Shipments {
    public func create(
        clientReferenceId: String,
        shipTo: Amazon.SellingPartner.Shipping.Address,
        shipFrom: Amazon.SellingPartner.Shipping.Address,
        containers: [Amazon.SellingPartner.Shipping.Container]
    ) async throws(Amazon.SellingPartner.Shipping.Failure) -> Amazon.SellingPartner.Shipping.CreateShipmentResponse {
        try await self.contract.shipments.create(
            AmazonSellingPartnerShippingContracts.API.Shipments.Request.Create(clientReferenceId: clientReferenceId, shipTo: shipTo, shipFrom: shipFrom, containers: containers)
        ).body
    }

    public func createReply(
        clientReferenceId: String,
        shipTo: Amazon.SellingPartner.Shipping.Address,
        shipFrom: Amazon.SellingPartner.Shipping.Address,
        containers: [Amazon.SellingPartner.Shipping.Container]
    ) async throws(Amazon.SellingPartner.Shipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Shipments.Reply.CreateHeaders, Amazon.SellingPartner.Shipping.CreateShipmentResponse>
    {
        try await self.contract.shipments.create(
            AmazonSellingPartnerShippingContracts.API.Shipments.Request.Create(clientReferenceId: clientReferenceId, shipTo: shipTo, shipFrom: shipFrom, containers: containers)
        )
    }
}
