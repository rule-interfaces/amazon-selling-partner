# Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic over GraphQL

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

A root type for Analytics Sales and Traffic queries version 2024_04_24.

- `salesAndTrafficByAsin`: `[SalesAndTrafficByAsin]`. A query to retrieve sales and traffic data for the seller's account aggregated by ASIN.
  - `aggregateBy`: `AsinGranularity!`. Determines how the sales and traffic data should be aggregated.
  - `endDate`: `Date!`. The end date of the sales and traffic data to retrieve. If a date granularity is specified and the provided end date occurs mid-week or mid-month, the preceding Saturday for WEEK date granularity or the last day of the previous month for MONTH date granularity will be used instead.
  - `marketplaceIds`: `[String!]!`. The marketplace identifiers to retrieve sales and traffic data for.
  - `startDate`: `Date!`. The start date of the sales and traffic data to retrieve. The start date must be no more than two years ago. If a date granularity is specified and the provided start date occurs mid-week or mid-month, the following Sunday for WEEK date granularity or the first day of the next month for MONTH date granularity will be used instead.
- `salesAndTrafficByDate`: `[SalesAndTrafficByDate]`. A query to retrieve sales and traffic data for the seller's account aggregated by date.
  - `aggregateBy`: `DateGranularity!`. Determines how the sales and traffic data should be aggregated.
  - `endDate`: `Date!`. The end date of the sales and traffic data to retrieve. If the provided end date occurs mid-week or mid-month, the preceding Saturday for WEEK date granularity or the last day of the previous month for MONTH date granularity will be used instead.
  - `marketplaceIds`: `[String!]!`. The marketplace identifiers to retrieve sales and traffic data for.
  - `startDate`: `Date!`. The start date of the sales and traffic data to retrieve. The start date must be no more than two years ago. If the provided start date occurs mid-week or mid-month, the following Sunday for WEEK date granularity or the first day of the next month for MONTH date granularity will be used instead.
- `salesAndTrafficTrends`: `[SalesAndTrafficTrends]`. This query retrieves sales and traffic trend data for a specified list of ASINs within a date range. The data can be aggregated at different time intervals to support various analytical needs.
  - `asinAggregation`: `AsinGranularity!`. Specifies the ASIN level for data aggregation (currently only CHILD supported).
  - `dateAggregation`: `DateGranularity!`. Specifies the time period for data aggregation (DAY, WEEK, or MONTH).
  - `endDate`: `Date!`. The end date of the sales and traffic data to retrieve. If the provided end date occurs mid-week or mid-month, the preceding Saturday for WEEK date granularity or the last day of the previous month for MONTH date granularity will be used instead.
  - `filters`: `[MarketplaceAsinFilter!]!`. Specifies the marketplace and child ASIN combinations for which to retrieve sales and traffic metrics. Each filter represents a single marketplace and can include up to 30 child ASINs.      Note: If an ASIN does not exist or has no sales and traffic data for the specified marketplace during the requested time period, no data will be returned for that ASIN-marketplace combination. The response includes only ASINs with available data.
  - `startDate`: `Date!`. The start date of the sales and traffic data to retrieve. The start date must be no more than two years ago. If the provided start date occurs mid-week or mid-month, the following Sunday for WEEK date granularity or the first day of the next month for MONTH date granularity will be used instead.

### `ByAsinSales`

A type.

The sales data for the seller's account aggregated by ASIN.

