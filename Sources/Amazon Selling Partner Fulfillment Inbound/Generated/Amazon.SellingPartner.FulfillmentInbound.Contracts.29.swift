public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerFulfillmentInboundContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            var compliance: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance { get }
            var labels: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels { get }
            var prepDetails: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails { get }
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items: HTTP.Interface {}
