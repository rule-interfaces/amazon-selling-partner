public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerMerchantFulfillmentContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var eligibleShippingServices: AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices { get }
            var shipments: AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments { get }
            var additionalSellerInputs: AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs { get }
        }
    }
}

extension AmazonSellingPartnerMerchantFulfillmentContracts.API: HTTP.Interface {}
