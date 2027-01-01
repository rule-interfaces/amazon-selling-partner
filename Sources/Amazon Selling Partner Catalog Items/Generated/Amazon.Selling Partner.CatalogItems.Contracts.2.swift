public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerCatalogItemsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var items: AmazonSellingPartnerCatalogItemsContracts.API.Items { get }
        }
    }
}

extension AmazonSellingPartnerCatalogItemsContracts.API: HTTP.Interface {}