- `orderedProductSales`: `Amount!`. The amount of ordered product sales, calculated by multiplying the price of products and the number of units sold for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `orderedProductSalesB2B`: `Amount`. The amount of ordered product sales to Amazon Business customers, calculated by multiplying the price of products and the number of units sold for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `ordersShipped`: `Long!`. The number of orders shipped for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `ordersShippedB2B`: `Long`. The number of orders shipped to Amazon Business customers for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `refundRate`: `Float!`. The percentage conversion metric indicating how many orders were refunded, calculated by dividing unitsRefunded by unitsOrdered for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `refundRateB2B`: `Float`. The percentage conversion metric indicating how many orders were refunded by Amazon Business customers, calculated by dividing unitsRefundedB2B by unitsOrderedB2B for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `shippedProductSales`: `Amount!`. The amount of ordered product sales shipped for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `shippedProductSalesB2B`: `Amount`. The amount of ordered product sales shipped to Amazon Business customers for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `totalOrderItems`: `Long!`. The number of items that were ordered for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `totalOrderItemsB2B`: `Long`. The number of items that were ordered by Amazon Business customers for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `unitsOrdered`: `Long!`. The number of units ordered. Directive: `@resultRetention(duration: "P30D")`.
- `unitsOrderedB2B`: `Long`. The number of units ordered by Amazon Business customers. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `unitsRefunded`: `Long!`. The number of units refunded for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `unitsRefundedB2B`: `Long`. The number of units refunded by Amazon Business customers for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `unitsShipped`: `Long!`. The number of units shipped for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `unitsShippedB2B`: `Long`. The number of units shipped to Amazon Business customers for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.

### `ByAsinTraffic`

A type.

The traffic data for the seller's account aggregated by ASIN.

- `browserPageViews`: `Long!`. Browser page views are the number of times a user visited your Amazon.com browser pages for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `browserPageViewsB2B`: `Long`. Browser B2B page views are the number of times an Amazon Business customer visited your Amazon.com browser pages for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `browserPageViewsPercentage`: `Float!`. The percentage of browser page views that a particular SKU/ASIN receives relative to the total number of browser page views for all products. Directive: `@resultRetention(duration: "P30D")`.
- `browserPageViewsPercentageB2B`: `Float`. The percentage of browser views by Amazon Business customers that a particular SKU/ASIN receives relative to the total number of mobile page views by Amazon Business customers for all products. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `browserSessionPercentage`: `Float!`. The percentage of browser sessions that contain at least one page view for a particular SKU/ASIN relative to the total number of browser sessions for all products. Directive: `@resultRetention(duration: "P30D")`.
- `browserSessionPercentageB2B`: `Float`. The percentage of browser sessions that contain at least one page view by an Amazon Business customer for a particular SKU/ASIN relative to the total number of browser sessions by Amazon Business customers for all products. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `browserSessions`: `Long!`. Browser sessions are visits to your Amazon.com browser pages by a user. All browser activity within a 24-hour period is considered a browser session. For example, if a user visits your pages using a browser multiple times within a 24 hour period it is counted as a single browser session. Directive: `@resultRetention(duration: "P30D")`.
- `browserSessionsB2B`: `Long`. Browser B2B sessions are visits to your Amazon.com browser pages by an Amazon Business customer. All activity within a 24-hour period is considered a browser session. For example, if an Amazon Business customer visits your pages using browser multiple times within a 24 hour period it is counted as a single session. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `buyBoxPercentage`: `Float!`. The percentage of page views where the buy box (the add to shopping cart link) appeared on the page for customers to add your product to their cart. Directive: `@resultRetention(duration: "P30D")`.
- `buyBoxPercentageB2B`: `Float`. The percentage of page views by Amazon Business customers where the buy box (the add to shopping cart link) appeared on the page for customers to add your product to their cart. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `mobileAppPageViews`: `Long!`. Mobile app page views are the number of times a user visited your Amazon.com mobile app pages for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `mobileAppPageViewsB2B`: `Long`. Mobile app B2B page views are the number of times an Amazon Business customer visited your Amazon.com mobile app pages for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `mobileAppPageViewsPercentage`: `Float!`. The percentage of mobile app page views that a particular SKU/ASIN receives relative to the total number of mobile app page views for all products. Directive: `@resultRetention(duration: "P30D")`.
- `mobileAppPageViewsPercentageB2B`: `Float`. The percentage of mobile page views by Amazon Business customers that a particular SKU/ASIN receives relative to the total number of mobile page views by Amazon Business customers for all products. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `mobileAppSessionPercentage`: `Float!`. The percentage of mobile app sessions that contain at least one page view for a particular SKU/ASIN relative to the total number of mobile app sessions for all products. Directive: `@resultRetention(duration: "P30D")`.
- `mobileAppSessionPercentageB2B`: `Float`. The percentage of mobile app sessions that contain at least one page view by an Amazon Business customer for a particular SKU/ASIN relative to the total number of mobile app sessions by Amazon Business customers for all products. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `mobileAppSessions`: `Long!`. Mobile app sessions are visits to your Amazon.com mobile app pages by a user. All mobile app activity within a 24-hour period is considered a mobile app session. For example, if a user visits your pages using a mobile app multiple times within a 24 hour period it is counted as a single mobile app session. Directive: `@resultRetention(duration: "P30D")`.
- `mobileAppSessionsB2B`: `Long`. Mobile app B2B sessions are visits to your Amazon.com mobile app pages by an Amazon Business customer. All activity within a 24-hour period is considered a mobile app session. For example, if an Amazon Business customer visits your pages using mobile app multiple times within a 24 hour period it is counted as a single session. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `pageViews`: `Long!`. Page views are the number of times a user visited your Amazon.com browser or mobile app pages for the selected time period. It is calculated as the sum of browserPageViews and mobileAppPageViews. Directive: `@resultRetention(duration: "P30D")`.
- `pageViewsB2B`: `Long`. B2B page views are the number of times an Amazon Business customer visited your Amazon.com pages using browser or mobile app for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `pageViewsPercentage`: `Float!`. The percentage of browser and mobile app page views that a particular SKU/ASIN receives relative to the total number of browser and mobile app page views for all products. Directive: `@resultRetention(duration: "P30D")`.
- `pageViewsPercentageB2B`: `Float`. The percentage of page views by Amazon Business customers that a particular SKU/ASIN receives relative to the total number of page views by Amazon Business customers for all products. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `sessionPercentage`: `Float!`. The percentage of sessions that contain at least one page view for a particular SKU/ASIN relative to the total number of sessions for all products. Directive: `@resultRetention(duration: "P30D")`.
- `sessionPercentageB2B`: `Float`. The percentage of sessions that contain at least one page view by an Amazon Business customer for a particular SKU/ASIN relative to the total number of sessions by Amazon Business customers for all products. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `sessions`: `Long!`. Sessions are visits to your Amazon.com browser or mobile app pages by a user. All browser and mobile app activity within a 24-hour period is considered a session. It is calculated as the sum of browserSessions and mobileAppSessions. Directive: `@resultRetention(duration: "P30D")`.
- `sessionsB2B`: `Long`. B2B sessions are visits to your Amazon.com pages using browser or mobile app by an Amazon Business customer. All activity within a 24-hour period is considered a session. For example, if an Amazon Business customer visits your pages multiple times using mobile app or browser within a 24 hour period it is counted as a single session. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `unitSessionPercentage`: `Float!`. The percentage conversion metric indicating how many units were purchased relative to the number of people who viewed the products, calculated by dividing unitsOrdered by sessions. Directive: `@resultRetention(duration: "P30D")`.
- `unitSessionPercentageB2B`: `Float`. The percentage conversion metric indicating how many units were purchased by Amazon Business customers relative to the number of Amazon Business customers who viewed the products, calculated by dividing unitsOrderedB2B by sessions. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.

