public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerFinanceRemittanceContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var remittances: AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances { get }
        }
    }
}

extension AmazonSellingPartnerFinanceRemittanceContracts.API: HTTP.Interface {}
