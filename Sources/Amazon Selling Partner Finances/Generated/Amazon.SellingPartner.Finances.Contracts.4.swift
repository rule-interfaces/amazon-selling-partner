public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerFinancesContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var transactions: AmazonSellingPartnerFinancesContracts.API.Transactions { get }
            var balances: AmazonSellingPartnerFinancesContracts.API.Balances { get }
            var summary: AmazonSellingPartnerFinancesContracts.API.Summary { get }
        }
    }
}

extension AmazonSellingPartnerFinancesContracts.API: HTTP.Interface {}
