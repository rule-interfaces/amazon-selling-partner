public import Amazon_Selling_Partner_Action_Plans_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.ActionPlans.Path {
    public struct Plan: Sendable {
        package let contract: AmazonSellingPartnerActionPlansContracts.API
        package let actionPlanId: String
    }
}

extension Amazon.SellingPartner.ActionPlans.Path {
    public func plan(_ actionPlanId: String) -> Amazon.SellingPartner.ActionPlans.Path.Plan { .init(contract: contract, actionPlanId: actionPlanId) }
}

extension Amazon.SellingPartner.ActionPlans.Path.Plan {
    public func get(
        locale: String? = nil,
        includedData: Amazon.SellingPartner.ActionPlans.Joined<String>? = nil
    ) async throws(Amazon.SellingPartner.ActionPlans.Failure) -> Amazon.SellingPartner.ActionPlans.GetActionPlanResponse {
        try await self.contract.plans.get(actionPlanId: self.actionPlanId, AmazonSellingPartnerActionPlansContracts.API.Plans.Request.GetQuery(locale: locale, includedData: includedData)).body
    }

    public func getReply(
        locale: String? = nil,
        includedData: Amazon.SellingPartner.ActionPlans.Joined<String>? = nil
    ) async throws(Amazon.SellingPartner.ActionPlans.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.GetHeaders, Amazon.SellingPartner.ActionPlans.GetActionPlanResponse>
    {
        try await self.contract.plans.get(actionPlanId: self.actionPlanId, AmazonSellingPartnerActionPlansContracts.API.Plans.Request.GetQuery(locale: locale, includedData: includedData))
    }
}
