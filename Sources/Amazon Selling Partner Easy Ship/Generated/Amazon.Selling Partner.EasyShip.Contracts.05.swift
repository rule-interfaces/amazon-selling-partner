public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerEasyShipContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var timeSlot: AmazonSellingPartnerEasyShipContracts.API.TimeSlot { get }
            var package: AmazonSellingPartnerEasyShipContracts.API.Package { get }
            var packages: AmazonSellingPartnerEasyShipContracts.API.Packages { get }
        }
    }
}

extension AmazonSellingPartnerEasyShipContracts.API: HTTP.Interface {}
