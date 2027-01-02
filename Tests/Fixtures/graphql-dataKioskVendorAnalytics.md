# Amazon.`Selling Partner`.DataKiosk.VendorAnalytics over GraphQL

Written by the generator from the vendor's schema. The descriptions and the directives are the vendor's.

## Directives

- `@resultRetention`. This directive specifies the retention duration of a query containing a particular field. When a query contains multiple fields with different retentions, the shortest (minimum) retention is applied to the query. The retention of a query's resulting documents always matches the retention of the query.
  - `duration`: `String!`. An ISO 8601 duration.

## Types

### `Amount`

A type.

Monetary amount with the corresponding currency code.

- `amount`: `Float!`. The amount.
- `currencyCode`: `String!`. Currency code of the amount in ISO 4217 format.

### `Analytics`

A type.

Root type for Vendor Analytics queries version 2024_09_30.

- `manufacturingView`: `[ManufacturingView]`. The manufacturing view provides metrics about products manufactured by the Vendor.
  - `aggregateBy`: `DateGranularity!`. Determines how the data should be aggregated, e.g. daily, weekly, monthly.
  - `currencyCode`: `String`. Currency code for all monetary amounts in ISO 4217 format. If not provided, amounts will be returned in USD.
  - `endDate`: `Date!`. The end date of the vendor analytics data to retrieve.
  - `startDate`: `Date!`. The start date of the vendor analytics data to retrieve. The start date must be no more than two years ago.
- `sourcingView`: `[SourcingView]`. The sourcing view provides metrics about products that are sourced directly from the Vendor to Amazon (i.e., when the Vendor is a distributor).
  - `aggregateBy`: `DateGranularity!`. Determines how the data should be aggregated, e.g. daily, weekly, monthly.
  - `currencyCode`: `String`. Currency code for all monetary amounts in ISO 4217 format. If not provided, amounts will be returned in USD.
  - `endDate`: `Date!`. The end date of the vendor analytics data to retrieve.
  - `startDate`: `Date!`. The start date of the vendor analytics data to retrieve. The start date must be no more than two years ago.

### `Costs`

A type.

Costs metric group. A null value for a given metric means that the metric is not available.

- `averageSalesDiscount`: `Amount`. The average selling discount per unit of shipped items. The average sales discount is equal to the sales discount divided by the shipped quantity. Directive: `@resultRetention(duration: "P30D")`.
- `contraCogs`: `Amount`. The total Contra Cost of Goods Sold (COGS), equal to the dollars realized by customer outbound shipments minus Display Ads Contra COGS. Directive: `@resultRetention(duration: "P30D")`.
- `contraCogsPerUnit`: `Amount`. The average Vendor Funded Contra-COGS (VFCC) of shipped items. Contra-COGS per unit is equal to Contra-COGS divided by the shipped quantity. Directive: `@resultRetention(duration: "P30D")`.
- `netPPM`: `Float`. Net Pure Product Margin (PPM) is defined as Amazon's margin after taking into account CCOGs and sales discounts. Net PPM = (Shipped Revenue - Shipped CCOGS + CCOGS - Sales Discount) / Shipped Revenue. Directive: `@resultRetention(duration: "P30D")`.
- `salesDiscount`: `Amount`. Sales Discount is a transactional component of CP (Contribution Profit Amount) related to promotional activities that Amazon conducts at checkout, such as promotion code redemptions, giftcard promotions, employee discount, etc. Sales Discounts = Eligible Promotions + Promotional Giftcards Amount + Bounceback Promotion Amount + Cross-GL Bounceback Amount + Loyalty Points Amount Directive: `@resultRetention(duration: "P30D")`.
- `shippedCogs`: `Amount`. The shipped cost of goods sold (COGS), which is the price Amazon paid to a vendor for item procurement, and is a component of contribution profit. Directive: `@resultRetention(duration: "P30D")`.

### `CustomerReturnTopics`

A type.

