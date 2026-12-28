public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerWarehousingAndDistributionContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var inboundOrders: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders { get }
            var inboundShipments: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments { get }
            var inboundEligibility: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility { get }
            var inventory: AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory { get }
            var outboundOrders: AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders { get }
            var replenishmentOrders: AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders { get }
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API: HTTP.Interface {}
