public import Amazon_Selling_Partner_Action_Plans_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.ActionPlans.Path {
    public struct Plans: Sendable {
        package let contract: AmazonSellingPartnerActionPlansContracts.API
    }
}

extension Amazon.SellingPartner.ActionPlans.Path {
    public var plans: Amazon.SellingPartner.ActionPlans.Path.Plans { .init(contract: contract) }
}

extension Amazon.SellingPartner.ActionPlans.Path.Plans {
    public func list(
        statuses: Amazon.SellingPartner.ActionPlans.Joined<AmazonSellingPartnerActionPlansContracts.API.Plans.Request.ListQuery.Statuses>? = nil,
        planTemplateIds: Amazon.SellingPartner.ActionPlans.Joined<String>? = nil,
        actionItemIds: Amazon.SellingPartner.ActionPlans.Joined<String>? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        locale: String? = nil,
        includedData: Amazon.SellingPartner.ActionPlans.Joined<AmazonSellingPartnerActionPlansContracts.API.Plans.Request.ListQuery.IncludedData>? = nil
    ) async throws(Amazon.SellingPartner.ActionPlans.Failure) -> Amazon.SellingPartner.ActionPlans.ListActionPlansResponse {
        try await self.contract.plans.list(
            AmazonSellingPartnerActionPlansContracts.API.Plans.Request.ListQuery(
                statuses: statuses,
                planTemplateIds: planTemplateIds,
                actionItemIds: actionItemIds,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                pageSize: pageSize,
                pageToken: pageToken,
                locale: locale,
                includedData: includedData
            )
        ).body
    }

    public func create(
        planTemplateId: String,
        mode: String? = nil,
        locale: String? = nil,
        actionItem: Amazon.SellingPartner.ActionPlans.ActionItemResolutionReference? = nil,
        inputs: [String: Amazon.SellingPartner.ActionPlans.InputValue]? = nil
    ) async throws(Amazon.SellingPartner.ActionPlans.Failure) -> Amazon.SellingPartner.ActionPlans.GetActionPlanResponse {
        try await self.contract.plans.create(
            AmazonSellingPartnerActionPlansContracts.API.Plans.Request.CreateQuery(mode: mode, locale: locale),
            AmazonSellingPartnerActionPlansContracts.API.Plans.Request.Create(planTemplateId: planTemplateId, actionItem: actionItem, inputs: inputs)
        ).body
    }

    public func listReply(
        statuses: Amazon.SellingPartner.ActionPlans.Joined<AmazonSellingPartnerActionPlansContracts.API.Plans.Request.ListQuery.Statuses>? = nil,
        planTemplateIds: Amazon.SellingPartner.ActionPlans.Joined<String>? = nil,
        actionItemIds: Amazon.SellingPartner.ActionPlans.Joined<String>? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        locale: String? = nil,
        includedData: Amazon.SellingPartner.ActionPlans.Joined<AmazonSellingPartnerActionPlansContracts.API.Plans.Request.ListQuery.IncludedData>? = nil
    ) async throws(Amazon.SellingPartner.ActionPlans.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.ListHeaders, Amazon.SellingPartner.ActionPlans.ListActionPlansResponse>
    {
        try await self.contract.plans.list(
            AmazonSellingPartnerActionPlansContracts.API.Plans.Request.ListQuery(
                statuses: statuses,
                planTemplateIds: planTemplateIds,
                actionItemIds: actionItemIds,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                pageSize: pageSize,
                pageToken: pageToken,
                locale: locale,
                includedData: includedData
            )
        )
    }

    public func createReply(
        planTemplateId: String,
        mode: String? = nil,
        locale: String? = nil,
        actionItem: Amazon.SellingPartner.ActionPlans.ActionItemResolutionReference? = nil,
        inputs: [String: Amazon.SellingPartner.ActionPlans.InputValue]? = nil
    ) async throws(Amazon.SellingPartner.ActionPlans.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerActionPlansContracts.API.Plans.Reply.CreateHeaders, Amazon.SellingPartner.ActionPlans.GetActionPlanResponse>
    {
        try await self.contract.plans.create(
            AmazonSellingPartnerActionPlansContracts.API.Plans.Request.CreateQuery(mode: mode, locale: locale),
            AmazonSellingPartnerActionPlansContracts.API.Plans.Request.Create(planTemplateId: planTemplateId, actionItem: actionItem, inputs: inputs)
        )
    }
}