Customer return topics metric group. A null value for a given metric means that the metric is not available.

- `browseNodeReturnTopicTrends`: `String`. Month-over-month trends of the ten most common topics based on customer return comments aggregated across all ASINs within the browse node (product category) associated with this ASIN. For each topic, the occurrence percentage is shown for each of the past six months. Directive: `@resultRetention(duration: "P30D")`.
- `browseNodeReturnTopics`: `String`. The ten most common topics based on customer return comments, aggregated across all ASINs within the browse node (product category) associated with this ASIN, along with the occurrence percentage of each topic. Directive: `@resultRetention(duration: "P30D")`.

### `CustomerReviewTopics`

A type.

Customer review topics metric group. A null value for a given metric means that the metric is not available.

- `negativeReviewTopicImpactOnStarRating`: `String`. The ten most common negative topics extracted from customer reviews, based on how each topic impacts the star rating. ASIN metrics include each topic's impact value for both the ASIN and the corresponding Parent ASIN. Browse node metrics include each topic's impact value for both the overall browse node and the top 25% of products within it. Directive: `@resultRetention(duration: "P30D")`.
- `negativeReviewTopicTrends`: `String`. Month-over-month trends of the ten most common negative topics based on customer reviews. ASIN metrics include the occurrence percentage at both the ASIN and Parent ASIN level for each of the past six months. Browse node metrics include the occurrence percentage at both the overall browse node level and among the top 25% of products within the browse node, for each of the past six months. Directive: `@resultRetention(duration: "P30D")`.
- `negativeReviewTopics`: `String`. The ten most common negative topics based on customer reviews. For each topic, the top three associated snippets are provided verbatim. Additionally, the top five subtopics for each topic and the top three verbatim quotes are provided. ASIN metrics include the number of mentions and occurrence percentage of each topic or subtopic. Browse node metrics include the occurrence percentage of the topic or subtopic at the overall browse node level. Directive: `@resultRetention(duration: "P30D")`.
- `positiveReviewTopicImpactOnStarRating`: `String`. The ten most common positive topics extracted from customer reviews, based on how each topic impacts the star rating. ASIN metrics show each topic's impact value for both the ASIN and the corresponding Parent ASIN. Browse node metrics show each topic's impact value for both the overall browse node and the top 25% of products within it. Directive: `@resultRetention(duration: "P30D")`.
- `positiveReviewTopicTrends`: `String`. Month-over-month trends of the ten most common positive topics based on customer reviews. ASIN metrics show the occurrence percentage at both the ASIN and Parent ASIN level for each of the past six months. Browse node metrics show the occurrence percentage at both the overall browse node level and among the top 25% of products within the browse node, for each of the past six months. Directive: `@resultRetention(duration: "P30D")`.
- `positiveReviewTopics`: `String`. The ten most common positive topics based on customer reviews. For each topic, the top three associated snippets are provided verbatim. Additionally, the top five subtopics are included for each topic, along with the top three verbatim quotes. ASIN metrics include the number of mentions and occurrence percentage of each topic or subtopic. Browse node metrics include the occurrence percentage of the topic or subtopic at the overall browse node level. Directive: `@resultRetention(duration: "P30D")`.

### `CustomerReviews`

A type.

Customer review metric group. A null value for a given metric means that the metric is not available.

- `asinReviewTopics`: `CustomerReviewTopics`. Topics based on customer reviews for an ASIN.
- `browseNodeReviewTopics`: `CustomerReviewTopics`. Topics based on customer reviews, aggregated across all ASINs within the browse node (product category) associated with this ASIN.

### `CustomerSatisfaction`

A type.

Customer satisfaction metric group. A null value for a given metric means that the metric is not available.

- `customerReturnTopics`: `CustomerReturnTopics`. Customer return topics metric group.
- `customerReturns`: `Long`. The number of items returned as recorded on the Customer Returns transaction table. Directive: `@resultRetention(duration: "P30D")`.
- `customerReviews`: `CustomerReviews`. Customer reviews metric group.

