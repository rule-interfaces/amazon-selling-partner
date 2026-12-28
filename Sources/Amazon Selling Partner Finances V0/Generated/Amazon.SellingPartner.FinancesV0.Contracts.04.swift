public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerFinancesV0Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            var financialEvents: AmazonSellingPartnerFinancesV0Contracts.API.Orders.FinancialEvents { get }
        }
    }
}

extension AmazonSellingPartnerFinancesV0Contracts.API.Orders: HTTP.Interface {}
