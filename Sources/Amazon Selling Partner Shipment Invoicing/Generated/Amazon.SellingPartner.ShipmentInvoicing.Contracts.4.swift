public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerShipmentInvoicingContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var shipments: AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments { get }
        }
    }
}

extension AmazonSellingPartnerShipmentInvoicingContracts.API: HTTP.Interface {}
