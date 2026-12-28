public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentOutboundV2020.Path {
    public struct DeliveryOffers: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API
    }
}

extension Amazon.SellingPartner.FulfillmentOutboundV2020.Path {
    public var deliveryOffers: Amazon.SellingPartner.FulfillmentOutboundV2020.Path.DeliveryOffers { .init(contract: contract) }
}

extension Amazon.SellingPartner.FulfillmentOutboundV2020.Path.DeliveryOffers {
    public func get(
        product: Amazon.SellingPartner.FulfillmentOutboundV2020.GetDeliveryOffersProduct,
        terms: Amazon.SellingPartner.FulfillmentOutboundV2020.GetDeliveryOffersTerms
    ) async throws(Amazon.SellingPartner.FulfillmentOutboundV2020.Failure) -> Amazon.SellingPartner.FulfillmentOutboundV2020.GetDeliveryOffersResponse {
        try await self.contract.deliveryOffers.get(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.DeliveryOffers.Request.Get(product: product, terms: terms)).body
    }

    public func getReply(
        product: Amazon.SellingPartner.FulfillmentOutboundV2020.GetDeliveryOffersProduct,
        terms: Amazon.SellingPartner.FulfillmentOutboundV2020.GetDeliveryOffersTerms
    ) async throws(Amazon.SellingPartner.FulfillmentOutboundV2020.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.DeliveryOffers.Reply.GetHeaders, Amazon.SellingPartner.FulfillmentOutboundV2020.GetDeliveryOffersResponse>
    {
        try await self.contract.deliveryOffers.get(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.DeliveryOffers.Request.Get(product: product, terms: terms))
    }
}
