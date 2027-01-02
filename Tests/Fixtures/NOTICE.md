# Notice

The 67 files in `models` are Amazon's descriptions of its Selling Partner API, copied from
https://github.com/amzn/selling-partner-api-models on `main`, where they stand under the same folders and names. They are
unchanged. The weekly update (`.github/workflows/update.yml`) copies these files again, from the addresses in
`source.json`, so the history of each file says when its copy was made. A file that Amazon adds is not taken by itself.
The update stops when `LICENSE` or `NOTICE` changes there, and a test fails when a description names another licence.

That repository is under the Apache License, Version 2.0, and each of these files names that licence in `info.license`.
Its text stands in `LICENSE`, and the repository's notice in `NOTICE`:

> Copyright Amazon.com, Inc. or its affiliates. All Rights Reserved.

## Schema files

The files in `schemas` are Amazon's JSON Schema files of the contents of notifications, reports and listings feeds, and its
two example feeds, copied from the folder `schemas` of the same repository, under the same names, unchanged. They name no
licence of their own; the repository's applies.

Two examples in the report schemas spell keys differently from their own schema (`prefulfillmentCancelRate`,
`documentRequest`, `warningState`, `browerPageViews`); the types follow the schema, and `Example+other.swift` names both.
Where an example lacks a property its schema requires, or sends another word than the one listed, a profile states it.

The four files in `schemas/data-kiosk` are Amazon's GraphQL schemas of the datasets of Data Kiosk, from the same place,
unchanged. The words of each stand in `graphql-dataKiosk<Dataset>.md`, which the generator writes.

## Not copied

- Five files name the Amazon Software License, which limits use to Amazon's services and is not an open licence:
  `shippingV2` (20 operations), `externalFulfillmentShipments_2024-09-11` (12), `externalFulfillmentReturns_2024-09-11`
  (2), `externalFulfillmentInventory_2024-09-11` (1) and `externalFulfillmentLocation_2026-07-30` (1).
- `catalogItemsV0` (1 operation): Amazon removed that operation on 26 August 2026.

## Corrections

The generator reads the descriptions with the corrections of the profiles in `profiles`. No description is changed.

| Correction | Source |
|---|---|
| `x-amzn-RateLimit-Limit` is a decimal number, kept with its text | the descriptions: "Your rate limit (requests per second) for this operation" |
| amounts of money, tax rates and Amazon's `BigDecimal` are decimal numbers, kept digit for digit | their descriptions in the files |
| numbers that count or name something are whole: `slotDuration` and `contentLength` of Services, the days of a vendor's payment terms, the year and month of a vehicle, a page's size, an appointment's id and five quantities | their descriptions, and the formats `int32` and `int64` |
| a list of `items` given as one schema, with further items allowed, is a list of that schema: nine lists of two notifications | `B2bAnyOfferChangedNotification.json`, `PricingHealthNotification.json` |
| the numbers of report and notification contents are decimal numbers, kept digit for digit | amounts of money and ratios |
| a `Float` of a Data Kiosk dataset is a decimal number, kept digit for digit; a `Long` is an `Int64` and a `Date` a date | amounts of money and ratios; the names of the scalars, which the schemas do not describe |
| six operations of Orders v0 are marked as removed on 27 March 2027 | https://developer-docs.amazon/sp-api/docs/sp-api-deprecations |
| three operations of Finances v0 are marked as removed on 27 August 2027 | the same page |
| a reply may lack what Amazon's own example replies lack: `purchaseOrderState`, `items` and `purchaseOrderStateChangedDate` of a vendor order; `transactionType` and `transactionDate` of a vendor shipment; `isCODCapable` and `marketplaceId` of a fulfillment preview, `marketplaceId` of a fulfillment order, `state` and `country` of a tracked address (2020-07-01); `AreCasesRequired` (Fulfillment Inbound v0); `condition` of an offer (Product Pricing 2022-05-01); the currency and language of a marketplace (Sellers); `name` of a supply source's address; `self` of a solicitation's links | the examples and sandbox replies in the same files |
| the addresses of a shipment that Shipping v1 gives back may be empty | the same |
| a property that a reply always holds and for which one word is listed is a plain text, so that a second word leaves the reply readable: seventeen in fourteen files, such as `throughputUnit` | `supplySources_2020-07-01.json` lists `Order` and its sandbox sends `ORDER` |

A test reads and writes every example of a successful reply and every request body in the files. Twenty-three of the 668
do not follow their own description, such as a request with parts left out or a reply shown without the `payload` around
it; `Example+other.swift` names each.
