public import Amazon_Selling_Partner_Action_Plans_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.ActionPlans.Path {
    public struct Plan: Sendable {
        package let contract: AmazonSellingPartnerActionPlansContracts.API
        package let actionPlanId: String
    }
}

extension Amazon.`Selling Partner`.ActionPlans.Path {
    public func plan(_ actionPlanId: String) -> Amazon.`Selling Partner`.ActionPlans.Path.Plan { .init(contract: contract, actionPlanId: actionPlanId) }
}

extension Amazon.`Selling Partner`.ActionPlans.Path.Plan {
    public func get(
        locale: String? = nil,
        includedData: Amazon.`Selling Partner`.ActionPlans.Joined<String>? = nil
    ) async throws(Amazon.`Selling Partner`.ActionPlans.Failure) -> Amazon.`Selling Partner`.ActionPlans.GetActionPlanResponse {
        try await self.contract.plans.get(actionPlanId: self.actionPlanId, AmazonSellingPartnerActionPlansContracts.API.Plans.Request.GetQuery(locale: locale, includedData: includedData)).body
    }

    public func getReply(
        locale: String? = nil,
        includedData: Amazon.`Selling Partner`.ActionPlans.Joined<String>? = nil
    ) async throws(Amazon.`Selling Partner`.ActionPlans.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.GetHeaders, Amazon.`Selling Partner`.ActionPlans.GetActionPlanResponse>
    {
        try await self.contract.plans.get(actionPlanId: self.actionPlanId, AmazonSellingPartnerActionPlansContracts.API.Plans.Request.GetQuery(locale: locale, includedData: includedData))
    }
}
