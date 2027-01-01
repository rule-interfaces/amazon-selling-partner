public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerProductTypeDefinitionsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var productTypes: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes { get }
        }
    }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API: HTTP.Interface {}
