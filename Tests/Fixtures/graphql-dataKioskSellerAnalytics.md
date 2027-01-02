# Amazon.`Selling Partner`.DataKiosk.SellerAnalytics over GraphQL

Written by the generator from the vendor's schema. The descriptions and the directives are the vendor's.

## Directives

- `@supportedAccountTypes`. A directive which is used to specify which account types are supported for a given operation and must be applied at the operation level.
  - `types`: `[AmazonAccountTypes!]`. A list of Amazon account types to support.
- `@domainResolver`. A directive which is used to specify which sdp instance type executes the operations associated with the schema it is configured for.
  - `sdpInstanceType`: `String!`. The sdp instance type that will execute the GraphQL resolvers.
- `@paamRights`. A directive which is used to enforce PAAM rights.
  - `require`: `[String!]!`. A list of PAAM rights that Data Kiosk authorizes merchant account requests against. Requesters must have at least one right from the list to be authorized for the associated field/query.
  - `interest`: `[String!]`. An optional list of PAAM rights that Data Kiosk will not authorize against, but should be included in the PAAM TA token. These rights are meant to be evaluated by the dataset owners for business logic or data redaction.
- `@paamUnionTypeRights`. A directive which is used to enforce PAAM rights on union member types. When querying a union type, these rights prevent callers from getting union member types they are not authorized to access.
  - `memberTypes`: `[TypeRights!]!`. A list of TypeRights objects, each containing a union member type and the PAAM rights necessary to access it.
- `@supplementalRights`. A directive which is used to enforce supplemental rights.
  - `require`: `[String!]!`. A list of supplemental rights that Data Kiosk authorizes non-merchant account requests against. Requesters must have at least one right from the list to be authorized for the associated field/query.
- `@supplementalUnionTypeRights`. A directive which is used to enforce supplemental rights on union member types. When querying a union type, these rights prevent callers from getting union member types they are not authorized to access.
  - `memberTypes`: `[TypeRights!]!`. A list of TypeRights objects, each containing a union member type and the supplemental rights necessary to access it.
- `@resultRetention`. This directive specifies the retention duration of a query containing a particular field. When a query contains multiple fields with different retentions, the shortest (minimum) retention is applied to the query. The retention of a query's resulting documents always matches the retention of the query.
  - `duration`: `String!`. An ISO 8601 duration.
- `@supportedConverters`. Declares the converters that consumers are allowed to request for this operation, identified by SDP instance type. When a query requests a converter via `@convert(withSdpInstanceType: ...)`, Data Kiosk permits the request only if that SDP instance type is listed here; any converter not declared is rejected at request ingestion. Applies per operation (query field), not per domain — place it on the query operation field.
  - `sdpInstanceTypes`: `[String!]!`. The SDP instance types (e.g. `amzn1.sdp.1.type.1.fbmsConverter`) of the converters allowed for this operation. A converter transforms the JSONL output of the operation's domain document processor into another format (for example, CSV). Must list at least one type, with no duplicates.
- `@domainGroupBy`. A directive which indicates that selecting this field will automatically group query results by its unique values.

## Types

### `AccountHealth`

A type.

Account Health metric group. A null value for a given metric means that this metric is not yet available.

