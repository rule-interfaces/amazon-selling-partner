public import Amazon_Selling_Partner_Merchant_Fulfillment_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.MerchantFulfillment.Path {
    public struct EligibleShippingServices: Sendable {
        package let contract: AmazonSellingPartnerMerchantFulfillmentContracts.API
    }
}

extension Amazon.SellingPartner.MerchantFulfillment.Path {
    public var eligibleShippingServices: Amazon.SellingPartner.MerchantFulfillment.Path.EligibleShippingServices { .init(contract: contract) }
}

extension Amazon.SellingPartner.MerchantFulfillment.Path.EligibleShippingServices {
    public func get(
        shipmentRequestDetails: Amazon.SellingPartner.MerchantFulfillment.ShipmentRequestDetails,
        shippingOfferingFilter: Amazon.SellingPartner.MerchantFulfillment.ShippingOfferingFilter? = nil
    ) async throws(Amazon.SellingPartner.MerchantFulfillment.Failure) -> Amazon.SellingPartner.MerchantFulfillment.GetEligibleShipmentServicesResponse {
        try await self.contract.eligibleShippingServices.get(
            AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Request.Get(shipmentRequestDetails: shipmentRequestDetails, shippingOfferingFilter: shippingOfferingFilter)
        ).body
    }

    public func getReply(
        shipmentRequestDetails: Amazon.SellingPartner.MerchantFulfillment.ShipmentRequestDetails,
        shippingOfferingFilter: Amazon.SellingPartner.MerchantFulfillment.ShippingOfferingFilter? = nil
    ) async throws(Amazon.SellingPartner.MerchantFulfillment.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Reply.GetHeaders,
            Amazon.SellingPartner.MerchantFulfillment.GetEligibleShipmentServicesResponse
        >
    {
        try await self.contract.eligibleShippingServices.get(
            AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Request.Get(shipmentRequestDetails: shipmentRequestDetails, shippingOfferingFilter: shippingOfferingFilter)
        )
    }
}
