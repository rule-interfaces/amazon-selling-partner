public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var invoices: AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices { get }
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API: HTTP.Interface {}