### `ForecastedDemandStatistic`

A type.

Amazon's estimate that customer demand will be at or below this value.

- `mean`: `Long`. Amazon’s best estimate of weekly customer demand (in units). This estimate does not account for safety stock. Directive: `@resultRetention(duration: "P30D")`.
- `p70`: `Long`. Amazon estimates that there is a 70% probability that customer demand will be at or below this number of units. Directive: `@resultRetention(duration: "P30D")`.
- `p80`: `Long`. Amazon estimates that there is a 80% probability that customer demand will be at or below this number of units. Directive: `@resultRetention(duration: "P30D")`.
- `p90`: `Long`. Amazon estimates that there is a 90% probability that customer demand will be at or below this number of units. Directive: `@resultRetention(duration: "P30D")`.

### `ForecastedDemandWeekly`

A type.

Forecasted customer demand by week. A null value for a given metric means that the metric is not available.

- `demand`: `ForecastedDemandStatistic`. Amazon's estimate that customer demand will be at or below this value.
- `endDate`: `Date!`. End date of the forecasting range. Directive: `@resultRetention(duration: "P30D")`.
- `startDate`: `Date!`. Start date of the forecasting range. Directive: `@resultRetention(duration: "P30D")`.
- `weekNumber`: `Int!`. Week number of the forecasting range. Directive: `@resultRetention(duration: "P30D")`.

### `GroupByAttributes`

A type.

Group by attributes, essentially catalog attributes, some of which can be null, e.g., group by brand.

- `asin`: `String`. Amazon Standard Identification Number, used to uniquely identify products in Amazon's catalog. Directive: `@resultRetention(duration: "P30D")`.
- `binding`: `String`. The format or type of the item, such as Hardcover, T-Shirt, or DVD-Audio. Directive: `@resultRetention(duration: "P30D")`.
- `brand`: `String`. Brand name. Directive: `@resultRetention(duration: "P30D")`.
- `brandCode`: `String`. Amazon brand code for the owning brand. Directive: `@resultRetention(duration: "P30D")`.
- `color`: `String`. The color of the item, such as Red, Navy Blue, Pink, or Green. Directive: `@resultRetention(duration: "P30D")`.
- `ean`: `String`. European Article Number. A 13-digit product identifier, often represented on products as a barcode. Directive: `@resultRetention(duration: "P30D")`.
- `isbn13`: `String`. 13-digit International Standard Book Number. Directive: `@resultRetention(duration: "P30D")`.
- `manufacturerCode`: `String`. Code used to identify the manufacturer, an entity who makes the products that are sold on Amazon. Directive: `@resultRetention(duration: "P30D")`.
- `modelNumber`: `String`. The model or style number of the product. Directive: `@resultRetention(duration: "P30D")`.
- `msrp`: `Amount`. The manufacturer's suggested retail price (MSRP) of the item. Also known as the list price. Directive: `@resultRetention(duration: "P30D")`.
- `parentAsin`: `String`. Products with variations (size, color, etc.) have a Parent ASIN and Child ASINs. The Parent ASIN represents the generic overall product (non-purchasable). Directive: `@resultRetention(duration: "P30D")`.
- `prepInstructions`: `String`. Which type of prep instructions are required, e.g., ASIN stickering, Boxing, Bubble wrapping, Shrinkwrap, Cap Sealing. Directive: `@resultRetention(duration: "P30D")`.
- `prepInstructionsPerformedBy`: `String`. Differentiates if the prep instructions required will be performed by Amazon or the vendor. Directive: `@resultRetention(duration: "P30D")`.
- `productGroup`: `String`. The product group which describes the business group, as defined by the Amazon catalog, e.g., PC, Wireless, Major Appliances. Directive: `@resultRetention(duration: "P30D")`.
- `productTitle`: `String`. Product name. Directive: `@resultRetention(duration: "P30D")`.
- `releaseDate`: `String`. The day that an item is available for purchase by the public. Directive: `@resultRetention(duration: "P30D")`.
- `replenishmentCategory`: `String`. Availability status for the ASIN. Directive: `@resultRetention(duration: "P30D")`.
- `shipToCity`: `String`. Customer City for a shipment. Directive: `@resultRetention(duration: "P30D")`.
- `shipToCountryCode`: `String`. Customer Country Code for a shipment in ISO 3166-1 alpha-2 format. Directive: `@resultRetention(duration: "P30D")`.
- `shipToStateOrProvince`: `String`. Customer State or Province for a shipment. Directive: `@resultRetention(duration: "P30D")`.
- `shipToZipCode`: `String`. The shipment destination's ZIP Code. Directive: `@resultRetention(duration: "P30D")`.
- `upc`: `String`. The Universal Product Code (UPC) used for retail packaging scanning at the point of sale. Directive: `@resultRetention(duration: "P30D")`.
- `vendorCode`: `String`. The hierarchy of vendor codes (parent-child relationships) plays an important role in the storage and retrieval of vendor item information, for example, cost (VCS) and external IDs (VXPS). Child codes are generally assumed to be ordering codes that are for the same vendor, represented by the parent vendor code. Directive: `@resultRetention(duration: "P30D")`.

