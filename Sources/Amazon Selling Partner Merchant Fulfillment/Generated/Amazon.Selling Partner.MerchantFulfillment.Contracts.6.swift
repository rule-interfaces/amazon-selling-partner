public import Amazon_Selling_Partner_Merchant_Fulfillment_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.MerchantFulfillment.Path {
    public struct EligibleShippingServices: Sendable {
        package let contract: AmazonSellingPartnerMerchantFulfillmentContracts.API
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.Path {
    public var eligibleShippingServices: Amazon.`Selling Partner`.MerchantFulfillment.Path.EligibleShippingServices { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.Path.EligibleShippingServices {
    public func get(
        shipmentRequestDetails: Amazon.`Selling Partner`.MerchantFulfillment.ShipmentRequestDetails,
        shippingOfferingFilter: Amazon.`Selling Partner`.MerchantFulfillment.ShippingOfferingFilter? = nil
    ) async throws(Amazon.`Selling Partner`.MerchantFulfillment.Failure) -> Amazon.`Selling Partner`.MerchantFulfillment.GetEligibleShipmentServicesResponse {
        try await self.contract.eligibleShippingServices.get(
            AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Request.Get(shipmentRequestDetails: shipmentRequestDetails, shippingOfferingFilter: shippingOfferingFilter)
        ).body
    }

    public func getReply(
        shipmentRequestDetails: Amazon.`Selling Partner`.MerchantFulfillment.ShipmentRequestDetails,
        shippingOfferingFilter: Amazon.`Selling Partner`.MerchantFulfillment.ShippingOfferingFilter? = nil
    ) async throws(Amazon.`Selling Partner`.MerchantFulfillment.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Reply.GetHeaders,
            Amazon.`Selling Partner`.MerchantFulfillment.GetEligibleShipmentServicesResponse
        >
    {
        try await self.contract.eligibleShippingServices.get(
            AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Request.Get(shipmentRequestDetails: shipmentRequestDetails, shippingOfferingFilter: shippingOfferingFilter)
        )
    }
}
