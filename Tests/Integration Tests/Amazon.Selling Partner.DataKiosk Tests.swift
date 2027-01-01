import Amazon_Selling_Partner_Data_Kiosk
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.DataKiosk Tests` {}

extension `Amazon.Selling Partner.DataKiosk Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("data-kiosk-api-model/dataKiosk_2023-11-15")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/dataKiosk/2023-11-15/queries"]["get"]["responses"]["200"],
                at: "GET /dataKiosk/2023-11-15/queries 200"
            ),
            as: Amazon.`Selling Partner`.DataKiosk.GetQueriesResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/dataKiosk/2023-11-15/queries"]["post"]["responses"]["202"],
                at: "POST /dataKiosk/2023-11-15/queries 202"
            ),
            as: Amazon.`Selling Partner`.DataKiosk.CreateQueryResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/dataKiosk/2023-11-15/queries"]["post"]["responses"]["202"],
                at: "POST /dataKiosk/2023-11-15/queries 202"
            ),
            as: AmazonSellingPartnerDataKioskContracts.API.Queries.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/dataKiosk/2023-11-15/queries/{queryId}"]["get"]["responses"]["200"],
                at: "GET /dataKiosk/2023-11-15/queries/{queryId} 200"
            ),
            as: Amazon.`Selling Partner`.DataKiosk.Query.self
        )
        count += Example.holds(
            Example.replies(
                paths["/dataKiosk/2023-11-15/documents/{documentId}"]["get"]["responses"]["200"],
                at: "GET /dataKiosk/2023-11-15/documents/{documentId} 200"
            ),
            as: Amazon.`Selling Partner`.DataKiosk.GetDocumentResponse.self
        )
        #expect(count == 6)
    }
}
