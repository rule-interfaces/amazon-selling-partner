import Amazon_Selling_Partner_Reports
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Reports Tests` {}

extension `Amazon.Selling Partner.Reports Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("reports-api-model/reports_2021-06-30")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/reports/2021-06-30/reports"]["get"]["responses"]["200"],
                at: "GET /reports/2021-06-30/reports 200"
            ),
            as: Amazon.`Selling Partner`.Reports.GetReportsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/reports/2021-06-30/reports"]["post"]["responses"]["202"],
                at: "POST /reports/2021-06-30/reports 202"
            ),
            as: Amazon.`Selling Partner`.Reports.CreateReportResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/reports/2021-06-30/reports"]["post"]["responses"]["202"],
                at: "POST /reports/2021-06-30/reports 202"
            ),
            as: AmazonSellingPartnerReportsContracts.API.Reports.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/reports/2021-06-30/reports/{reportId}"]["get"]["responses"]["200"],
                at: "GET /reports/2021-06-30/reports/{reportId} 200"
            ),
            as: Amazon.`Selling Partner`.Reports.Report.self
        )
        count += Example.holds(
            Example.replies(
                paths["/reports/2021-06-30/schedules"]["get"]["responses"]["200"],
                at: "GET /reports/2021-06-30/schedules 200"
            ),
            as: Amazon.`Selling Partner`.Reports.ReportScheduleList.self
        )
        count += Example.holds(
            Example.replies(
                paths["/reports/2021-06-30/schedules"]["post"]["responses"]["201"],
                at: "POST /reports/2021-06-30/schedules 201"
            ),
            as: Amazon.`Selling Partner`.Reports.CreateReportScheduleResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/reports/2021-06-30/schedules"]["post"]["responses"]["201"],
                at: "POST /reports/2021-06-30/schedules 201"
            ),
            as: AmazonSellingPartnerReportsContracts.API.Schedules.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/reports/2021-06-30/schedules/{reportScheduleId}"]["get"]["responses"]["200"],
                at: "GET /reports/2021-06-30/schedules/{reportScheduleId} 200"
            ),
            as: Amazon.`Selling Partner`.Reports.ReportSchedule.self
        )
        count += Example.holds(
            Example.replies(
                paths["/reports/2021-06-30/documents/{reportDocumentId}"]["get"]["responses"]["200"],
                at: "GET /reports/2021-06-30/documents/{reportDocumentId} 200"
            ),
            as: Amazon.`Selling Partner`.Reports.ReportDocument.self
        )
        #expect(count == 28)
    }
}
