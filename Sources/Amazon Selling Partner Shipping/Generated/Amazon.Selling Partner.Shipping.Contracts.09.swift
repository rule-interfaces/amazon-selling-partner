public import Amazon_Selling_Partner_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Shipping.Path {
    public struct Shipments: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API
    }
}

extension Amazon.`Selling Partner`.Shipping.Path {
    public var shipments: Amazon.`Selling Partner`.Shipping.Path.Shipments { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Shipping.Path.Shipments {
    public func create(
        clientReferenceId: String,
        shipTo: Amazon.`Selling Partner`.Shipping.Address,
        shipFrom: Amazon.`Selling Partner`.Shipping.Address,
        containers: [Amazon.`Selling Partner`.Shipping.Container]
    ) async throws(Amazon.`Selling Partner`.Shipping.Failure) -> Amazon.`Selling Partner`.Shipping.CreateShipmentResponse {
        try await self.contract.shipments.create(
            AmazonSellingPartnerShippingContracts.API.Shipments.Request.Create(clientReferenceId: clientReferenceId, shipTo: shipTo, shipFrom: shipFrom, containers: containers)
        ).body
    }

    public func createReply(
        clientReferenceId: String,
        shipTo: Amazon.`Selling Partner`.Shipping.Address,
        shipFrom: Amazon.`Selling Partner`.Shipping.Address,
        containers: [Amazon.`Selling Partner`.Shipping.Container]
    ) async throws(Amazon.`Selling Partner`.Shipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Shipments.Reply.CreateHeaders, Amazon.`Selling Partner`.Shipping.CreateShipmentResponse>
    {
        try await self.contract.shipments.create(
            AmazonSellingPartnerShippingContracts.API.Shipments.Request.Create(clientReferenceId: clientReferenceId, shipTo: shipTo, shipFrom: shipFrom, containers: containers)
        )
    }
}
