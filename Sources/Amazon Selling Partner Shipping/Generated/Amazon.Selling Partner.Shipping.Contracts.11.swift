public import Amazon_Selling_Partner_Shipping_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.Shipping.Path {
    public struct Rates: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API
    }
}

extension Amazon.`Selling Partner`.Shipping.Path {
    public var rates: Amazon.`Selling Partner`.Shipping.Path.Rates { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Shipping.Path.Rates {
    public func get(
        shipTo: Amazon.`Selling Partner`.Shipping.Address,
        shipFrom: Amazon.`Selling Partner`.Shipping.Address,
        serviceTypes: [AmazonSellingPartnerShippingContracts.API.Rates.Request.Get.ServiceTypes],
        containerSpecifications: [Amazon.`Selling Partner`.Shipping.ContainerSpecification],
        shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.`Selling Partner`.Shipping.Failure) -> Amazon.`Selling Partner`.Shipping.GetRatesResponse {
        try await self.contract.rates.get(
            AmazonSellingPartnerShippingContracts.API.Rates.Request.Get(
                shipTo: shipTo,
                shipFrom: shipFrom,
                serviceTypes: serviceTypes,
                containerSpecifications: containerSpecifications,
                shipDate: shipDate
            )
        ).body
    }

    public func getReply(
        shipTo: Amazon.`Selling Partner`.Shipping.Address,
        shipFrom: Amazon.`Selling Partner`.Shipping.Address,
        serviceTypes: [AmazonSellingPartnerShippingContracts.API.Rates.Request.Get.ServiceTypes],
        containerSpecifications: [Amazon.`Selling Partner`.Shipping.ContainerSpecification],
        shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.`Selling Partner`.Shipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Rates.Reply.GetHeaders, Amazon.`Selling Partner`.Shipping.GetRatesResponse>
    {
        try await self.contract.rates.get(
            AmazonSellingPartnerShippingContracts.API.Rates.Request.Get(
                shipTo: shipTo,
                shipFrom: shipFrom,
                serviceTypes: serviceTypes,
                containerSpecifications: containerSpecifications,
                shipDate: shipDate
            )
        )
    }
}
