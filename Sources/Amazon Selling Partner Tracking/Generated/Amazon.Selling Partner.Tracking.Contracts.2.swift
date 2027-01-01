public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerTrackingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shipments: Shipments.Interface, Sendable {
        public protocol Interface {
            var track: AmazonSellingPartnerTrackingContracts.API.Shipments.Track { get }
        }
    }
}

extension AmazonSellingPartnerTrackingContracts.API.Shipments: HTTP.Interface {}
