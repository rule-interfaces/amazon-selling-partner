public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerInvoicesContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var attributes: AmazonSellingPartnerInvoicesContracts.API.Attributes { get }
            var documents: AmazonSellingPartnerInvoicesContracts.API.Documents { get }
            var exports: AmazonSellingPartnerInvoicesContracts.API.Exports { get }
            var governmentInvoiceRequests: AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests { get }
            var invoices: AmazonSellingPartnerInvoicesContracts.API.Invoices { get }
        }
    }
}

extension AmazonSellingPartnerInvoicesContracts.API: HTTP.Interface {}