### `ByDateSales`

A type.

The sales data for the seller's account aggregated by date.

- `averageSalesPerOrderItem`: `Amount!`. The average ordered product sales, calculated by dividing orderedProductSales by totalOrderItems for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `averageSalesPerOrderItemB2B`: `Amount`. The average ordered product sales to Amazon Business customers, calculated by dividing orderedProductSalesB2B by totalOrderItemsB2B for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `averageSellingPrice`: `Amount!`. The average price of the units sold for the selected time period, calculated by dividing the orderedProductSales by unitsOrdered for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `averageSellingPriceB2B`: `Amount`. The average price of the units sold to Amazon Business customers, calculated by dividing the orderedProductSalesB2B by unitsOrderedB2B for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `averageUnitsPerOrderItem`: `Float!`. The average number of units in each order item for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `averageUnitsPerOrderItemB2B`: `Float`. The average number of units in each order item ordered by Amazon Business customers for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `claimsAmount`: `Amount!`. Monetary amount of filed A-to-z guarantee claims. Directive: `@resultRetention(duration: "P30D")`.
- `claimsAmountB2B`: `Amount`. Monetary amount of filed A-to-z guarantee claims for Amazon Business customers. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `claimsGranted`: `Long!`. The number of A-to-z guarantee claims granted. Directive: `@resultRetention(duration: "P30D")`.
- `claimsGrantedB2B`: `Long`. The number of A-to-z guarantee claims granted for Amazon Business customers. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `orderedProductSales`: `Amount!`. The amount of ordered product sales, calculated by multiplying the price of products and the number of units sold for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `orderedProductSalesB2B`: `Amount`. The amount of ordered product sales to Amazon Business customers, calculated by multiplying the price of products and the number of units sold for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `ordersShipped`: `Long!`. The number of orders shipped for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `ordersShippedB2B`: `Long`. The number of orders shipped to Amazon Business customers for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `refundRate`: `Float!`. The percentage conversion metric indicating how many orders were refunded by the seller, calculated by dividing unitsRefunded by unitsOrdered for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `refundRateB2B`: `Float`. The percentage conversion metric indicating how many orders were refunded by Amazon Business customers, calculated by dividing unitsRefundedB2B by unitsOrderedB2B for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `shippedProductSales`: `Amount!`. The amount of ordered product sales shipped for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `shippedProductSalesB2B`: `Amount`. The amount of ordered product sales shipped to Amazon Business customers for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `totalOrderItems`: `Long!`. The number of items that were ordered for the selected time period. Example: For an order containing 2 copies of book A and 3 copies of book B, the number of orders is 1, the number of order items is 2 (book A and book B), and the number of units is 5 (2 + 3). Directive: `@resultRetention(duration: "P30D")`.
- `totalOrderItemsB2B`: `Long`. The number of items that were ordered by Amazon Business customers for the selected time period. Example: For an order containing 2 copies of book A and 3 copies of book B, the number of orders is 1, the number of order items is 2 (book A and book B), and the number of units is 5 (2 + 3). Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `unitsOrdered`: `Long!`. The number of units ordered for the selected time period. Example: For an order containing 2 copies of book A and 3 copies of book B, the number of orders is 1, the number of order items is 2 (book A and book B), and the number of units is 5 (2 + 3). Directive: `@resultRetention(duration: "P30D")`.
- `unitsOrderedB2B`: `Long`. The number of units ordered by Amazon Business customers for the selected time period. Example: For an order containing 2 copies of book A and 3 copies of book B, the number of orders is 1, the number of order items is 2 (book A and book B), and the number of units is 5 (2 + 3). Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `unitsRefunded`: `Long!`. The number of units refunded for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `unitsRefundedB2B`: `Long`. The number of units refunded by Amazon Business customers for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `unitsShipped`: `Long!`. The number of units shipped for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `unitsShippedB2B`: `Long`. The number of units shipped to Amazon Business customers for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.

