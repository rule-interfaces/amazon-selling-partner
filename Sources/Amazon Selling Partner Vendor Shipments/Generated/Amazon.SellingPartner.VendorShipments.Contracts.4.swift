public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerVendorShipmentsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var shipmentConfirmations: AmazonSellingPartnerVendorShipmentsContracts.API.ShipmentConfirmations { get }
            var shipments: AmazonSellingPartnerVendorShipmentsContracts.API.Shipments { get }
            var transportLabels: AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels { get }
        }
    }
}

extension AmazonSellingPartnerVendorShipmentsContracts.API: HTTP.Interface {}
