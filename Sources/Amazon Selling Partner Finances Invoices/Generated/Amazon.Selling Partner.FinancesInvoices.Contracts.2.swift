public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerFinancesInvoicesContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var invoices: AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices { get }
        }
    }
}

extension AmazonSellingPartnerFinancesInvoicesContracts.API: HTTP.Interface {}
