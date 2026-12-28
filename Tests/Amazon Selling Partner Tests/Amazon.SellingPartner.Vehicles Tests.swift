import Amazon_Selling_Partner_Vehicles
import JSON
import Testing

@Suite struct `Amazon.SellingPartner.Vehicles Tests` {}

extension `Amazon.SellingPartner.Vehicles Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("vehicles-api-model/vehicles_2024-11-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/catalog/2024-11-01/automotive/vehicles"]["get"]["responses"]["200"],
                at: "GET /catalog/2024-11-01/automotive/vehicles 200"
            ),
            as: Amazon.SellingPartner.Vehicles.VehiclesResponse.self
        )
        #expect(count == 2)
    }
}
