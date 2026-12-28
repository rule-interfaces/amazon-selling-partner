public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerAPlusContentContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var contentDocuments: AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments { get }
            var contentAsinValidations: AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations { get }
            var contentPublishRecords: AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords { get }
            var media: AmazonSellingPartnerAPlusContentContracts.API.Media { get }
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API: HTTP.Interface {}