- `accountHealthOrderCount`: `IntWithBenchmarking`. Total number of orders placed by customers within a specified time frame, applies to both seller-fulfilled and amazon-fulfilled orders. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthNegativeFeedbackOrderCount`: `IntWithBenchmarking`. Total number of orders that received negative feedback within a specific time period, applies to both seller-fulfilled and amazon-fulfilled orders. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthAtozClaimOrderCount`: `IntWithBenchmarking`. Total number of orders with an A-to-z Guarantee claim that was not denied, applies to seller-fulfilled orders only. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthChargebackClaimOrderCount`: `IntWithBenchmarking`. Total number of orders that resulted in a credit card chargeback, applies to both seller-fulfilled and amazon-fulfilled orders. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthLateShipmentOrderCount`: `IntWithBenchmarking`. Number of seller-fulfilled orders where shipping confirmation was completed after the expected ship date. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthPreFulfillmentCancelOrderCount`: `IntWithBenchmarking`. Number of seller-fulfilled orders cancelled by sellers. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthValidTrackingDefectPackageCount`: `IntWithBenchmarking`. Number of defective shipments due to missing valid tracking information, applies to seller-fulfilled orders only. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthPackageCount`: `IntWithBenchmarking`. Number of seller-fulfilled shipments within a specific time period. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthPackageUnits`: `IntWithBenchmarking`. Number of units in seller-fulfilled shipments within a specific time period. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthOnTimeDeliveryDefectPackageUnits`: `IntWithBenchmarking`. Number of units in seller-fulfilled packages that were not delivered on time. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthOnTimeDeliveryDefectPackageCount`: `IntWithBenchmarking`. Number of seller-fulfilled packages that were not delivered on time. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthOrderDefectRate`: `FloatWithBenchmarking`. Percentage of orders with defects (negative feedback, A-to-z claims not denied, or chargebacks). Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthNegativeFeedbackRate`: `FloatWithBenchmarking`. Ratio of orders receiving negative feedback to total orders. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthAtozGuaranteeClaimRate`: `FloatWithBenchmarking`. Ratio of orders with A-to-z Guarantee claims to total orders. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthChargebackClaimRate`: `FloatWithBenchmarking`. Ratio of orders with chargeback claims to total orders. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthLateShipmentRate`: `FloatWithBenchmarking`. Percentage of total orders with late ship confirmation. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthPreFulfillmentCancelRate`: `FloatWithBenchmarking`. Percentage of seller-cancelled orders during a given period. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthValidTrackingRate`: `FloatWithBenchmarking`. Percentage of packages with valid tracking over total packages shipped. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthOnTimeDeliveryRate`: `FloatWithBenchmarking`. Percentage of seller-fulfilled items delivered by the 'Deliver by' date. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthRatingScore`: `IntWithBenchmarking`. 0-1,000 point scale indicating account suspension risk based on compliance with Amazon's selling policies. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `accountHealthTotalOrderDefects`: `IntWithBenchmarking`. Total number of order defects identified by Account Health Dashboard (a tool in Seller Central that tracks a seller's compliance with Amazon's selling policies and performance metrics) within a specified time period. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `regionResolvedDefectsUnitT120Days`: `IntWithBenchmarking`. Number of regional product defect units that were resolved over the past 120 days. This is snapshot data that reflects the current state at query time. When querying with daily or weekly granularity, the same latest value is returned for each time period. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `regionIncorrectLabelDefectRateT120Days`: `FloatWithBenchmarking`. Regional defect rate for products with incorrect labeling over the past 120 days (snapshot data, always returns latest value). Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `regionLabelMissingDefectRateT120Days`: `FloatWithBenchmarking`. Regional defect rate for products with missing labels over the past 120 days (snapshot data, always returns latest value). Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `regionInaccurateProductDefectRateT120Days`: `FloatWithBenchmarking`. Regional defect rate for products with inaccurate product information over the past 120 days (snapshot data, always returns latest value). Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `regionUnexpectedProductDefectRateT120Days`: `FloatWithBenchmarking`. Regional defect rate for unexpected product issues over the past 120 days (snapshot data, always returns latest value). Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `regionOtherDefectsProductRelatedDefectRateT120Days`: `FloatWithBenchmarking`. Regional defect rate for other product-related defects not covered by specific categories over the past 120 days (snapshot data, always returns latest value). Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `regionDistinctCountDefectTypeT120Days`: `IntWithBenchmarking`. Count of distinct defect types identified in the region over the past 120 days (snapshot data, always returns latest value). Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.

### `AmazonAccountTypes`

An enumeration.

The supported account types available for DataKiosk.

- `MERCHANT`. Maps to MerchantAccountId.class
- `PARTNER_ACCOUNT`. Maps to PartnerAccountId.class
- `VENDOR_GROUP`. Maps to VendorGroupId.class

### `Amount`

A type.

Monetary amount with the corresponding currency code.

- `amount`: `Float!`. The amount.
- `currencyCode`: `String!`. Currency code of the amount in ISO 4217 format.

### `AmountWithBenchmarking`

A type.

Monetary amount with the corresponding currency code and time range benchmarking.

- `amount`: `Amount!`. The monetary amount and its currency code, in ISO 4217 format.
- `timeRangeBenchmarking`: `TimeRangeBenchmarking`. Relevant benchmarking comparison.

### `Analytics`

A type.

Root type for Seller Analytics queries version 2025_03_31.

- `sellerAnalyticsView`: `[SellerAnalyticsView]`. A query to retrieve cross-domain seller analytics data for the seller's account, aggregated by provided GroupByAttributes. Directive: `@supportedAccountTypes(types: [MERCHANT])`.
  - `startDate`: `Date!`. The start date of the seller analytics data to retrieve. The start date must be no more than two years ago.
  - `endDate`: `Date!`. The end date of the seller analytics data to retrieve.
  - `aggregateBy`: `DateGranularity!`. Determines how the data is aggregated. For example: daily, weekly, or monthly.
  - `currencyCode`: `String`. Currency code for all monetary amounts in ISO 4217 format. If not provided, amounts are returned in USD.
  - `marketplaceId`: `[String!]!`. The marketplace identifiers to retrieve cross-domain seller analytics.

### `CountMetrics`

A type.

Delivery speed-related count metrics for search performance.
Captures customer interactions (impressions, clicks, cart adds, purchases) filtered by shipping speed availability.

- `shippingClick`: `IntWithBenchmarking`. Number of clicks where the specified delivery speed option was available. Directive: `@resultRetention(duration: "P30D")`.
- `shippingCartAdd`: `IntWithBenchmarking`. Number of cart additions where the specified delivery speed option was available. Directive: `@resultRetention(duration: "P30D")`.
- `shippingPurchase`: `IntWithBenchmarking`. Number of purchases where the specified delivery speed option was available. Directive: `@resultRetention(duration: "P30D")`.
- `shippingImpression`: `IntWithBenchmarking`. Number of impressions where the specified delivery speed option was available. Directive: `@resultRetention(duration: "P30D")`.

### `Date`

A scalar.

RFC-3339 compliant Full Date Scalar. Example: "2023-11-15".

### `DateGranularity`

An enumeration.

Date granularity used in aggregation.

- `DAY`. Metrics are aggregated by day.
- `WEEK`. Metrics are aggregated by week.
- `MONTH`. Metrics are aggregated by month.

### `Defects`

A type.

Defects metric group for return-defect analytics. A null value for a given
metric means that this metric is not yet available.

- `topics`: `[ReturnDefectTopicMetrics]`. Return-defect metrics grouped by defect topic. Returns an array of metrics per unique return-defect topic within the current grouping context.
- `totalDefectFrequency`: `IntWithBenchmarking`. Total frequency of return defects across all topics for the product (trailing six months). Not supported under totals. Directive: `@resultRetention(duration: "P30D")`.

### `FloatWithBenchmarking`

A type.

A custom type which supports time range benchmarking for native Float types.

- `value`: `Float!`
- `timeRangeBenchmarking`: `TimeRangeBenchmarking`

### `GroupByAttributes`

A type.

Group by attributes, essentially catalog attributes, some of which can be null, for example, group by brand.

- `asin`: `String`. Amazon Standard Identification Number, used to uniquely identify products in Amazon's catalog. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `productTitle`: `String`. Product name. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `msku`: `String`. Merchant Level Stock Keeping Unit. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `brand`: `String`. Brand name. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `brandCode`: `String`. Amazon brand code for the owning brand. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `parentAsin`: `String`. Products with variations (size, color, etc.) have a Parent ASIN and Child ASINs. The Parent ASIN represents the generic overall product (non-purchasable). Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `fulfilmentChannel`: `String`. The fulfillment channel for the product, indicating whether it is fulfilled by Amazon (FBA) or by the seller (FBM). Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `productGroup`: `String`. The product group which describes the business group, as defined by the Amazon catalog, for example, PC, Wireless, Major Appliances. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `marketplaceId`: `String`. The marketplace identifier for the associated metrics. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `encryptedMerchantCustomerId`: `String`. Masked version of internal merchant identifier using encryption algorithm. Directive: `@paamRights(require: ["analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.

### `IntWithBenchmarking`

A type.

A custom type which supports time range benchmarking for native Int types.

- `value`: `Int!`
- `timeRangeBenchmarking`: `TimeRangeBenchmarking`

### `Lending`

A type.

Lending metric group. A null value for a given metric means that this metric is not yet available.

- `disbursements`: `AmountWithBenchmarking`. Total monetary amount disbursed to the seller from Amazon for sales and other transactions. Directive: `@resultRetention(duration: "P30D")`.
- `totalBalanceByStandardOrders`: `AmountWithBenchmarking`. Total balance amount generated from standard order transactions. Directive: `@resultRetention(duration: "P30D")`.
- `refundsOrderCount`: `IntWithBenchmarking`. Total number of orders that resulted in refunds within a specified time period. Directive: `@resultRetention(duration: "P30D")`.
- `feedbackOrderCount`: `IntWithBenchmarking`. Total number of orders that received customer feedback within a specified time period. Directive: `@resultRetention(duration: "P30D")`.
- `primaryProductCategory`: `String`. Product category where seller achieved highest percentage of sales over past 12 months. Directive: `@resultRetention(duration: "P30D")`.
- `primaryProductCategoryNetGMS`: `AmountWithBenchmarking`. Total Gross Merchandise Sales generated in seller's main product category as of current day. Directive: `@resultRetention(duration: "P30D")`.
- `totalFbaInventoryValue`: `AmountWithBenchmarking`. Total worth of seller's inventory stored in FBA warehouses based on 15-day average selling price. Directive: `@resultRetention(duration: "P30D")`.

### `Long`

A scalar.

A Scalar for the primitive long type.

### `PriceAndCountMetrics`

A type.

Common price and count metrics shared by query and catalog search metrics.
Groups impressions, clicks, cart adds, and purchases with their associated prices.

- `impressionsWithPrice`: `UnitsWithValueAndBenchmarking`. Number of times the product appeared in search results, with price at time of impression.
- `clicksWithPrice`: `UnitsWithValueAndBenchmarking`. Number of clicks from search results, with price at time of click.
- `cartAddsWithPrice`: `UnitsWithValueAndBenchmarking`. Number of times added to cart from search results, with price at time of add.
- `purchasesWithPrice`: `UnitsWithValueAndBenchmarking`. Number of purchases from search results, with price at time of purchase.
- `sameDayMetrics`: `CountMetrics`. Search performance metrics for products with same-day delivery option available.
- `oneDayMetrics`: `CountMetrics`. Search performance metrics for products with one-day delivery option available.
- `twoDayMetrics`: `CountMetrics`. Search performance metrics for products with two-day delivery option available.

### `Promotion`

A type.

- `promotionConversionRate`: `FloatWithBenchmarking`. Promotion conversion rate refers to the percentage of units purchased (net of cancellations) for a product with an active promotion. It's calculated as the number of units sold, minus any cancelled orders, divided by the number of details page views for that promotion. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `promotionGlanceViewCnt`: `IntWithBenchmarking`. This attribute gives the total count of glance views of the Promotion applicable ASINS for that reporting period. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `promotionOrderedUnitsWithRevenue`: `UnitsWithValueAndBenchmarking`. Promotion Ordered Units refers to the total number of units ordered for products that have an active promotion, with adjustments made for order cancellations and coupon orders. It is calculated as the count of net ordered units where promotion is active (number of units are set to zero if the order is canceled and to one for coupon orders). Promotion ordered revenue is the total money earned from selling products that were part of a promotional offer. It includes the selling prices, shipping fees, taxes, and gift wrap charges, and subtracts the cost of any returned or refunded items. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`.
- `promotionOrderedPrice`: `AmountWithBenchmarking`. Promotion price is the final selling price of an item after any promotions have been applied. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `promotionDiscountPct`: `FloatWithBenchmarking`. Promotion discount % refers to the percentage discount that's applied to a product's price as part of a promotional offer. It's calculated as the promotion's discount amount divided by the current price. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `promotionDiscountAmt`: `AmountWithBenchmarking`. The difference between the price without the promotion (the Amazon landed price) and the price after the promotion is applied to an item. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `promotionStartDate`: `Date`. Promotion start date refers to the date and time, in the local time zone for a store, when a promotion becomes active. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `promotionEndDate`: `Date`. Promotion end date refers to the date and time, in the local time zone for a store, when a promotion becomes inactive in that store. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `promotionAsinStateType`: `String`. Promotion ASIN state type refers to the current status or availability of a promoted product on Amazon. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `promotionType`: `String`. Identifies the type of the promotion for ASIN level data. Example values are Best Deal, Deal of the Day, Lightning Deal, Sales Discount. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `promotionStatus`: `String`. Promotion status indicates if a promotion is approved, pending or rejected. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `dealOurPrice`: `AmountWithBenchmarking`. Price before cart based promotions such as Lightning Deals, POS promotions and Coupons. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `dealId`: `String`. Deal identifier. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `dealTitle`: `String`. The title of the promotion. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.

### `Query`

A type.

A root type for queries

Directive: `@domainResolver(sdpInstanceType: "amzn1.sdp.1.type.1.DataKiosk.Domain.Analytics_SellerAnalytics_2025_03_31")`.

- `analytics_sellerAnalytics_2025_03_31`: `Analytics_sellerAnalytics_2025_03_31`. API is versioned.

### `ReturnDefectTopicMetrics`

A type.

Return-defect metrics at the individual defect-topic level.

- `returnDefectTopic`: `String`. Return-defect topic categorizing customer-reported product defects. This field automatically groups results when selected, showing metrics per unique defect topic. Not supported under totals. Directive: `@resultRetention(duration: "P30D")`. Directive: `@domainGroupBy`.
- `returnDefectFrequency`: `IntWithBenchmarking`. Number of return defects reported for this defect topic (trailing six months). Not supported under totals. Directive: `@resultRetention(duration: "P30D")`.
- `returnDefectContribution`: `FloatWithBenchmarking`. Fraction (between 0 and 1) of the product's total return defects attributed to this defect topic. Not supported under totals. Directive: `@resultRetention(duration: "P30D")`.
- `returnDefectRecommendations`: `String`. Recommended actions to address the return defects associated with this topic. Not supported under totals. Directive: `@resultRetention(duration: "P30D")`.

### `Returns`

A type.

Returns metric group. A null value for a given metric means that this metric is not yet available.

- `returnedUnits`: `IntWithBenchmarking`. Number of units returned by customers with a resolution (refund or replacement), including returnless refunds, mapped to the day each unit was shipped. Return data is computed with a delay of about 45 days, so the most recent ~45 days may be empty or incomplete. Directive: `@resultRetention(duration: "P30D")`.
- `totalRefundAmount`: `AmountWithBenchmarking`. Total amount refunded to customers in the selected time period, including all refunds, in the currency specified by the currencyCode argument (USD if not provided). Refund data is computed with a delay of about 45 days, so the most recent ~45 days may be empty or incomplete. Directive: `@resultRetention(duration: "P30D")`.
- `returnedRate`: `FloatWithBenchmarking`. Rate of returned units relative to shipped units for the selected time period, as a fraction between 0 and 1 (returned units / shipped units). Return data is computed with a delay of about 45 days, so the rate may appear low for recent dates. Not supported under totals. Directive: `@resultRetention(duration: "P30D")`.

### `Reviews`

A type.

Reviews metric group. A null value for a given metric means that this metric is not yet available.

- `lowRatingReviewCount`: `IntWithBenchmarking`. Number of low-rating customer reviews (critical reviews) received for the product in the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `totalReviewCount`: `IntWithBenchmarking`. Total number of customer reviews received for the product in the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `criticalReviewRate`: `FloatWithBenchmarking`. Fraction (between 0 and 1) of customer reviews that are low-rating (critical), calculated as lowRatingReviewCount divided by totalReviewCount. Not supported under totals. Directive: `@resultRetention(duration: "P30D")`.
- `displayRating`: `FloatWithBenchmarking`. Rounded star rating shown on the product detail page (1-5). Reflects the overall rating state as of the requested date, not activity within the period. Null when the product has no ratings yet. Not supported under totals. Directive: `@resultRetention(duration: "P30D")`.
- `rawRating`: `FloatWithBenchmarking`. Unrounded average star rating for the product (1-5). Reflects the overall rating state as of the requested date, not activity within the period. Null when the product has no ratings yet. Not supported under totals. Directive: `@resultRetention(duration: "P30D")`.
- `totalRatingCount`: `IntWithBenchmarking`. Total number of verified buyer reviews contributing to the product's star rating, as of the requested date. Differs from totalReviewCount, which counts reviews received in the selected time period. Not supported under totals. Directive: `@resultRetention(duration: "P30D")`.

### `Sales`

A type.

Sales metric group. A null value for a given metric means that this metric is not yet available.

- `averageSellingPrice`: `AmountWithBenchmarking`. The average price per unit in the selected time period, calculated by dividing net orderedProductSales by net unitsOrdered (both adjusted for cancellations). Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `averageSellingPriceB2B`: `AmountWithBenchmarking`. The average price of the units sold to Amazon Business customers, calculated by dividing the orderedProductSalesB2B by unitsOrderedB2B for the selected time period. Note: This field is only populated if you are a B2B seller on Amazon. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `orderedProductSales`: `AmountWithBenchmarking`. The amount of ordered product sales, calculated by multiplying the price of products and the number of units sold for the selected time period. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `orderedProductSalesB2B`: `AmountWithBenchmarking`. The amount of ordered product sales to Amazon Business customers, calculated by multiplying the price of products and the number of units sold for the selected time period. Note: This field is only populated if you are a B2B seller on Amazon. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `ordersShippedWithRevenue`: `UnitsWithValueAndBenchmarking`. The number of orders shipped in the selected time period as well as revenue generated. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`.
- `unitsOrdered`: `IntWithBenchmarking`. The number of units ordered. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `unitsShipped`: `IntWithBenchmarking`. The number of units shipped in the selected time period. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `unitsShippedB2B`: `IntWithBenchmarking`. The number of units ordered by Amazon Business customers. Note: This field is only populated if you are a B2B seller on Amazon. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `orderGMS`: `AmountWithBenchmarking`. Total monetary value of all orders after promotions and discounts, excluding canceled orders. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.

### `Search`

A type.

Search metric group for search-related analytics.

- `query`: `[SearchQueryMetrics]`. Query-level search metrics grouped by search keywords. Returns an array of metrics per unique keyword within the current grouping context.
- `catalog`: `SearchCatalogMetrics`. Catalog-level search metrics aggregated across all keywords.

### `SearchCatalogMetrics`

A type.

Search metrics at the catalog/ASIN level, aggregated across all keywords.

- `priceAndCountMetrics`: `PriceAndCountMetrics`. Core search metrics including impressions, clicks, cart adds, and purchases with price data.
- `clickRate`: `FloatWithBenchmarking`. Percentage of impressions that resulted in a click. Directive: `@resultRetention(duration: "P30D")`.
- `conversionRate`: `FloatWithBenchmarking`. Percentage of impressions that resulted in a purchase. Directive: `@resultRetention(duration: "P30D")`.
- `trafficSales`: `AmountWithBenchmarking`. Total revenue generated from purchases attributed to search traffic. Directive: `@resultRetention(duration: "P30D")`.

### `SearchQueryMetrics`

A type.

Search metrics at the query/keyword level.

- `queryKeyword`: `String`. Search query keyword entered by customers. This field automatically groups results when selected, showing metrics per unique keyword. Directive: `@resultRetention(duration: "P30D")`. Directive: `@domainGroupBy`.
- `priceAndCountMetrics`: `PriceAndCountMetrics`. Core search metrics including impressions, clicks, cart adds, and purchases with price data.

### `SellerAnalyticsView`

A type.

The SellerAnalyticsView retrieves aggregated cross-domain seller analytics data based
on specified GroupByAttributes for the seller's account.

- `startDate`: `Date!`. Start date of the time period. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `endDate`: `Date!`. End date of the time period. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `totals`: `SellerAnalyticsViewMetrics!`. Totals (aggregate across all of the seller catalog) for the given time period.
- `metrics`: `[SellerAnalyticsViewGroupedBy]!`. Metrics for the given time period, grouped by, for example, ASIN/SKU.
- `sellerAttributes`: `SellerAttributes`. Seller Attributes for the account. These are static attributes that don't change per metric or groupBy. Directive: `@paamRights(require: ["analytics_sales_and_lending_view"])`.

### `SellerAnalyticsViewGroupedBy`

A type.

SellerAnalytics view metrics grouped by the selected "group by" attributes, for example, brand, ASIN.

- `groupByKey`: `GroupByAttributes!`. Group by attributes, for example, brand, ASIN.
- `metrics`: `SellerAnalyticsViewMetrics!`. Metrics for the given time period, grouped by the attributes selected in the groupByKey.

### `SellerAnalyticsViewMetrics`

A type.

Metrics broken down by metric groups, for example, Sales, Traffic, Promotion, AccountHealth, Lending, Search.

- `sales`: `Sales`. Sales metric group.
- `traffic`: `Traffic`. Traffic metric group.
- `promotion`: `Promotion`. Promotion metric group.
- `accountHealth`: `AccountHealth`. Account Health metric group.
- `lending`: `Lending`. Lending metric group. Directive: `@paamRights(require: ["analytics_sales_and_lending_view"])`.
- `search`: `Search`. Search metric group. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`.
- `reviews`: `Reviews`. Reviews metric group. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`.
- `defects`: `Defects`. Defects metric group. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`.
- `returns`: `Returns`. Returns metric group. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`.

### `SellerAttributes`

A type.

Seller-level attributes for the account. These are static and do not vary by
metric or groupBy. A null value means the attribute is not yet available.

- `sellerStoreURL`: `String`. Web address of a merchant's online storefront on Amazon displaying all their listed ASINs. Directive: `@resultRetention(duration: "P30D")`.
- `isFBARegistered`: `String`. Binary flag indicating whether seller is registered for Amazon's FBA program. Directive: `@resultRetention(duration: "P30D")`.
- `isBrandOwner`: `String`. Binary flag indicating whether the seller is registered as a brand owner in Amazon's Brand Registry. Directive: `@resultRetention(duration: "P30D")`.
- `sellerFraudStatus`: `String`. Fraud status of a merchant with default value of NormalStatus. Directive: `@resultRetention(duration: "P30D")`.
- `sellerTenure`: `IntWithBenchmarking`. Length of time a seller has been active on the Amazon marketplace, typically measured in days or months. Directive: `@resultRetention(duration: "P30D")`.

### `TimeRangeBenchmarking`

A type.

Benchmarking values applicable to WEEKLY and MONTHLY dateGranularity selections.
For example: WEEKLY supports two benchmarks (weekOverWeek and yearOverYear);
MONTHLY supports two benchmarks (monthOverMonth and yearOverYear).

- `weekOverWeek`: `Float`. A metric that compares data from the current week to the previous week to measure performance changes.
- `monthOverMonth`: `Float`. A metric that compares data from the current month to the previous month to measure performance changes.
- `yearOverYear`: `Float`. A metric that compares data from the current period to the same period last year to measure performance changes.

### `Traffic`

A type.

Traffic metric group. A null value for a given metric means that this metric is not yet available.

- `browserPageViews`: `IntWithBenchmarking`. Browser page views are the number of times a user visited your Amazon.com browser pages for the selected time period. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `browserSessions`: `IntWithBenchmarking`. Browser sessions are visits to your Amazon.com browser pages by a user. All browser activity within a 24-hour period is considered a browser session. For example, if a user visits your pages using a browser multiple times within a 24 hour period it is counted as a single browser session. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `conversationRatePct`: `FloatWithBenchmarking`. The conversion rate describes the successful transition of a customer from clicks to purchase. This metric includes the percentage of purchases to clicks for ASINs originated from the search results page. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`. Deprecated: No longer supported. Use conversionRatePct instead.
- `conversionRatePct`: `FloatWithBenchmarking`. The conversion rate describes the successful transition of a customer from clicks to purchase. This metric includes the percentage of purchases to clicks for ASINs originated from the search results page. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `featureOfferGlanceViews`: `IntWithBenchmarking`. Featured Offer glance views is the count of glance views where your product appeared as the Featured Offer on the search results page. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `featureOfferPct`: `FloatWithBenchmarking`. Featured Offer percentage shows how often your offer is the Featured Offer when customers can add to their cart. It's calculated by dividing the number of times your offer is the Featured Offer by the number of times customers viewed it (that is, Glance Views). Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa", "analytics_sales_and_lending_view"])`. Directive: `@resultRetention(duration: "P30D")`.
- `glanceViews`: `IntWithBenchmarking`. Glance views is the number of times customers actively engage with your product detail page. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `glanceViewsB2B`: `IntWithBenchmarking`. Glance views B2B is the number of times customers actively engage with your product detail page. Note: This field is only populated if you are a B2B seller on Amazon. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `mobileAppPageViews`: `IntWithBenchmarking`. Mobile app page views are the number of times a user visited your Amazon.com mobile app pages for the selected time period. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `mobileAppSessions`: `IntWithBenchmarking`. Mobile app sessions are visits to your Amazon.com mobile app pages by a user. All mobile app activity within a 24-hour period is considered a mobile app session. For example, if a user visits your pages using a mobile app multiple times within a 24 hour period it is counted as a single mobile app session. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `pageViews`: `IntWithBenchmarking`. Page views are the number of times a user visited your Amazon.com browser or mobile app pages for the selected time period. It is calculated as the sum of browserPageViews and mobileAppPageViews. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.
- `sessions`: `IntWithBenchmarking`. Sessions are visits to your Amazon.com browser or mobile app pages by a user. All browser and mobile app activity within a 24-hour period is considered a session. It is calculated as the sum of browserSessions and mobileAppSessions. Directive: `@paamRights(require: ["analytics_sales_and_traffic_view_pa"])`. Directive: `@resultRetention(duration: "P30D")`.

### `TypeRights`

An input.

- `type`: `String!`. Union member type we are trying to access.
- `require`: `[String!]!`. Rights to access above type.

### `UnitsWithValue`

A type.

Number of units with their corresponding monetary value.

- `units`: `Long`. Number of units. Directive: `@resultRetention(duration: "P30D")`.
- `value`: `Amount`. Monetary value of the units. Directive: `@resultRetention(duration: "P30D")`.

### `UnitsWithValueAndBenchmarking`

A type.

Number of units with their corresponding monetary value and time range benchmarking.

- `unitsWithValue`: `UnitsWithValue!`. Number of units and monetary value of the units.
- `unitsTimeRangeBenchmarking`: `TimeRangeBenchmarking`. Relevant time range benchmarking comparison for units. Directive: `@resultRetention(duration: "P30D")`.
- `valueTimeRangeBenchmarking`: `TimeRangeBenchmarking`. Relevant time range benchmarking of the monetary value of units. Directive: `@resultRetention(duration: "P30D")`.
