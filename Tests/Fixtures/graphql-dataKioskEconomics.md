# Amazon.`Selling Partner`.DataKiosk.Economics over GraphQL

Written by the generator from the vendor's schema. The descriptions and the directives are the vendor's.

## Directives

- `@resultRetention`. This directive specifies the retention duration of a query containing a particular field. When a query contains multiple fields with different retentions, the shortest (minimum) retention is applied to the query. The retention of a query's resulting documents always matches the retention of the query.
  - `duration`: `String!`. An ISO 8601 duration.
- `@supportsDynamicSandbox`. This directive indicates that the query supports the Selling Partner API dynamic sandbox. Dynamic sandbox requests are accepted only for queries whose schema definition includes this directive.

## Types

### `AdSummary`

A type.

The advertisements spend data summary for the seller's account aggregated by transaction event type: charge.

- `adTypeName`: `String!`. Advertisement type name, for example: "Sponsored Products charge". Directive: `@resultRetention(duration: "P30D")`.
- `charge`: `AggregatedDetail`. Charge aggregated detail for an advertisement type.

### `AggregatedDetail`

A type.

The aggregated transaction detail for the seller's account aggregated by
transaction event type and transaction type, for example: charge and
"fbaFulfillmentFee".

- `amount`: `Amount!`. Amount calculated by rate card. Directive: `@resultRetention(duration: "P30D")`.
- `amountPerUnit`: `Amount`. Final charge amount per unit after promotion and tax are considered. This value is calculated by dividing totalAmount by quantity. This value will be null when quantity is null. Directive: `@resultRetention(duration: "P30D")`.
- `amountPerUnitDelta`: `Amount`. The per unit amount delta is calculated by subtracting the previous amountPerUnit from the current amountPerUnit. This value is mainly used to indicate the change in amountPerUnit before and after an Amazon fee change. This value will be null if there are no Amazon fee change in the selected time range or if the previous amountPerUnit is null. Example: if the previous amountPerUnit is $5 and the current amountPerUnit is $7, the amountPerUnitDelta would be $2. Directive: `@resultRetention(duration: "P30D")`.
- `promotionAmount`: `Amount!`. The promotion amount associated with this transaction type. This value is deducted from amount when computing totalAmount. Directive: `@resultRetention(duration: "P30D")`.
- `quantity`: `Float`. Charged quantity for a given product in the seller's account. When the fee is not charged on a per unit basis, this value may be null or may not be an integer. Directive: `@resultRetention(duration: "P30D")`.
- `taxAmount`: `Amount!`. The tax amount associated with this transaction type. This value is added to amount when computing totalAmount. Directive: `@resultRetention(duration: "P30D")`.
- `totalAmount`: `Amount!`. Final charge amount after promotion and tax are considered. This value is calculated as amount - promotionAmount + taxAmount. Directive: `@resultRetention(duration: "P30D")`.

### `Amount`

A type.

Monetary amount with the corresponding currency code.

- `amount`: `Float!`. The amount.
- `currencyCode`: `String!`. Currency code of the amount in ISO 4217 format.

### `Analytics`

A type.

A root type for seller economics queries version 2024_03_15.

- `economics`: `[Economics]`. A query to retrieve seller economics data for the seller's account aggregated by date and product identifier. The seller economics data consists of aggregated sales, fees, and cost for selected period. The data sets are refreshed daily with the latest sales, fees, and cost data. The supported fee types and advertisement charge types can be found [here](https://sellercentral.amazon.com/gp/help/GZ8Y22NL2FSRY8M5).
  - `aggregateBy`: `EconomicsAggregation`. Determines how the seller economics data should be aggregated. By default it's aggregated by MSKU and DAY.
  - `endDate`: `Date!`. The end date of the seller economics data to retrieve. If the provided end date occurs mid-week or mid-month in UTC+0 timezone, the preceding Saturday for WEEK date granularity or the last day of the previous month for MONTH date granularity will be used instead.
  - `includeComponentsForFeeTypes`: `[FeeType]`. Specifies which fee types to breakdown into individual components.
  - `marketplaceIds`: `[String!]!`. The marketplace identifiers to retrieve seller economics data for.
  - `startDate`: `Date!`. The start date of the seller economics data to retrieve. The start date must be no more than two years ago. If the provided start date occurs mid-week or mid-month in UTC+0 timezone, the following Sunday for WEEK date granularity or the first day of the next month for MONTH date granularity will be used instead.