### `ByDateTraffic`

A type.

The traffic data for the seller's account aggregated by date.

- `averageOfferCount`: `Long!`. The average number of offers listed for sale for the selected time period. It is calculated from the total number of offers and the total number of days for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `averageParentItems`: `Long!`. The average number of parent items listed for sale for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `browserPageViews`: `Long!`. Browser page views are the number of times a user visited your Amazon.com browser pages for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `browserPageViewsB2B`: `Long`. Browser B2B page views are the number of times an Amazon Business customer visited your Amazon.com browser pages for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `browserSessions`: `Long!`. Browser sessions are visits to your Amazon.com browser pages by a user. All browser activity within a 24-hour period is considered a browser session. For example, if a user visits your pages using a browser multiple times within a 24 hour period it is counted as a single browser session. Directive: `@resultRetention(duration: "P30D")`.
- `browserSessionsB2B`: `Long`. Browser B2B sessions are visits to your Amazon.com browser pages by an Amazon Business customer. All activity within a 24-hour period is considered a browser session. For example, if an Amazon Business customer visits your pages using browser multiple times within a 24 hour period it is counted as a single session. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `buyBoxPercentage`: `Float!`. The percentage of page views where the buy box (the add to shopping cart link) appeared on the page for customers to add your product to their cart. Directive: `@resultRetention(duration: "P30D")`.
- `buyBoxPercentageB2B`: `Float`. The percentage of page views by Amazon Business customers where the buy box (the add to shopping cart link) appeared on the page for customers to add your product to their cart. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `feedbackReceived`: `Long!`. The number of times customers left feedback for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `feedbackReceivedB2B`: `Long`. The number of times Amazon Business customers left feedback for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `mobileAppPageViews`: `Long!`. Mobile app page views are the number of times a user visited your Amazon.com mobile app pages for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `mobileAppPageViewsB2B`: `Long`. Mobile app B2B page views are the number of times an Amazon Business customer visited your Amazon.com mobile app pages for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `mobileAppSessions`: `Long!`. Mobile app sessions are visits to your Amazon.com mobile app pages by a user. All mobile app activity within a 24-hour period is considered a mobile app session. For example, if a user visits your pages using a mobile app multiple times within a 24 hour period it is counted as a single mobile app session. Directive: `@resultRetention(duration: "P30D")`.
- `mobileAppSessionsB2B`: `Long`. Mobile app B2B sessions are visits to your Amazon.com mobile app pages by an Amazon Business customer. All activity within a 24-hour period is considered a mobile app session. For example, if an Amazon Business customer visits your pages using mobile app multiple times within a 24 hour period it is counted as a single session. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `negativeFeedbackReceived`: `Long!`. The number of times customers left negative feedback for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `negativeFeedbackReceivedB2B`: `Long`. The number of times Amazon Business customers left negative feedback for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `orderItemSessionPercentage`: `Float!`. The percentage conversion metric indicating how many order items were generated relative to the number of people who viewed the products. Directive: `@resultRetention(duration: "P30D")`.
- `orderItemSessionPercentageB2B`: `Float`. The percentage conversion metric indicating how many order items were generated by Amazon Business customers relative to the number of Amazon Business customers who viewed the products. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `pageViews`: `Long!`. Page views are the number of times a user visited your Amazon.com browser or mobile app pages for the selected time period. It is calculated as the sum of browserPageViews and mobileAppPageViews. Directive: `@resultRetention(duration: "P30D")`.
- `pageViewsB2B`: `Long`. B2B page views are the number of times an Amazon Business customer visited your Amazon.com pages using browser or mobile app for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `receivedNegativeFeedbackRate`: `Float!`. The negative feedback rate is the number of orders that have received negative feedback divided by the number of orders for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `receivedNegativeFeedbackRateB2B`: `Float`. The negative feedback rate for Amazon Business customers is the number of orders that have received negative feedback divided by the number of orders for the selected time period. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `sessions`: `Long!`. Sessions are visits to your Amazon.com browser or mobile app pages by a user. All browser and mobile app activity within a 24-hour period is considered a session. It is calculated as the sum of browserSessions and mobileAppSessions. Directive: `@resultRetention(duration: "P30D")`.
- `sessionsB2B`: `Long`. B2B sessions are visits to your Amazon.com pages using browser or mobile app by an Amazon Business customer. All activity within a 24-hour period is considered a session. For example, if an Amazon Business customer visits your pages multiple times using mobile app or browser within a 24 hour period it is counted as a single session. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.
- `unitSessionPercentage`: `Float!`. The percentage conversion metric indicating how many units were purchased relative to the number of people who viewed the products. Directive: `@resultRetention(duration: "P30D")`.
- `unitSessionPercentageB2B`: `Float`. The percentage conversion metric indicating how many units were purchased by Amazon Business customers relative to number of Amazon Business customers who viewed the products. Note: This field is only populated when the seller is a B2B seller. Directive: `@resultRetention(duration: "P30D")`.

