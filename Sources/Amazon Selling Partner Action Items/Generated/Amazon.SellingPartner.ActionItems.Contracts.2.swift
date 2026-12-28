public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerActionItemsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var items: AmazonSellingPartnerActionItemsContracts.API.Items { get }
        }
    }
}

extension AmazonSellingPartnerActionItemsContracts.API: HTTP.Interface {}