- `economicsPreview`: `[Economics]`. A query to preview seller economics data for the seller's account aggregated by date range specified by startDate and endDate. The seller preview economics data consists of aggregated estimated sales, fees, and cost for selected period. The data sets are refreshed daily with the latest estimated sales, fees, and cost data. The supported fee types and advertisement charge types can be found [here](https://sellercentral.amazon.com/help/hub/reference/GQNVDV46U9JQ25HY).
  - `aggregateBy`: `EconomicsPreviewAggregation`. This determines how the seller economics data should be aggregated. For economics preview, the currently supported product identifier and date aggregation level are MSKU and RANGE respectively.
  - `endDate`: `Date!`. The end date of the seller economics preview data to retrieve. The end date must be no more than 120 days after today.
  - `feeTypes`: `[PreviewFeeType!]!`. Specifies which fee types to preview. Supported fee types can be found [here](https://sellercentral.amazon.com/help/hub/reference/GQNVDV46U9JQ25HY).
  - `marketplaceIds`: `[String!]!`. The marketplace identifiers to retrieve seller preview economics data for.
  - `startDate`: `Date!`. The start date of the seller preview economics data to retrieve. The start date must be not earlier than today.
- `economicsSimulation`: `[Economics]`. A query that simulates seller economics data for specified items, aggregated by a date range between startDate and endDate. The data includes estimated sales, fees, and costs, which vary based on the action type during the selected period.
  - `actionTypes`: `[ActionType!]!`. Specifies which action types to simulate.
  - `endDate`: `Date!`. The end date of the seller economics simulation data to retrieve. The end date must be no more than 90 days after today.
  - `marketplaceId`: `String!`. The marketplace identifiers to retrieve seller simulation economics data for.
  - `products`: `[Product!]!`. List of products to include in the economics simulation. Maximum 100 products per request. Each product must contain required identifiers for fee calculations.
  - `startDate`: `Date!`. The start date of the seller economics simulation data to retrieve. The start date must be not earlier than today.

### `Economics`

A type.

The seller economics data for a given product in the seller's account.

- `ads`: `[AdSummary]`. The advertising spend data for the product within the specified date range.
- `childAsin`: `String`. The Amazon Standard Identification Number of the child product. Child products are unique, sellable products that are related in our catalog to a single, non-sellable parent product. Note: This field is only present when product aggregation is CHILD_ASIN, FNSKU or MSKU. Directive: `@resultRetention(duration: "P30D")`.
- `cost`: `PerUnitCost`. The off Amazon cost provided by the seller for this product (per unit). The off Amazon cost can be provided on [SKU Central](https://sellercentral.amazon.com/skucentral?mSku=xxx) and [Revenue Calculator](https://sellercentral.amazon.com/revcal).
- `endDate`: `Date!`. The end date of the seller economics data. Note that this date may be adjusted to the end of DateGranularity. Directive: `@resultRetention(duration: "P30D")`.
- `fees`: `[FeeSummary]!`. The fees applied to the product within the specified date range.
- `fnsku`: `String`. The Fulfillment Network Stock Keeping Unit (FNSKU) of the product. Note: This field is only present when product aggregation is FNSKU or MSKU. This field may be null when product aggregation is MSKU and the row is associated with more than one FNSKU. Directive: `@resultRetention(duration: "P30D")`.
- `marketplaceId`: `String!`. The marketplace identifier of the seller economics data. Directive: `@resultRetention(duration: "P30D")`.
- `msku`: `String`. The Merchant Stock Keeping Unit (MSKU) of the product. Note: This field is only present when product aggregation is FNSKU or MSKU. This field may be null when product aggregation is FNSKU and the row is associated with more than one MSKU. Directive: `@resultRetention(duration: "P30D")`.
- `netProceeds`: `NetProceeds!`. The net proceeds for this product within the specified date range. The value remains unchanged regardless of whether sales, fees, ads, or cost are selected in the query.
- `parentAsin`: `String!`. The Amazon Standard Identification Number of the parent product. A parent product appears in our catalog as a non-buyable, generic identifier for a product that has buyable variations (child products). Directive: `@resultRetention(duration: "P30D")`.
- `sales`: `Sales!`. The sales data for the product within the specified date range.
- `startDate`: `Date!`. The start date of the seller economics data. Note that this date may be adjusted to the start of DateGranularity. Directive: `@resultRetention(duration: "P30D")`.

### `EconomicsProperty`

A type.

The properties used in economics calculation.

- `propertyName`: `String!`. Property name Directive: `@resultRetention(duration: "P30D")`.
- `propertyValue`: `String!`. Property value Directive: `@resultRetention(duration: "P30D")`.

### `FbaPerUnitCost`

A type.

The item level per unit cost provided by the seller and applicable to
Fulfillment by Amazon (FBA) products. Fields in this type will be null if not
provided by the seller.

- `shippingToAmazonCost`: `Amount`. Cost of shipping the Fulfillment by Amazon (FBA) item to an Amazon fulfillment center. This value is provided by the seller and applicable to Fulfillment by Amazon (FBA) products. Directive: `@resultRetention(duration: "P30D")`.

### `Fee`

A type.

A fee applied to a given product in the seller's account within a given date
range. Fee information can be found
[here](https://sellercentral.amazon.com/gp/help/GZ8Y22NL2FSRY8M5).

- `aggregatedDetail`: `AggregatedDetail!`. Fee aggregated transaction detail.
- `components`: `[FeeComponent]`. A breakdown of the fee into individual components. This field will be null for fee types that cannot be divided into individual components.
- `endDate`: `Date`. The end date of the seller economics data for current fee. In most cases, this value is the same as the request 'endDate'. However, when the request date range includes the Amazon fee change date, in order to better show the impact of the Amazon fee changes before and after the fee change date, the response will split the request date range and display the fee separately. This will cause the 'endDate' in 'Fee' to be different than the request 'endDate'. Example: If the request date range is [2024-07-01, 2024-07-30] and the Amazon fee change date is 2024-07-15, then the request date range will be split into [2024-07-01, 2024-07-14], [2024-07-15, 2024-07-30]. Directive: `@resultRetention(duration: "P30D")`.
- `identifier`: `String!`. A unique identifier used to track this fee Directive: `@resultRetention(duration: "P30D")`.
- `properties`: `[EconomicsProperty]`. The properties used to calculate the 'aggregatedDetail' value in 'Fee'. Example: Product Size Tier, an important property that determines the amountPerUnit of FBA_FULFILLMENT_FEE.
- `startDate`: `Date`. The start date of the seller economics data for current fee. In most cases, this value is the same as the request 'startDate'. However, when the request date range includes the Amazon fee change date, in order to better show the impact of the Amazon fee changes before and after the fee change date, the response will split the request date range and display the fee separately. This will cause the 'startDate' in 'Fee' to be different than the request 'startDate'. Example: If the request date range is [2024-07-01, 2024-07-30] and the Amazon fee change date is 2024-07-15, then the request date range will be split into [2024-07-01, 2024-07-14], [2024-07-15, 2024-07-30]. Directive: `@resultRetention(duration: "P30D")`.

### `FeeComponent`

A type.

The fee component data applied to a given product in the seller's account within
a given date range. It's breakdown of parent fee.

- `aggregatedDetail`: `AggregatedDetail!`. Fee component aggregated detail.
- `name`: `String!`. Fee component name, for example: "Base fulfillment fee". Directive: `@resultRetention(duration: "P30D")`.
- `properties`: `[EconomicsProperty]`. The properties used to calculate the 'aggregatedDetail' value in 'FeeComponent'. Example: Product Size Tier, an important property that determines the amountPerUnit of FBA_FULFILLMENT_FEE component.

### `FeeSummary`

A type.

The fees data summary for the seller's account aggregated by transaction event type: charge.

- `charge`: `Fee`. Charge summary for a fee type. Deprecated: No longer recommended. Use the `charges` field to retrieve the charge summary.
- `charges`: `[Fee]`. Charge summary for a fee type.
- `feeTypeName`: `String!`. Fee type name, for example: "FBA fulfillment fees" Directive: `@resultRetention(duration: "P30D")`.

### `MfnPerUnitCost`

A type.

The item level per unit cost provided by the seller and applicable to Merchant
Fulfilled Network (MFN) products. Fields in this type will be null if not
provided by the seller.

- `fulfillmentCost`: `Amount`. Cost of fulfilling an order containing the product, including labor, packing material, shipping to customer, customer service etc. This value is provided by the seller and applicable to Merchant Fulfilled Network (MFN) products. Directive: `@resultRetention(duration: "P30D")`.
- `storageCost`: `Amount`. Cost to store a single unit of the product per month. This value is provided by the seller and applicable to Merchant Fulfilled Network (MFN) products. Directive: `@resultRetention(duration: "P30D")`.

### `NetProceeds`

A type.

The net proceeds for a given product in the seller's account for a given time
range. These fields are calculated as sales.netProductSales - sum of
fees.charge.totalAmount - sum of ads.charge.totalAmount - (cost of Merchant
Fulfilled Network (MFN) products or cost of Fulfillment by Amazon (FBA)
products) * sales.netUnitsSold.

- `perUnit`: `Amount`. Net proceeds per unit for a given product in the seller's account for a given time range. This value is calculated by dividing total by sales.netUnitsSold. Directive: `@resultRetention(duration: "P30D")`.
- `total`: `Amount`. "Total net proceeds for a given product in the seller's account for a given time range. Directive: `@resultRetention(duration: "P30D")`.

### `PerUnitCost`

A type.

The item level per unit cost provided by seller. Fields in this type will be null if not provided by the seller.

- `costOfGoodsSold`: `Amount`. Cost to manufacture or acquire the product. This value is provided by the seller and is applicable to both Fulfillment by Amazon (FBA) and Merchant Fulfilled Network (MFN) products. Directive: `@resultRetention(duration: "P30D")`.
- `fbaCost`: `FbaPerUnitCost`. The item level per unit cost provided by the seller and applicable to Fulfillment by Amazon (FBA) products.
- `mfnCost`: `MfnPerUnitCost`. The item level per unit cost provided by the seller and applicable to Merchant Fulfilled Network (MFN) products.
- `miscellaneousCost`: `Amount`. Miscellaneous costs not related to this specific product, ex: overhead, etc. This value is provided by the seller and applicable to both Fulfillment by Amazon (FBA) and Merchant Fulfilled Network (MFN) products. Directive: `@resultRetention(duration: "P30D")`.

### `Query`

A type.

A root type for queries

- `analytics_economics_2024_03_15`: `Analytics_Economics_2024_03_15`. Seller economics queries version 2024_03_15.

### `Sales`

A type.

The sales data for a given product in the seller's account within a given date range.

- `averageSellingPrice`: `Amount`. The average price of the units sold in the selected time period, calculated by dividing the orderedProductSales by unitsOrdered for the selected time period. This field will be null when unitsOrdered is 0. Directive: `@resultRetention(duration: "P30D")`.
- `netProductSales`: `Amount!`. The amount of net product sales, calculated by orderedProductSales - refundedProductSales. Directive: `@resultRetention(duration: "P30D")`.
- `netUnitsSold`: `Long!`. The number of net units sold for the selected time period, calculated by unitsOrdered - unitsRefunded. Directive: `@resultRetention(duration: "P30D")`.
- `orderedProductSales`: `Amount!`. The amount of ordered product sales, calculated by multiplying the price of products and the number of units sold for the selected time period. Directive: `@resultRetention(duration: "P30D")`.
- `refundedProductSales`: `Amount!`. The amount of refunded product sales for the selected time period, it's counted by refund request time. Directive: `@resultRetention(duration: "P30D")`.
- `unitsOrdered`: `Long!`. The number of units ordered for the selected time period. Example: For an order containing 2 copies of book A and 3 copies of book B, the number of orders is 1, the number of order items is 2 (book A and book B), and the number of units is 5 (2 + 3). Directive: `@resultRetention(duration: "P30D")`.
- `unitsRefunded`: `Long!`. The number of units refunded in the selected time period. Directive: `@resultRetention(duration: "P30D")`.

### `ActionType`

An enumeration.

Supported action types in economic simulations. Economic results will only be
returned for products eligible for the selected actions.

- `AWD`. Amazon Warehousing and Distribution - simulate business impact of using AWD services. Provides upstream supply chain solutions including bulk storage and automatic replenishment. For details, refer to [Amazon Warehousing and Distribution](https://sellercentral.amazon.com/help/hub/reference/external/GF6ZC8VEBM7HCEGV).
- `SIPP`. Ships in Product Packaging program - simulate business impact of adding products to this program. Reduces packaging waste and costs by shipping items in their original packaging. For details, refer to [Ships in Product Packaging](https://sellercentral.amazon.com/help/hub/reference/external/GDTDMAWM8FG2CX6U).

### `DateGranularity`

An enumeration.

The date granularity used in aggregation.

- `DAY`. Seller economics data is aggregated by day against marketplace local time.
- `MONTH`. Seller economics data is aggregated by month against marketplace local time.
- `RANGE`. Seller economics data is aggregated by the entire date range specified by startDate and endDate.
- `WEEK`. Seller economics data is aggregated by week against marketplace local time, Sunday is the first day of the week.

### `EconomicsPreviewDateGranularity`

An enumeration.

The date granularity used in economics preview aggregation.

- `RANGE`. Seller economics preview data is aggregated by the entire date range specified by startDate and endDate.

### `EconomicsPreviewProductIdentifierGranularity`

An enumeration.

The product identifier granularity used in economics preview aggregation.

- `MSKU`. Seller Economics preview data is aggregated by merchant sku.

### `FeeType`

An enumeration.

The fee type used in filter fee components generation.

- `FBA_FULFILLMENT_FEE`. Fulfillment by Amazon (FBA) Fulfillment Fees, including base rate and surcharges.
- `FBA_STORAGE_FEE`. Fulfillment by Amazon (FBA) Monthly Inventory Storage Fee, including base rate and surcharges.

### `PreviewFeeType`

An enumeration.

The fee types supported in economics preview.

- `AGED_INVENTORY_SURCHARGE`. Aged Inventory Surcharge, previously known as the Long-term Storage Fee. For details about this fee, refer to [Aged inventory surcharge](https://sellercentral.amazon.com/help/hub/reference/external/GJQNPA23YWVA4SBD).
- `BASE_FBA_FULFILLMENT_FEE`. Fulfillment by Amazon (FBA) Fulfillment Fee, base fee. For details about this fee, refer to [FBA base fee](https://sellercentral.amazon.com/help/hub/reference/external/GPDC3KPYAGDTVDJP).
- `BASE_MONTHLY_STORAGE_FEE`. Monthly Inventory Storage Fee, base fee. For details about this fee, refer to [Monthly inventory storage fee](https://sellercentral.amazon.com/help/hub/reference/external/G3EDYEF6KUCFQTNM).
- `CLOSING_FEES`. Closing Fees, also know as Variable Closing Fees. For details about this fee, refer to [Closing fees](https://sellercentral.amazon.com/help/hub/reference/external/GKD9U5REK5DKB38Y).
- `COUPON_UPFRONT_FEE`. Coupon Fees. For details about these fees, refer to [Coupon fees](https://sellercentral.amazon.com/help/hub/reference/external/GM2HYLSWFBZ267BB).
- `COUPON_VARIABLE_FEE`
- `DEAL_UPFRONT_FEE`. Deal Fees. For details about these fees, refer to [Deal fees](https://sellercentral.amazon.com/help/hub/reference/external/G202111590).
- `DEAL_VARIABLE_FEE`
- `DIGITAL_SERVICES_FEE_FBA`
- `DIGITAL_SERVICES_FEE_SOA`. Digital Services Fees. For details about these fees, refer to [Digital services fees](https://sellercentral.amazon.com/help/hub/reference/external/GMVQXVHHG8Q8KN7L).
- `FBA_DISPOSAL_FEE`. Fulfillment by Amazon (FBA) Disposal Order Fee. For details about this fee, refer to [FBA disposal order fees](https://sellercentral.amazon.com/help/hub/reference/external/G5FKTA8LXU4TZPD5).
- `FBA_FULFILLMENT_FEES`. Fulfillment by Amazon (FBA) Fulfillment Fees, including base rate and surcharges.
- `FBA_INBOUND_PLACEMENT_SERVICE_FEE`. Fulfillment by Amazon (FBA) Inbound Placement Service Fee. For details about this fee, refer to [FBA inbound placement service fee](https://sellercentral.amazon.com/help/hub/reference/external/GC3Q44PBK8BXQW3Z).
- `FBA_REMOVAL_FEE`. Fulfillment by Amazon (FBA) Removal Order Fee. For details about this fee, refer to [FBA removal order fees](https://sellercentral.amazon.com/help/hub/reference/external/G9W7FVTLY343ZBKN).
- `FUEL_AND_LOGISTICS_RELATED_SURCHARGE`. Fulfillment by Amazon (FBA) Fulfillment Fee Fuel and Logistics-Related Surcharge. For details about this fee, refer to [Fuel and logistics-related surcharge](https://sellercentral.amazon.com/help/hub/reference/external/GPDC3KPYAGDTVDJP).
- `HIGH_RETURN_RATE_FEE`. High Return Rate Fee, also know as Returns Processing Fee for Non-apparel and Non-shoes. For details about this fee, refer to [High return rate fee](https://sellercentral.amazon.com/help/hub/reference/external/G64LS955WNFT6EDP).
- `LOW_INVENTORY_LEVEL_FEE`. Fulfillment by Amazon (FBA) Fulfillment Fee Low Level Inventory Surcharge. For details about this fee, refer to [FBA low level inventory surcharge](https://sellercentral.amazon.com/help/hub/reference/external/GV43F6S76Y9DHYRH).
- `MONTHLY_INVENTORY_STORAGE_FEES`. Monthly Inventory Storage Fees, including base rate and surcharges.
- `PAN_EU_OVERSIZE_FEE`. Fulfillment by Amazon (FBA) Fulfillment Fee Pan-EU Oversize Surcharge. For details about this fee, refer to [Pan-EU FBA oversize surcharge](https://sellercentral-europe.amazon.com/help/hub/reference/external/GQP742SNPWTVNGVA).
- `PER_ITEM_SELLING_FEES`. Per-item Selling Fees, also know as Fixed Closing Fee. For details about this fee, refer to [Per-item selling fees](https://sellercentral.amazon.com/help/hub/reference/external/G8TPCFJRDFPKAZ6M).
- `REFERRAL_FEES`. Referral Fees. For details about this fee, refer to [Referral fees](https://sellercentral.amazom.com/help/hub/reference/external/GTG4BAWSY39Z98Z3).
- `RETURN_PROCESSING_FEE`. Return Processing Fee, also know as Returns Processing Fee for apparel and shoes. For details about this fee, refer to [Return processing fee](https://sellercentral.amazon.com/help/hub/reference/external/G64LS955WNFT6EDP).
- `SPONSORED_PRODUCTS_CHARGES`. Sponsored Products Charges. For details about this fee, refer to [Sponsored product charges](https://advertising.amazon.com/help/GY3YNTWRZYVPLADL).
- `STORAGE_UTILIZATION_SURCHARGE`. Monthly Inventory Storage Fee Storage Utilization Surcharge. For details about this fee, refer to [Monthly inventory storage - storage utilization surcharge](https://sellercentral.amazon.com/help/hub/reference/external/G3EDYEF6KUCFQTNM).

### `ProductIdentifierGranularity`

An enumeration.

The product identifier granularity used in aggregation.

- `CHILD_ASIN`. Seller Economics data is aggregated by child ASIN.
- `MSKU`. Seller Economics data is aggregated by merchant sku.
- `PARENT_ASIN`. Seller Economics data is aggregated by parent ASIN.

### `ProductIdentifierType`

An enumeration.

The productIdentifier types that are supported in economics simulation.

- `ASIN`. Amazon Standard Identification Number - unique catalog identifier
- `FNSKU`. Fulfillment Network SKU - warehouse/fulfillment identifier
- `MSKU`. Merchant SKU - seller's unique identifier for this product

### `Date`

A scalar.

An RFC-3339 compliant Full Date Scalar. Example: "2024-03-15"

### `Long`

A scalar.

A Scalar for the primitive long type.

### `AmountInput`

An input.

Monetary amount with the corresponding currency code.

- `amount`: `Float!`. The amount.
- `currencyCode`: `String!`. Currency code of the amount in ISO 4217 format.

### `EconomicsAggregation`

An input.

Defines how the seller economics data will be aggregated.

- `date`: `DateGranularity`. The date granularity used in aggregation. By default the results will be aggregated by DAY.
- `productId`: `ProductIdentifierGranularity`. The product identifier granularity used in aggregation. By default the results will be aggregated by MSKU.

### `EconomicsPreviewAggregation`

An input.

Defines how the seller economics preview data will be aggregated.

- `date`: `EconomicsPreviewDateGranularity`. The date granularity used in aggregation. By default the results will be aggregated by RANGE.
- `productId`: `EconomicsPreviewProductIdentifierGranularity`. The product identifier granularity used in aggregation. By default the results will be aggregated by MSKU.

### `Product`

An input.

A product entity with various Amazon identifiers and input context.
This type contains the core identifiers used across Amazon's fulfillment and catalog systems
@example
{
  idType: ASIN
  idValue: "B08N5WRWNW"
  inputContext: { ... }
}

- `identifier`: `ProductIdentifier!`. The product identifier.
- `inputContext`: `ProductInputContext`. Context information about how this product data was input/sourced.

### `ProductIdentifier`

An input.

The product identifier.

- `type`: `ProductIdentifierType!`. The type of the product identifier.
- `value`: `String!`. The value of the product identifier.

### `ProductInputContext`

An input.

Input context containing operational and financial parameters for product
processing. This type captures the business context needed for seller economics calculations.
@example
{
  itemPrice: { amount: 29.99, currencyCode: "USD" }
  shippingCost: { amount: 1.99, currencyCode: "USD" }
  unitPerCarton: 12
  historicalAverageWeeklySales: 150
  sendToAWDQuantity: 500
  shipmentLeadTime: 2
}

- `historicalAverageWeeklySales`: `Long`. Historical Weekly Sales (units). Default value calculated based on the average weekly sales in the past 90 days.
- `itemPrice`: `AmountInput`. The item price, will use default value of the listing if it is empty.
- `sendToAWDQuantity`: `Long`. Send to AWD quantity - units allocated to Amazon Warehousing and Distribution. Default value is 12 weeks of Historical Weekly Sales.
- `shipmentLeadTime`: `Long`. Shipment lead time (weeks) - time required from shipment to delivery for supply planning. Default value is 1 week.
- `shippingCost`: `AmountInput`. The shipping cost, will use default value of the listing if it is empty.
- `unitPerCarton`: `Long`. Units per carton - packaging configuration for AWD shipping and inventory management. Default value is 20 units per carton.
