import Amazon_Selling_Partner_Product_Fees
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.ProductFees Tests` {}

extension `Amazon.Selling Partner.ProductFees Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("product-fees-api-model/productFeesV0")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/products/fees/v0/listings/{SellerSKU}/feesEstimate"]["post"]["responses"]["200"],
                at: "POST /products/fees/v0/listings/{SellerSKU}/feesEstimate 200"
            ),
            as: Amazon.`Selling Partner`.ProductFees.GetMyFeesEstimateResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/products/fees/v0/listings/{SellerSKU}/feesEstimate"]["post"]["responses"]["200"],
                at: "POST /products/fees/v0/listings/{SellerSKU}/feesEstimate 200"
            ),
            as: AmazonSellingPartnerProductFeesContracts.API.Listings.Request.FeesEstimate.self
        )
        count += Example.holds(
            Example.replies(
                paths["/products/fees/v0/items/{Asin}/feesEstimate"]["post"]["responses"]["200"],
                at: "POST /products/fees/v0/items/{Asin}/feesEstimate 200"
            ),
            as: Amazon.`Selling Partner`.ProductFees.GetMyFeesEstimateResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/products/fees/v0/items/{Asin}/feesEstimate"]["post"]["responses"]["200"],
                at: "POST /products/fees/v0/items/{Asin}/feesEstimate 200"
            ),
            as: AmazonSellingPartnerProductFeesContracts.API.Items.Request.FeesEstimate.self
        )
        count += Example.holds(
            Example.replies(
                paths["/products/fees/v0/feesEstimate"]["post"]["responses"]["200"],
                at: "POST /products/fees/v0/feesEstimate 200"
            ),
            as: [Amazon.`Selling Partner`.ProductFees.FeesEstimateResult].self
        )
        count += Example.holds(
            Example.requests(
                paths["/products/fees/v0/feesEstimate"]["post"]["responses"]["200"],
                at: "POST /products/fees/v0/feesEstimate 200"
            ),
            as: [Amazon.`Selling Partner`.ProductFees.FeesEstimateByIdRequest].self
        )
        #expect(count == 6)
    }
}