### `Query`

A type.

A root type for queries

- `analytics_salesAndTraffic_2024_04_24`: `Analytics_SalesAndTraffic_2024_04_24`. Analytics Sales and Traffic queries version 2024_04_24.

### `SalesAndTrafficByAsin`

A type.

The sales and traffic data for the seller's account aggregated by ASIN.

- `childAsin`: `String`. The Amazon Standard Identification Number of the child product. Child products are unique, sellable products that are related in our catalog to a single, non-sellable parent product. Note: This field is only present when ASIN aggregation is CHILD or SKU. Directive: `@resultRetention(duration: "P30D")`.
- `endDate`: `Date!`. The end date of the period of the aggregated data. Directive: `@resultRetention(duration: "P30D")`.
- `marketplaceId`: `String!`. The marketplace identifier of the sales and traffic data. Directive: `@resultRetention(duration: "P30D")`.
- `parentAsin`: `String!`. The Amazon Standard Identification Number of the parent product. A parent product appears in our catalog as a non-buyable, generic identifier for a product that has buyable variations (child products). Directive: `@resultRetention(duration: "P30D")`.
- `sales`: `ByAsinSales!`. The sales data for the parentAsin/childAsin/sku within the specified date range.
- `sku`: `String`. The Stock Keeping Unit of the product. The SKU is a seller specific product identifier. Note: This field is only present when ASIN aggregation is SKU. Directive: `@resultRetention(duration: "P30D")`.
- `startDate`: `Date!`. The start date of the period of the aggregated data. Directive: `@resultRetention(duration: "P30D")`.
- `traffic`: `ByAsinTraffic!`. The traffic data for the parentAsin/childAsin/sku within the specified date range.

