public import Amazon_Selling_Partner_Data_Kiosk_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.DataKiosk.Path {
    public struct Query: Sendable {
        package let contract: AmazonSellingPartnerDataKioskContracts.API
        package let queryId: String
    }
}

extension Amazon.SellingPartner.DataKiosk.Path {
    public func query(_ queryId: String) -> Amazon.SellingPartner.DataKiosk.Path.Query { .init(contract: contract, queryId: queryId) }
}

extension Amazon.SellingPartner.DataKiosk.Path.Query {
    public func get() async throws(Amazon.SellingPartner.DataKiosk.Failure) -> Amazon.SellingPartner.DataKiosk.Query { try await self.contract.queries.get(queryId: self.queryId).body }

    public func cancel() async throws(Amazon.SellingPartner.DataKiosk.Failure) { _ = try await self.contract.queries.cancel(queryId: self.queryId) }

    public func getReply() async throws(Amazon.SellingPartner.DataKiosk.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.GetHeaders, Amazon.SellingPartner.DataKiosk.Query>
    {
        try await self.contract.queries.get(queryId: self.queryId)
    }

    public func cancelReply() async throws(Amazon.SellingPartner.DataKiosk.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.CancelHeaders, HTTP.Reply.Nothing> {
        try await self.contract.queries.cancel(queryId: self.queryId)
    }
}
