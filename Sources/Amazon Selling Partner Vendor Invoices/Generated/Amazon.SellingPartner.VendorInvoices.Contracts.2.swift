public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerVendorInvoicesContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var invoices: AmazonSellingPartnerVendorInvoicesContracts.API.Invoices { get }
        }
    }
}

extension AmazonSellingPartnerVendorInvoicesContracts.API: HTTP.Interface {}
