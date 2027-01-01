import Amazon_Selling_Partner_Easy_Ship
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.EasyShip Tests` {}

extension `Amazon.Selling Partner.EasyShip Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("easy-ship-model/easyShip_2022-03-23")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/easyShip/2022-03-23/timeSlot"]["post"]["responses"]["200"],
                at: "POST /easyShip/2022-03-23/timeSlot 200"
            ),
            as: Amazon.`Selling Partner`.EasyShip.ListHandoverSlotsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/easyShip/2022-03-23/timeSlot"]["post"]["responses"]["200"],
                at: "POST /easyShip/2022-03-23/timeSlot 200"
            ),
            as: AmazonSellingPartnerEasyShipContracts.API.TimeSlot.Request.List.self
        )
        count += Example.holds(
            Example.replies(
                paths["/easyShip/2022-03-23/package"]["get"]["responses"]["200"],
                at: "GET /easyShip/2022-03-23/package 200"
            ),
            as: Amazon.`Selling Partner`.EasyShip.Package.self
        )
        count += Example.holds(
            Example.replies(
                paths["/easyShip/2022-03-23/package"]["post"]["responses"]["200"],
                at: "POST /easyShip/2022-03-23/package 200"
            ),
            as: Amazon.`Selling Partner`.EasyShip.Package.self
        )
        count += Example.holds(
            Example.requests(
                paths["/easyShip/2022-03-23/package"]["post"]["responses"]["200"],
                at: "POST /easyShip/2022-03-23/package 200"
            ),
            as: AmazonSellingPartnerEasyShipContracts.API.Package.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/easyShip/2022-03-23/package"]["patch"]["responses"]["200"],
                at: "PATCH /easyShip/2022-03-23/package 200"
            ),
            as: Amazon.`Selling Partner`.EasyShip.Packages.self
        )
        count += Example.holds(
            Example.requests(
                paths["/easyShip/2022-03-23/package"]["patch"]["responses"]["200"],
                at: "PATCH /easyShip/2022-03-23/package 200"
            ),
            as: AmazonSellingPartnerEasyShipContracts.API.Package.Request.Update.self
        )
        count += Example.holds(
            Example.replies(
                paths["/easyShip/2022-03-23/packages/bulk"]["post"]["responses"]["200"],
                at: "POST /easyShip/2022-03-23/packages/bulk 200"
            ),
            as: Amazon.`Selling Partner`.EasyShip.CreateScheduledPackagesResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/easyShip/2022-03-23/packages/bulk"]["post"]["responses"]["200"],
                at: "POST /easyShip/2022-03-23/packages/bulk 200"
            ),
            as: AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Request.Create.self
        )
        #expect(count == 6)
    }
}
