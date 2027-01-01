public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reviews: Reviews.Interface, Sendable {
        public protocol Interface {
            var topics: AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics { get }
            var trends: AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends { get }
        }
    }
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews: HTTP.Interface {}
