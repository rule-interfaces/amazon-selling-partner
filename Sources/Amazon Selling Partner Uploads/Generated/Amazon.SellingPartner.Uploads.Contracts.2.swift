public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerUploadsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var uploadDestinations: AmazonSellingPartnerUploadsContracts.API.UploadDestinations { get }
        }
    }
}

extension AmazonSellingPartnerUploadsContracts.API: HTTP.Interface {}
