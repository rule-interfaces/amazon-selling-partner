import Amazon_Selling_Partner_Listings_Items
import Amazon_Selling_Partner_Orders
import Amazon_Selling_Partner_Test_Support
import Testing

@Suite struct `Amazon.SellingPartner.API.Laws Tests` {}

extension `Amazon.SellingPartner.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Amazon.SellingPartner.Orders.API.Call = .orders(.get(.init(orderId: "902-1845936-5435065", .init())))
        #expect(try Amazon.SellingPartner.Orders.API.Laws.reads(call))
    }

    @Test
    func `two APIs that each have an item are two types`() async throws {
        let api = Amazon.SellingPartner.ListingsItems.API(sending: { request in
            guard request.target.reference?.hasPrefix("/listings/2021-08-01/items/A2/SKU-1") == true else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: Array(#"{"sku":"SKU-1"}"#.utf8).map { .init(bitPattern: $0) })
        })
        let item = try await Amazon.SellingPartner.ListingsItems.Path(api).item("A2", "SKU-1").get(marketplaceIds: ["ATVPDKIKX0DER"])

        #expect(item.sku == "SKU-1")
    }
}
