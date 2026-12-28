public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerServicesContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var serviceJobs: AmazonSellingPartnerServicesContracts.API.ServiceJobs { get }
            var serviceResources: AmazonSellingPartnerServicesContracts.API.ServiceResources { get }
            var reservation: AmazonSellingPartnerServicesContracts.API.Reservation { get }
            var appointmentSlots: AmazonSellingPartnerServicesContracts.API.AppointmentSlots { get }
            var documents: AmazonSellingPartnerServicesContracts.API.Documents { get }
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API: HTTP.Interface {}
