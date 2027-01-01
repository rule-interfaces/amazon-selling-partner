public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var shippingLabels: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels { get }
            var shipmentConfirmations: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations { get }
            var shipmentStatusUpdates: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentStatusUpdates { get }
            var customerInvoices: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices { get }
            var packingSlips: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.PackingSlips { get }
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API: HTTP.Interface {}
