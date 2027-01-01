public import Amazon_Selling_Partner_Shipping_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.Shipping.Path {
    public struct PurchaseShipment: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API
    }
}

extension Amazon.`Selling Partner`.Shipping.Path {
    public var purchaseShipment: Amazon.`Selling Partner`.Shipping.Path.PurchaseShipment { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Shipping.Path.PurchaseShipment {
    public func callAsFunction(
        clientReferenceId: String,
        shipTo: Amazon.`Selling Partner`.Shipping.Address,
        shipFrom: Amazon.`Selling Partner`.Shipping.Address,
        serviceType: AmazonSellingPartnerShippingContracts.API.PurchaseShipment.RequestValues.CallAsFunction.ServiceType,
        containers: [Amazon.`Selling Partner`.Shipping.Container],
        labelSpecification: Amazon.`Selling Partner`.Shipping.LabelSpecification,
        shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.`Selling Partner`.Shipping.Failure) -> Amazon.`Selling Partner`.Shipping.PurchaseShipmentResponse {
        try await self.contract.purchaseShipment(
            AmazonSellingPartnerShippingContracts.API.PurchaseShipment.RequestValues.CallAsFunction(
                clientReferenceId: clientReferenceId,
                shipTo: shipTo,
                shipFrom: shipFrom,
                serviceType: serviceType,
                containers: containers,
                labelSpecification: labelSpecification,
                shipDate: shipDate
            )
        ).body
    }

    public func reply(
        clientReferenceId: String,
        shipTo: Amazon.`Selling Partner`.Shipping.Address,
        shipFrom: Amazon.`Selling Partner`.Shipping.Address,
        serviceType: AmazonSellingPartnerShippingContracts.API.PurchaseShipment.RequestValues.CallAsFunction.ServiceType,
        containers: [Amazon.`Selling Partner`.Shipping.Container],
        labelSpecification: Amazon.`Selling Partner`.Shipping.LabelSpecification,
        shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.`Selling Partner`.Shipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.PurchaseShipment.Reply.CallAsFunctionHeaders, Amazon.`Selling Partner`.Shipping.PurchaseShipmentResponse>
    {
        try await self.contract.purchaseShipment(
            AmazonSellingPartnerShippingContracts.API.PurchaseShipment.RequestValues.CallAsFunction(
                clientReferenceId: clientReferenceId,
                shipTo: shipTo,
                shipFrom: shipFrom,
                serviceType: serviceType,
                containers: containers,
                labelSpecification: labelSpecification,
                shipDate: shipDate
            )
        )
    }
}
