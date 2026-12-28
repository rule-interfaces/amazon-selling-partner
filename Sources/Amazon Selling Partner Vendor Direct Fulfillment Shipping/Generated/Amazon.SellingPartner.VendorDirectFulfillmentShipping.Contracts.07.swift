public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerVendorDirectFulfillmentShippingContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var shippingLabels: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels { get }
            var shipmentConfirmations: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentConfirmations { get }
            var shipmentStatusUpdates: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentStatusUpdates { get }
            var customerInvoices: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.CustomerInvoices { get }
            var packingSlips: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.PackingSlips { get }
            var containerLabel: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel { get }
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API: HTTP.Interface {}