### `ManufacturingView`

A type.

The manufacturing view provides metrics about products manufactured by the Vendor for the given time period,
including both totals (aggregate across all of the vendor catalog) and metrics grouped by, e.g., ASIN.

- `endDate`: `Date!`. End date of the time period. Directive: `@resultRetention(duration: "P30D")`.
- `marketplaceId`: `String!`. The marketplace identifier for the associated metrics. Directive: `@resultRetention(duration: "P30D")`.
- `metrics`: `[ManufacturingViewMetricsGroupedBy]!`. Metrics for the given time period, grouped by, e.g., ASIN.
- `startDate`: `Date!`. Start date of the time period. Directive: `@resultRetention(duration: "P30D")`.
- `totals`: `ManufacturingViewMetrics!`. Totals (aggregate across all of the vendor catalog) for the given time period.

### `ManufacturingViewMetrics`

A type.

Metrics broken down by metric groups, e.g., Product availability, Orders, Costs, Customer satisfaction.

- `costs`: `Costs`. Costs metric group.
- `customerSatisfaction`: `CustomerSatisfaction`. Customer satisfaction metric group.
- `forecasting`: `[ForecastedDemandWeekly]`. Forecasting metric group.
- `orders`: `Orders`. Orders metric group.
- `productAvailability`: `ProductAvailability`. Product availability metric group.
- `shippedOrders`: `ShippedOrders`. Shipped orders metric group.
- `sourcing`: `Sourcing`. Sourcing metric group.
- `traffic`: `Traffic`. Traffic metric group.

### `ManufacturingViewMetricsGroupedBy`

A type.

Manufacturing view metrics grouped by the selected "group by" attributes, e.g., brand, ASIN.

- `groupByKey`: `GroupByAttributes!`. Group by attributes, e.g., brand, ASIN.
- `metrics`: `ManufacturingViewMetrics!`. Metrics for the given time period, grouped by the attributes selected in the groupByKey.

### `Orders`

A type.

Orders metric group. A null value for a given metric means that the metric is not available.

- `netOrderedGMS`: `Amount`. The net Gross Merchandise Sales (GMS) for all orders on a given day. Directive: `@resultRetention(duration: "P30D")`.
- `netShipmentGMS`: `Amount`. The net shipped Gross Merchandise Sales (GMS) amount. Directive: `@resultRetention(duration: "P30D")`.
- `orderedUnitsWithRevenue`: `UnitsWithValue`. The number of ordered units and the associated revenue in a given time period with adjustments made for prior sales, like returns/cancellations. This metric is also applicable for Kindle and Physical books. Ordered Revenue Amount (OPS) = Product Price * Ordered Units.
- `unfilledOrderedUnits`: `Long`. Number of units ordered (or pre-ordered), but have not shipped. Directive: `@resultRetention(duration: "P30D")`.

