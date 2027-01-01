public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PackingGroups: PackingGroups.Interface, Sendable {
        public protocol Interface {
            var boxes: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes { get }
            var items: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Items { get }
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups: HTTP.Interface {}
