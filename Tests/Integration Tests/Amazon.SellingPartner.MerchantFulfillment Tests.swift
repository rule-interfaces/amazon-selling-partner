import Amazon_Selling_Partner_Merchant_Fulfillment
import JSON
import Testing

@Suite struct `Amazon.SellingPartner.MerchantFulfillment Tests` {}

extension `Amazon.SellingPartner.MerchantFulfillment Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("merchant-fulfillment-api-model/merchantFulfillmentV0")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/mfn/v0/eligibleShippingServices"]["post"]["responses"]["200"],
                at: "POST /mfn/v0/eligibleShippingServices 200"
            ),
            as: Amazon.SellingPartner.MerchantFulfillment.GetEligibleShipmentServicesResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/mfn/v0/eligibleShippingServices"]["post"]["responses"]["200"],
                at: "POST /mfn/v0/eligibleShippingServices 200"
            ),
            as: AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Request.Get.self
        )
        count += Example.holds(
            Example.replies(
                paths["/mfn/v0/shipments/{shipmentId}"]["get"]["responses"]["200"],
                at: "GET /mfn/v0/shipments/{shipmentId} 200"
            ),
            as: Amazon.SellingPartner.MerchantFulfillment.GetShipmentResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/mfn/v0/shipments/{shipmentId}"]["delete"]["responses"]["200"],
                at: "DELETE /mfn/v0/shipments/{shipmentId} 200"
            ),
            as: Amazon.SellingPartner.MerchantFulfillment.CancelShipmentResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/mfn/v0/shipments"]["post"]["responses"]["200"],
                at: "POST /mfn/v0/shipments 200"
            ),
            as: Amazon.SellingPartner.MerchantFulfillment.CreateShipmentResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/mfn/v0/shipments"]["post"]["responses"]["200"],
                at: "POST /mfn/v0/shipments 200"
            ),
            as: AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/mfn/v0/additionalSellerInputs"]["post"]["responses"]["200"],
                at: "POST /mfn/v0/additionalSellerInputs 200"
            ),
            as: Amazon.SellingPartner.MerchantFulfillment.GetAdditionalSellerInputsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/mfn/v0/additionalSellerInputs"]["post"]["responses"]["200"],
                at: "POST /mfn/v0/additionalSellerInputs 200"
            ),
            as: AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Request.Get.self
        )
        #expect(count == 8)
    }
}
