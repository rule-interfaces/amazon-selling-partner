public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerListingsItemsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var items: AmazonSellingPartnerListingsItemsContracts.API.Items { get }
        }
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API: HTTP.Interface {}
