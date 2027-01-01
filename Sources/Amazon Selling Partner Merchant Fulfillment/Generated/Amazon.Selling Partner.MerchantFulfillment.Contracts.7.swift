public import Amazon_Selling_Partner_Merchant_Fulfillment_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.MerchantFulfillment.Path {
    public struct Shipments: Sendable {
        package let contract: AmazonSellingPartnerMerchantFulfillmentContracts.API
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.Path {
    public var shipments: Amazon.`Selling Partner`.MerchantFulfillment.Path.Shipments { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.Path.Shipments {
    public func create(
        shipmentRequestDetails: Amazon.`Selling Partner`.MerchantFulfillment.ShipmentRequestDetails,
        shippingServiceId: String,
        shippingServiceOfferId: String? = nil,
        hazmatType: AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Request.Create.HazmatType? = nil,
        labelFormatOption: Amazon.`Selling Partner`.MerchantFulfillment.LabelFormatOptionRequest? = nil,
        shipmentLevelSellerInputsList: [Amazon.`Selling Partner`.MerchantFulfillment.AdditionalSellerInputs]? = nil
    ) async throws(Amazon.`Selling Partner`.MerchantFulfillment.Failure) -> Amazon.`Selling Partner`.MerchantFulfillment.CreateShipmentResponse {
        try await self.contract.shipments.create(
            AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Request.Create(
                shipmentRequestDetails: shipmentRequestDetails,
                shippingServiceId: shippingServiceId,
                shippingServiceOfferId: shippingServiceOfferId,
                hazmatType: hazmatType,
                labelFormatOption: labelFormatOption,
                shipmentLevelSellerInputsList: shipmentLevelSellerInputsList
            )
        ).body
    }

    public func createReply(
        shipmentRequestDetails: Amazon.`Selling Partner`.MerchantFulfillment.ShipmentRequestDetails,
        shippingServiceId: String,
        shippingServiceOfferId: String? = nil,
        hazmatType: AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Request.Create.HazmatType? = nil,
        labelFormatOption: Amazon.`Selling Partner`.MerchantFulfillment.LabelFormatOptionRequest? = nil,
        shipmentLevelSellerInputsList: [Amazon.`Selling Partner`.MerchantFulfillment.AdditionalSellerInputs]? = nil
    ) async throws(Amazon.`Selling Partner`.MerchantFulfillment.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.CreateHeaders, Amazon.`Selling Partner`.MerchantFulfillment.CreateShipmentResponse>
    {
        try await self.contract.shipments.create(
            AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Request.Create(
                shipmentRequestDetails: shipmentRequestDetails,
                shippingServiceId: shippingServiceId,
                shippingServiceOfferId: shippingServiceOfferId,
                hazmatType: hazmatType,
                labelFormatOption: labelFormatOption,
                shipmentLevelSellerInputsList: shipmentLevelSellerInputsList
            )
        )
    }
}