### `SalesAndTrafficByDate`

A type.

The sales and traffic data for the seller's account aggregated by date.

- `endDate`: `Date!`. The end date of the sales and traffic data. Directive: `@resultRetention(duration: "P30D")`.
- `marketplaceId`: `String!`. The marketplace identifier of the sales and traffic data. Directive: `@resultRetention(duration: "P30D")`.
- `sales`: `ByDateSales!`. The sales data for the seller's account.
- `startDate`: `Date!`. The start date of the sales and traffic data. Directive: `@resultRetention(duration: "P30D")`.
- `traffic`: `ByDateTraffic!`. The traffic data for the seller's account.

### `SalesAndTrafficTrends`

A type.

- `asinAggregation`: `AsinGranularity!`. Indicates the ASIN level at which the data is aggregated. Currently only CHILD is supported. Directive: `@resultRetention(duration: "P30D")`.
- `childAsin`: `String`. The Amazon Standard Identification Number of the child product. Child products are unique, sellable products that are related in our catalog to a single, non-sellable parent product. Note: This field is only present when ASIN aggregation is CHILD or SKU. Directive: `@resultRetention(duration: "P30D")`.
- `endDate`: `Date!`. The end date of the period of the aggregated sales and traffic data. Directive: `@resultRetention(duration: "P30D")`.
- `marketplaceId`: `String!`. The marketplace identifier of the sales and traffic data. Directive: `@resultRetention(duration: "P30D")`.
- `parentAsin`: `String!`. The Amazon Standard Identification Number of the parent product. A parent product appears in our catalog as a non-buyable, generic identifier for a product that has buyable variations (child products). Directive: `@resultRetention(duration: "P30D")`.
- `sales`: `ByAsinSales!`. The sales data for the parentAsin/childAsin/sku within the specified date range.
- `sku`: `String`. The Stock Keeping Unit of the product. The SKU is a seller specific product identifier. Note: This field is only present when ASIN aggregation is SKU. Directive: `@resultRetention(duration: "P30D")`.
- `startDate`: `Date!`. The start date of the period of the aggregated sales and traffic data. Directive: `@resultRetention(duration: "P30D")`.
- `traffic`: `ByAsinTraffic!`. The traffic data for the parentAsin/childAsin/sku within the specified date range.

### `AsinGranularity`

An enumeration.

The ASIN granularity used in aggregation.

- `CHILD`. Sales and traffic data is aggregated by child ASIN.
- `PARENT`. Sales and traffic data is aggregated by parent ASIN.
- `SKU`. Sales and traffic data is aggregated by sku.

### `DateGranularity`

An enumeration.

The date granularity used in aggregation.

- `DAY`. Sales and traffic data is aggregated by day.
- `MONTH`. Sales and traffic data is aggregated by month.
- `WEEK`. Sales and traffic data is aggregated by week.

### `Date`

A scalar.

An RFC-3339 compliant Full Date Scalar. Example: "2023-11-15"

### `Long`

A scalar.

A Scalar for the primitive long type.

### `MarketplaceAsinFilter`

An input.

- `asins`: `[String!]!`. The child asins to fetch sales and traffic trend data for. Maximum size of the list is 30. Note: ASINs with no sales or traffic data in the specified marketplace during the date range will not be included in the results.
- `marketplaceId`: `String!`. The marketplace to retrieve sales and traffic data for.
