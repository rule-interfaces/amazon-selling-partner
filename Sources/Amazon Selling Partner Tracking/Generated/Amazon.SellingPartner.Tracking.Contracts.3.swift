public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerTrackingContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var shipments: AmazonSellingPartnerTrackingContracts.API.Shipments { get }
        }
    }
}

extension AmazonSellingPartnerTrackingContracts.API: HTTP.Interface {}
