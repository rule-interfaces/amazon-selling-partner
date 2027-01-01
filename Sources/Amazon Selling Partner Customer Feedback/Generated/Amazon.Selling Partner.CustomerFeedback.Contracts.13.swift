public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerCustomerFeedbackContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var items: AmazonSellingPartnerCustomerFeedbackContracts.API.Items { get }
            var browseNodes: AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes { get }
        }
    }
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API: HTTP.Interface {}
