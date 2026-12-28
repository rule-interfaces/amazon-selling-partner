public import Amazon_Selling_Partner_Action_Items_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.ActionItems.Path {
    public struct Item: Sendable {
        package let contract: AmazonSellingPartnerActionItemsContracts.API
        package let actionItemId: String
    }
}

extension Amazon.SellingPartner.ActionItems.Path {
    public func item(_ actionItemId: String) -> Amazon.SellingPartner.ActionItems.Path.Item { .init(contract: contract, actionItemId: actionItemId) }
}

extension Amazon.SellingPartner.ActionItems.Path.Item {
    public func get(
        locale: String? = nil,
        includedData: Amazon.SellingPartner.ActionItems.Joined<AmazonSellingPartnerActionItemsContracts.API.Items.Request.GetQuery.IncludedData>? = nil
    ) async throws(Amazon.SellingPartner.ActionItems.Failure) -> Amazon.SellingPartner.ActionItems.GetActionItemResponse {
        try await self.contract.items.get(actionItemId: self.actionItemId, AmazonSellingPartnerActionItemsContracts.API.Items.Request.GetQuery(locale: locale, includedData: includedData)).body
    }

    public func dismiss(
        reason: Amazon.SellingPartner.ActionItems.DismissalReason? = nil
    ) async throws(Amazon.SellingPartner.ActionItems.Failure) -> Amazon.SellingPartner.ActionItems.DismissActionItemResponse {
        try await self.contract.items.dismiss(actionItemId: self.actionItemId, AmazonSellingPartnerActionItemsContracts.API.Items.Request.Dismiss(reason: reason)).body
    }

    public func getReply(
        locale: String? = nil,
        includedData: Amazon.SellingPartner.ActionItems.Joined<AmazonSellingPartnerActionItemsContracts.API.Items.Request.GetQuery.IncludedData>? = nil
    ) async throws(Amazon.SellingPartner.ActionItems.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerActionItemsContracts.API.Items.Reply.GetHeaders, Amazon.SellingPartner.ActionItems.GetActionItemResponse>
    {
        try await self.contract.items.get(actionItemId: self.actionItemId, AmazonSellingPartnerActionItemsContracts.API.Items.Request.GetQuery(locale: locale, includedData: includedData))
    }

    public func dismissReply(
        reason: Amazon.SellingPartner.ActionItems.DismissalReason? = nil
    ) async throws(Amazon.SellingPartner.ActionItems.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerActionItemsContracts.API.Items.Reply.DismissHeaders, Amazon.SellingPartner.ActionItems.DismissActionItemResponse>
    {
        try await self.contract.items.dismiss(actionItemId: self.actionItemId, AmazonSellingPartnerActionItemsContracts.API.Items.Request.Dismiss(reason: reason))
    }
}
