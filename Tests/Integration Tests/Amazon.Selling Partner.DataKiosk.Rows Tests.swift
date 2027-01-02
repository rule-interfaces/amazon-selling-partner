import Amazon_Selling_Partner_Data_Kiosk
import Amazon_Selling_Partner_Data_Kiosk_Economics
import Amazon_Selling_Partner_Data_Kiosk_Sales_and_Traffic
import Amazon_Selling_Partner_Data_Kiosk_Seller_Analytics
import Amazon_Selling_Partner_Data_Kiosk_Vendor_Analytics
import Byte
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.DataKiosk.Rows Tests` {
    typealias DataKiosk = Amazon.`Selling Partner`.DataKiosk
}

extension `Amazon.Selling Partner.DataKiosk.Rows Tests` {
    private static func date(_ text: String) throws -> Coder::Coder.Text<IETF.RFC.`3339`.FullDate> {
        try Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.coder.parse(json: .string(text))
    }

    private static func asins() throws -> DataKiosk.Rows<(String?, String)> {
        let (start, end) = (try date("2026-11-01"), try date("2026-11-30"))
        return try DataKiosk.Rows(of: DataKiosk.SalesAndTraffic.Query.root) {
            $0.analytics {
                $0.salesAndTrafficByAsin(aggregateBy: .sku, endDate: end, marketplaceIds: ["ATVPDKIKX0DER"], startDate: start) {
                    $0.sku
                    $0.marketplaceId
                }
            }
        }
    }

    @Test
    func `a query of sales and traffic is one text, and each line is a row of it`() throws {
        let rows = try Self.asins()
        #expect(
            rows.query == """
                {
                  analytics_salesAndTraffic_2024_04_24 {
                    salesAndTrafficByAsin(aggregateBy: SKU, endDate: "2026-11-30", marketplaceIds: ["ATVPDKIKX0DER"], startDate: "2026-11-01") {
                      sku
                      marketplaceId
                    }
                  }
                }
                """
        )
        let document = #"{"sku":"A-1","marketplaceId":"ATVPDKIKX0DER"}"# + "\r\n" + #"{"sku":null,"marketplaceId":"ATVPDKIKX0DER"}"# + "\n"
        let read = try rows.rows([Byte](utf8: document))
        #expect(read.map(\.0) == ["A-1", nil])
        #expect(read.map(\.1) == ["ATVPDKIKX0DER", "ATVPDKIKX0DER"])
        #expect(try rows.rows([]).isEmpty)
    }

    @Test
    func `the query is the one createQuery takes`() throws {
        let query = try Self.asins().query
        let request = AmazonSellingPartnerDataKioskContracts.API.Queries.Request.Create(query: query)
        #expect(try AmazonSellingPartnerDataKioskContracts.API.Queries.Request.Create.coder.json(request) == ["query": .string(query)])
    }

    @Test
    func `a query of economics states its inputs, and reads an amount digit for digit`() throws {
        let (start, end) = (try Self.date("2027-01-01"), try Self.date("2027-01-31"))
        let price = try JSON.Decimal.coder.parse(json: try JSON.parse("19.90"))
        let rows = try DataKiosk.Rows(of: DataKiosk.Economics.Query.root) {
            $0.analytics {
                $0.economicsSimulation(
                    actionTypes: [.awd, .sipp],
                    endDate: end,
                    marketplaceId: "ATVPDKIKX0DER",
                    products: [
                        .init(
                            identifier: .init(type: .msku, value: #"MSKU "1""#),
                            inputContext: .init(historicalAverageWeeklySales: 12, itemPrice: .init(amount: price, currencyCode: "USD"))
                        )
                    ],
                    startDate: start
                ) {
                    $0.msku
                    $0.startDate
                    $0.sales {
                        $0.unitsOrdered
                        $0.orderedProductSales {
                            $0.amount
                            $0.currencyCode
                        }
                    }
                }
            }
        }
        #expect(
            rows.query == """
                {
                  analytics_economics_2024_03_15 {
                    economicsSimulation(actionTypes: [AWD, SIPP], endDate: "2027-01-31", marketplaceId: "ATVPDKIKX0DER", \
                products: [{identifier: {type: MSKU, value: "MSKU \\"1\\""}, inputContext: {historicalAverageWeeklySales: 12, \
                itemPrice: {amount: 19.90, currencyCode: "USD"}}}], startDate: "2027-01-01") {
                      msku
                      startDate
                      sales {
                        unitsOrdered
                        orderedProductSales {
                          amount
                          currencyCode
                        }
                      }
                    }
                  }
                }
                """
        )
        let line = #"{"msku":"M","startDate":"2027-01-01","sales":{"unitsOrdered":9007199254740993,"orderedProductSales":{"amount":100.50,"currencyCode":"USD"}}}"#
        let (msku, day, (units, (amount, currency))) = try rows.row(try JSON.parse(line))
        #expect(msku == "M")
        #expect(day == start)
        #expect(units == 9_007_199_254_740_993)
        #expect(try JSON.Decimal.coder.json(amount).serialize() == "100.50")
        #expect(currency == "USD")
    }

    @Test
    func `a query of seller analytics reads the lists within a row`() throws {
        let (start, end) = (try Self.date("2026-11-01"), try Self.date("2026-11-30"))
        let rows = try DataKiosk.Rows(of: DataKiosk.SellerAnalytics.Query.root) {
            $0.analytics {
                $0.sellerAnalyticsView(startDate: start, endDate: end, aggregateBy: .month, currencyCode: "EUR", marketplaceId: ["A1805IZSGTT6HS"]) {
                    $0.metrics {
                        $0.groupByKey { $0.asin }
                        $0.metrics { $0.sales { $0.unitsOrdered { $0.value } } }
                    }
                }
            }
        }
        #expect(rows.query.contains(#"(startDate: "2026-11-01", endDate: "2026-11-30", aggregateBy: MONTH, currencyCode: "EUR", marketplaceId: ["A1805IZSGTT6HS"])"#))
        let line = #"{"metrics":[{"groupByKey":{"asin":"B0"},"metrics":{"sales":{"unitsOrdered":{"value":3}}}},{"groupByKey":{"asin":null},"metrics":{"sales":null}}]}"#
        let metrics = try rows.row(try JSON.parse(line))
        #expect(metrics.map { $0?.0 } == ["B0", nil])
        #expect(metrics.map { $0?.1 } == [3, nil])
    }

    @Test
    func `a query of vendor analytics leaves out an argument that is not given`() throws {
        let (start, end) = (try Self.date("2026-11-01"), try Self.date("2026-11-07"))
        let rows = try DataKiosk.Rows(of: DataKiosk.VendorAnalytics.Query.root) {
            $0.analytics {
                $0.sourcingView(aggregateBy: .week, endDate: end, startDate: start) { $0.totals { $0.costs { $0.netPpm } } }
            }
        }
        #expect(
            rows.query == """
                {
                  analytics_vendorAnalytics_2024_09_30 {
                    sourcingView(aggregateBy: WEEK, endDate: "2026-11-07", startDate: "2026-11-01") {
                      totals {
                        costs {
                          netPPM
                        }
                      }
                    }
                  }
                }
                """
        )
        let margin = try rows.row(try JSON.parse(#"{"totals":{"costs":{"netPPM":0.25}}}"#))
        #expect(try margin.flatMap { $0 }.map { try JSON.Decimal.coder.json($0) } == 0.25)
    }

    @Test(arguments: ["null", "[]", "{}", #"{"sku":"A-1"}"#, #"{"sku":"A-1","marketplaceId":null}"#])
    func `a line that is no row of the query is refused`(line: String) throws {
        let rows = try Self.asins()
        let json = try JSON.parse(line)
        #expect(throws: JSON.Error.self) { try rows.row(json) }
    }

    @Test
    func `a query of two datasets is refused, since their lines cannot be told apart`() throws {
        let (start, end) = (try Self.date("2026-11-01"), try Self.date("2026-11-07"))
        #expect(throws: JSON.Error.self) {
            try DataKiosk.Rows(of: DataKiosk.VendorAnalytics.Query.root) {
                $0.analytics {
                    GraphQL.Builder.buildBlock(
                        $0.sourcingView(aggregateBy: .week, endDate: end, startDate: start) { $0.marketplaceId },
                        $0.manufacturingView(aggregateBy: .week, endDate: end, startDate: start) { $0.marketplaceId }
                    )
                    .map(\.0)
                }
            }
        }
    }
}
