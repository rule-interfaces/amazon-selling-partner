public import Amazon_Selling_Partner_Shipping_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.Shipping.Path {
    public struct Rates: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API
    }
}

extension Amazon.SellingPartner.Shipping.Path {
    public var rates: Amazon.SellingPartner.Shipping.Path.Rates { .init(contract: contract) }
}

extension Amazon.SellingPartner.Shipping.Path.Rates {
    public func get(
        shipTo: Amazon.SellingPartner.Shipping.Address,
        shipFrom: Amazon.SellingPartner.Shipping.Address,
        serviceTypes: [AmazonSellingPartnerShippingContracts.API.Rates.Request.Get.ServiceTypes],
        containerSpecifications: [Amazon.SellingPartner.Shipping.ContainerSpecification],
        shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.SellingPartner.Shipping.Failure) -> Amazon.SellingPartner.Shipping.GetRatesResponse {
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
        shipTo: Amazon.SellingPartner.Shipping.Address,
        shipFrom: Amazon.SellingPartner.Shipping.Address,
        serviceTypes: [AmazonSellingPartnerShippingContracts.API.Rates.Request.Get.ServiceTypes],
        containerSpecifications: [Amazon.SellingPartner.Shipping.ContainerSpecification],
        shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.SellingPartner.Shipping.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Rates.Reply.GetHeaders, Amazon.SellingPartner.Shipping.GetRatesResponse> {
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
