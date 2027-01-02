### Before the first call

Amazon asks for approval first: a developer profile with the roles you choose, and an application a seller or vendor authorizes. The client secret must be rotated before the deadline Amazon sets, or every call fails; `ApplicationManagement` has the call that asks for a new one.

### Signing in

`` Amazon.`Selling Partner`.client(in:for:by:as:over:wall:) `` of the product `Amazon Selling Partner HTTP Client` sends each call to the address of the region, or of its sandbox, with the access token, the date and the name of your application, which Amazon requires. The token comes from [amazon-login](https://github.com/rule-interfaces/amazon-login), which asks for a new one before the old one ends:

```swift
let login = Amazon.Login(in: .europe, as: identifier, secret: secret, over: network, wall: wall)
let seller = login.credential(refreshing: refresh)
let client = Amazon.`Selling Partner`.client(in: .europe, by: seller, as: try .init("Shop/1.0 (Language=Swift)"), over: network, wall: wall)
let orders = Amazon.`Selling Partner`.Orders.Path(Amazon.`Selling Partner`.Orders.API(over: client))
let order = try await orders.order("902-1845936-5435065").get()
```

- Calls that need no seller take `login.credential(for: scope)`: the destinations of Notifications and Tracking with `sellingpartnerapi::notifications` and the scope Amazon names for tracking, and the rotation of the client secret with `sellingpartnerapi::client_credential:rotation`.
- Calls that give personal data of a buyer take a restricted data token: `Tokens` makes one, and `` Amazon.`Selling Partner`.client(in:for:restricted:as:over:wall:) `` sends it in the place of the access token. By [Amazon's guide](https://developer-docs.amazon/sp-api/docs/tokens-api) these include Orders and Shipping of Vendor Direct Fulfillment, Easy Ship in bulk, Merchant Fulfillment and the documents of restricted reports. Orders 2026-01-01 needs none. A restricted token for the sandbox is made in production.

### Which version

Each description is a module and a namespace of its own, since many use the same names for different types. The plain name is the newest version here; an older one has its version behind its name.

| API | Current, by Amazon's guides | Also here |
|---|---|---|
| Catalog Items | `CatalogItems`, 2022-04-01 | `CatalogItemsV2020`, 2020-12-01 |
| Finances | `Finances`, 2024-06-19 | `FinancesV0` |
| Fulfillment Inbound | `FulfillmentInbound`, 2024-03-20 | `FulfillmentInboundV0`: its 6 calls have no newer one |
| Fulfillment Outbound | `FulfillmentOutbound`, 2026-07-04 | `FulfillmentOutboundV2020`, 2020-07-01 |
| Listings Items | `ListingsItems`, 2021-08-01 | `ListingsItemsV2020`, 2020-09-01 |
| Messaging | `Messaging`, 2026-04-20, and `MessagingV1` beside it: they hold different calls | |
| Orders | `Orders`, 2026-01-01 | `OrdersV0`: still needed for `updateShipmentStatus`, `regulatedInfo` and `confirmShipment` |
| Product Pricing | `ProductPricing`, 2022-05-01 | `ProductPricingV0`: 6 calls against 2 |
| Shipping | v2, which is left out | `Shipping`, v1: Amazon sends new users to v2 |
| Vendor Direct Fulfillment Orders and Shipping | `VendorDirectFulfillmentOrders` and `VendorDirectFulfillmentShipping`, 2021-12-28 | the same names with `V1` |
| Vendor Direct Fulfillment Transactions | not verified | `VendorDirectFulfillmentTransactions`, 2021-12-28, and `VendorDirectFulfillmentTransactionsV1` |

Nine calls are marked deprecated, with the day [Amazon removes them](https://developer-docs.amazon/sp-api/docs/sp-api-deprecations): six of `OrdersV0` on 27 March 2027, and three of `FinancesV0` on 27 August 2027.

### Calls that spend or move money

- `Shipping`: `purchaseShipment`, `shipment(_:).purchaseLabels`.
- `MerchantFulfillment`: `shipments.create`.
- `EasyShip`: `package.create`, `packages.bulk.create`.
- `FulfillmentOutbound`: `orders.create`; `FulfillmentOutboundV2020`: `fulfillmentOrders.create`. An order that was held is shipped by `update`.
- `FulfillmentInbound`: `placementOption(_:).confirm`, `transportationOptions.confirmation`, `contentUpdatePreview(_:).confirm`.
- `WarehousingAndDistribution`: `confirm` of an inbound, an outbound and a replenishment order.
- `VendorDirectFulfillmentShipping`: `shippingLabel(_:).create`, `shippingLabels.submit`; `VendorDirectFulfillmentShippingV1`: `shippingLabels.submit`.
- `Transfers`: `payouts.initiate`. `SellerWallet`: `transactions.create`, `transferSchedules.create`, `transferSchedules.update`.
- Prices and stock, where a wrong value sells at a loss: `ListingsItems`, `ListingsItemsV2020`, `Feeds`, `FBAInventory` and `ActionPlans`.

The list was made from the names and the words of the descriptions, not from Amazon's price lists.

### Money, limits and barcodes

An amount that Amazon sends as a number is a `JSON.Decimal`, read and sent digit for digit; one it sends as text stays that text.

Each call has a limit of its own, a number of requests a second with a burst. The call with `Reply` after its name gives it as `headers.xAmznRateLimitLimit`, and `` Amazon.`Selling Partner`.Failure.refused `` holds it too; Amazon does not always send it.

An identifier of a catalog item, an invoice line or a container stays the text Amazon sent. The product `Amazon Selling Partner GS1` reads it as a `gtin` where its type says EAN, GTIN, UPC, ISBN or JAN and its digits hold, and a container's as an `sscc`.

### Data Kiosk

Each dataset is a module of its own: `Amazon Selling Partner Data Kiosk Sales and Traffic`, `… Economics`, `… Seller Analytics` and `… Vendor Analytics`. `DataKiosk.Rows` holds the query, with the arguments written in it, and reads each line of the document Amazon makes from it into exactly the fields that were chosen:

```swift
let rows = try Amazon.`Selling Partner`.DataKiosk.Rows(of: Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Query.root) {
    $0.analytics {
        $0.salesAndTrafficByAsin(aggregateBy: .sku, endDate: end, marketplaceIds: [marketplace], startDate: start) {
            $0.sku
            $0.sales { $0.unitsOrdered }
        }
    }
}
let created = try await kiosk.queries.create(query: rows.query)
// Later, with the bytes of the document:
for (sku, units) in try rows.rows(document) { … }
```

A query asks one dataset, since the lines do not say which one they are of. Amazon takes at most 8,000 characters, without the spaces that are not needed, and keeps the document for the shortest `@resultRetention` among the fields; `Tests/Fixtures/graphql-dataKiosk<Dataset>.md` gives it for each field, with Amazon's own words.

### Writing the code again

`swift run --traits Generator "Amazon Selling Partner Generator" generate` writes the `Generated` folders again: one run for `Tests/Fixtures/profile.json` (the Sellers API) and one for each `Tests/Fixtures/profile-<name>.json`, each naming its description and keeping its names in `record.json` or `record-<name>.json`. `coverage --profile Tests/Fixtures/profile-<name>.json` lists what one of them is missing.
