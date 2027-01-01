public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path {
    public struct ReplenishmentOrder: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
        package let orderId: String
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path {
    public func replenishmentOrder(_ orderId: String) -> Amazon.`Selling Partner`.WarehousingAndDistribution.Path.ReplenishmentOrder { .init(contract: contract, orderId: orderId) }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path.ReplenishmentOrder {
    public func get() async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure) -> Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrder {
        try await self.contract.replenishmentOrders.get(orderId: self.orderId).body
    }

    public func confirm() async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure) { _ = try await self.contract.replenishmentOrders.confirm(orderId: self.orderId) }

    public func getReply() async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.GetHeaders, Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrder>
    {
        try await self.contract.replenishmentOrders.get(orderId: self.orderId)
    }

    public func confirmReply() async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.ConfirmHeaders, HTTP.Reply.Nothing>
    {
        try await self.contract.replenishmentOrders.confirm(orderId: self.orderId)
    }
}
