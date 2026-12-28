public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerListingsItemsV2020Contracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var items: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items { get }
        }
    }
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API: HTTP.Interface {}
