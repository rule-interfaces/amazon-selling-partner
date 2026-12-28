public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Returns: Returns.Interface, Sendable {
        public protocol Interface {
            var topics: AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Returns.Topics { get }
            var trends: AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Returns.Trends { get }
        }
    }
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Returns: HTTP.Interface {}