### `ProductAvailability`

A type.

Product availability metric group. A null value for a given metric means that the metric is not available.

- `aged90DaysSellableInventory`: `UnitsWithValue`. The number of units and their cost that is at least 90 days old and in sellable condition on the last day of the selected time frame.
- `sellThroughRate`: `Float`. Calculated as the number of units shipped in comparison to the number of units at Amazon at the start of the period, plus any units received during the same time period. Sell Through Rate = (Shipped Units - Customer Returns) / (Sellable On Hand Units + Net Received Units). Directive: `@resultRetention(duration: "P30D")`.
- `sellableInTransitInventory`: `Long`. The number of sellable units in transit inventory at the end of a specified time period. Directive: `@resultRetention(duration: "P30D")`.
- `sellableOnHandInventory`: `UnitsWithValue`. The number of units and their cost in Amazon FCs that is in sellable condition on the last day of the selected time frame.
- `sourceableROOS`: `Float`. The sourceable replenishment out of stock percentage, which is the percentage of retail that is available for all ASINs with a sourceable retail vendor. Directive: `@resultRetention(duration: "P30D")`.
- `ultraFastTrack`: `Float`. Ultra Fast Track (UFT), is an hourly measure of the percentage of time an ASIN is available to be shipped to the customer from an FC via Prime shipping, versus the selection Amazon intended to carry. This metric takes into account a Customer Importance Factor (CIF), which weighs the ASIN’s importance to shoppers against Amazon’s cost of having that item in stock. Directive: `@resultRetention(duration: "P30D")`.
- `unhealthyInventory`: `UnitsWithValue`. Excess number of units and their cost on the last day of the selected time frame based on forecasted demand. (Note:Not Available for Daily/Custom Time selections)
- `unsellableInTransitInventory`: `Long`. The number of unsellable units in transit inventory at the end of a specified time period. Directive: `@resultRetention(duration: "P30D")`.
- `unsellableOnHandInventory`: `UnitsWithValue`. The number of units and their cost in Amazon FCs that is in unsellable condition on the last day of the selected time frame.

### `Query`

A type.

A root type for queries

- `analytics_vendorAnalytics_2024_09_30`: `Analytics_vendorAnalytics_2024_09_30`. API is versioned.

### `ShippedOrders`

A type.

Shipped orders metric group. A null value for a given metric means that the metric is not available.

- `averageSellingPrice`: `Amount`. The average selling price of shipped items, excluding sales tax or value-added taxes. This is calculated by dividing revenue by the number of shipped units. Directive: `@resultRetention(duration: "P30D")`.
- `shippedUnitsWithRevenue`: `UnitsWithValue`. The number of items shipped and the associated gross price the customer paid for them. Shipped Revenue Amount = Gross Price (the price the customer sees in the cart) * Shipped Units.

### `Sourcing`

A type.

Sourcing metric group. A null value for a given metric means that the metric is not available.

