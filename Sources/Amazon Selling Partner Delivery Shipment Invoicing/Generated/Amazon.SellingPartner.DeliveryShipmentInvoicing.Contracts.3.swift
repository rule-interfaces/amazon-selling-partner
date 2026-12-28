public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var invoice: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice { get }
        }
    }
}

extension AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API: HTTP.Interface {}
