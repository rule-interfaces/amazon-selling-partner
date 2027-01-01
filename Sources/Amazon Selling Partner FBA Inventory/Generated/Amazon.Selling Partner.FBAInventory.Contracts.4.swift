public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerFBAInventoryContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var summaries: AmazonSellingPartnerFBAInventoryContracts.API.Summaries { get }
            var items: AmazonSellingPartnerFBAInventoryContracts.API.Items { get }
        }
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API: HTTP.Interface {}
