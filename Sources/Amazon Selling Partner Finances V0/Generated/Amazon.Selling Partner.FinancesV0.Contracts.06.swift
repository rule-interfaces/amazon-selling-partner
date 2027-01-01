public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerFinancesV0Contracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var financialEventGroups: AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups { get }
            var orders: AmazonSellingPartnerFinancesV0Contracts.API.Orders { get }
            var financialEvents: AmazonSellingPartnerFinancesV0Contracts.API.FinancialEvents { get }
        }
    }
}

extension AmazonSellingPartnerFinancesV0Contracts.API: HTTP.Interface {}