- `confirmedUnits`: `Long`. Number of purchase order units that are confirmed to be shipped to Amazon. Directive: `@resultRetention(duration: "P30D")`.
- `mostRecentSubmitted`: `Long`. The number of units Amazon has ordered in the most recent purchase orders of the week. Directive: `@resultRetention(duration: "P30D")`.
- `netReceived`: `UnitsWithValue`. Net number of units and their cost received by Amazon after subtracting the units returned to the supplier in the selected time frame.
- `openPurchaseOrderQuantity`: `Long`. Number of units included in the Vendor's open POs (i.e., confirmed PO quantities that are not yet received). Directive: `@resultRetention(duration: "P30D")`.
- `overallVendorLeadTime`: `Float`. Time (in days) from when Vendor receives a PO from Amazon, to when inventory is received in a FC. Directive: `@resultRetention(duration: "P30D")`.
- `procurableProductOOS`: `Float`. OOS (Out of Stock) rate on all products that are procurable. Retail Out of Stock (ROOS) = Out of Stock Glance Views on Procurable ASINs / Total Glance Views. Procurability refers to whether Amazon is able to fulfill a customer delivery promise, considering the ability of known vendors to supply the ASIN in the foreseeable future. Directive: `@resultRetention(duration: "P30D")`.
- `receivedFillRate`: `Float`. PO units received by Amazon in comparison to PO units confirmed by the vendor. The fill rate here applies only to Procurable ASINs. Fill Rate = Net Received Units / Confirmed Units. Directive: `@resultRetention(duration: "P30D")`.
- `vendorConfirmationRate`: `Float`. How many units Vendors confirm out of the units Amazon asks for, accounting for Procurable ASINs only. Vendor Confirmation Rate = Confirmed Units / Submitted Units. Directive: `@resultRetention(duration: "P30D")`.

### `SourcingView`

A type.

The sourcing view provides metrics about products that are sourced directly from
the Vendor to Amazon (i.e., when the Vendor is a distributor)
for the given time period, including both totals (aggregate across all of the
vendor catalog) and metrics grouped by, e.g., ASIN.

- `endDate`: `Date!`. End date of the time period. Directive: `@resultRetention(duration: "P30D")`.
- `marketplaceId`: `String!`. The marketplace identifier for the associated metrics. Directive: `@resultRetention(duration: "P30D")`.
- `metrics`: `[SourcingViewMetricsGroupedBy]!`. Metrics for the given time period, grouped by, e.g., ASIN.
- `startDate`: `Date!`. Start date of the time period. Directive: `@resultRetention(duration: "P30D")`.
- `totals`: `SourcingViewMetrics!`. Totals (aggregate across all of the vendor catalog) for the given time period.

### `SourcingViewMetrics`

A type.

Metrics broken down by metric groups, e.g., Product availability, Costs, Customer satisfaction.

- `costs`: `Costs`. Costs metric group.
- `customerSatisfaction`: `CustomerSatisfaction`. Customer satisfaction metric group.
- `productAvailability`: `ProductAvailability`. Product availability metric group.
- `shippedOrders`: `ShippedOrders`. Shipped orders metric group.
- `sourcing`: `Sourcing`. Sourcing metric group.

### `SourcingViewMetricsGroupedBy`

A type.

Sourcing view metrics grouped by the selected "group by" attributes, e.g., brand, ASIN.

- `groupByKey`: `GroupByAttributes!`. Group by attributes, e.g., brand, ASIN.
- `metrics`: `SourcingViewMetrics!`. Metrics for the given time period, grouped by the attributes selected in the groupByKey.

### `Traffic`

A type.

Traffic metric group. A null value for a given metric means that the metric is not available.

- `glanceViews`: `Long`. Glance views where Retail is the featured offer (i.e., winning the buy box). Directive: `@resultRetention(duration: "P30D")`.
- `lostFeaturedOffer`: `Float`. The percentage of product page views where your offer loses the Featured Offer position (Buy Box) to others. It is equal to the number of glance views where you do not win the Featured Offer divided by the total number of glance views. Directive: `@resultRetention(duration: "P30D")`.

### `UnitsWithValue`

A type.

Number of units with their corresponding monetary value.

- `units`: `Long`. Number of units. Directive: `@resultRetention(duration: "P30D")`.
- `value`: `Amount`. Monetary value of the units. Directive: `@resultRetention(duration: "P30D")`.

### `DateGranularity`

An enumeration.

Date granularity used in aggregation.

- `DAY`. Metrics are aggregated by day.
- `MONTH`. Metrics are aggregated by month.
- `WEEK`. Metrics are aggregated by week.

### `Date`

A scalar.

RFC-3339 compliant Full Date Scalar. Example: "2023-11-15".

### `Long`

A scalar.

A Scalar for the primitive long type.
