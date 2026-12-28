public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerSalesContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var orderMetrics: AmazonSellingPartnerSalesContracts.API.OrderMetrics { get }
        }
    }
}

extension AmazonSellingPartnerSalesContracts.API: HTTP.Interface {}
