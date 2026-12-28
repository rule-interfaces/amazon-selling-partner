public import Amazon_Selling_Partner_Shipping_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.Shipping.Path {
    public struct PurchaseShipment: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API
    }
}

extension Amazon.SellingPartner.Shipping.Path {
    public var purchaseShipment: Amazon.SellingPartner.Shipping.Path.PurchaseShipment { .init(contract: contract) }
}

extension Amazon.SellingPartner.Shipping.Path.PurchaseShipment {
    public func callAsFunction(
        clientReferenceId: String,
        shipTo: Amazon.SellingPartner.Shipping.Address,
        shipFrom: Amazon.SellingPartner.Shipping.Address,
        serviceType: AmazonSellingPartnerShippingContracts.API.PurchaseShipment.RequestValues.CallAsFunction.ServiceType,
        containers: [Amazon.SellingPartner.Shipping.Container],
        labelSpecification: Amazon.SellingPartner.Shipping.LabelSpecification,
        shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.SellingPartner.Shipping.Failure) -> Amazon.SellingPartner.Shipping.PurchaseShipmentResponse {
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
        shipTo: Amazon.SellingPartner.Shipping.Address,
        shipFrom: Amazon.SellingPartner.Shipping.Address,
        serviceType: AmazonSellingPartnerShippingContracts.API.PurchaseShipment.RequestValues.CallAsFunction.ServiceType,
        containers: [Amazon.SellingPartner.Shipping.Container],
        labelSpecification: Amazon.SellingPartner.Shipping.LabelSpecification,
        shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.SellingPartner.Shipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.PurchaseShipment.Reply.CallAsFunctionHeaders, Amazon.SellingPartner.Shipping.PurchaseShipmentResponse>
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
