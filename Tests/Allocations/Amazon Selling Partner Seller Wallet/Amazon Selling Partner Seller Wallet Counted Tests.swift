#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Seller_Wallet
    import Benchmark
    import Byte
    import Coder
    import Decimal
    import HTTP_Router
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `A preview of a transfer, whose amount is a decimal`() throws {
            typealias Query = AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Request.GetQuery
            let reply = """
                {"baseAmount":{"currencyCode":"EUR","currencyAmount":500.0},"fxRateDetails":{"fxRateId":"UNIQUE_FX_RATE_ID_1","baseRate":7.6915,\
                "effectiveFxRate":7.6084,"rateDirection":"BUY"},"transferAmount":{"currencyCode":"CNY","currencyAmount":3804.2},"fees":[{"feeId":"Unique_FeeId_001",\
                "feeType":"TRANSACTION_FEE","feeRateValue":"0.9","feeAmount":{"currencyCode":"EUR","currencyAmount":4.5}}]}
                """
            let content = reply.utf8.map(Byte.init(bitPattern:))
            #expect(try Amazon.`Selling Partner`.SellerWallet.TransferRatePreview.coder.parse(json: JSON.coder.parse(content.span)).fees.count == 1)
            let amount = Coder.Text<Decimal.Format128>(500) { _ in "500" }
            let api = AmazonSellingPartnerSellerWalletContracts.API(
                sending: { (_: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
                    HTTP.Router.Response(status: .ok, headers: [], content: content)
                }
            )
            let preview = Amazon.`Selling Partner`.SellerWallet.Path(api).transferPreview
            Self.record(
                "AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Request.GetQuery.init(sourceCountryCode:sourceCurrencyCode:destinationCountryCode:destinationCurrencyCode:baseAmount:marketplaceId:)",
                expected: 0
            ) {
                Benchmark.consume(
                    Query(sourceCountryCode: "EU", sourceCurrencyCode: "EUR", destinationCountryCode: "CN", destinationCurrencyCode: "CNY", baseAmount: amount, marketplaceId: "A1RKKUPIHCS9HS")
                )
            }
            Self.record(
                "Amazon.`Selling Partner`.SellerWallet.Path.TransferPreview.get(sourceCountryCode:sourceCurrencyCode:destinationCountryCode:destinationCurrencyCode:baseAmount:marketplaceId:)",
                within: {
                    let query = Query(
                        sourceCountryCode: "EU",
                        sourceCurrencyCode: "EUR",
                        destinationCountryCode: "CN",
                        destinationCurrencyCode: "CNY",
                        baseAmount: amount,
                        marketplaceId: "A1RKKUPIHCS9HS"
                    )
                    do throws(Amazon.`Selling Partner`.SellerWallet.Failure) {
                        Benchmark.consume(try await api.transferPreview.get(query).body)
                    } catch {}
                },
                {
                    do throws(Amazon.`Selling Partner`.SellerWallet.Failure) {
                        Benchmark.consume(
                            try await preview.get(
                                sourceCountryCode: "EU",
                                sourceCurrencyCode: "EUR",
                                destinationCountryCode: "CN",
                                destinationCurrencyCode: "CNY",
                                baseAmount: amount,
                                marketplaceId: "A1RKKUPIHCS9HS"
                            )
                        )
                    } catch {}
                }
            )
            Self.record(
                "Amazon.`Selling Partner`.SellerWallet.Path.TransferPreview.getReply(sourceCountryCode:sourceCurrencyCode:destinationCountryCode:destinationCurrencyCode:baseAmount:marketplaceId:)",
                within: {
                    let query = Query(
                        sourceCountryCode: "EU",
                        sourceCurrencyCode: "EUR",
                        destinationCountryCode: "CN",
                        destinationCurrencyCode: "CNY",
                        baseAmount: amount,
                        marketplaceId: "A1RKKUPIHCS9HS"
                    )
                    do throws(Amazon.`Selling Partner`.SellerWallet.Failure) {
                        Benchmark.consume(try await api.transferPreview.get(query))
                    } catch {}
                },
                {
                    do throws(Amazon.`Selling Partner`.SellerWallet.Failure) {
                        Benchmark.consume(
                            try await preview.getReply(
                                sourceCountryCode: "EU",
                                sourceCurrencyCode: "EUR",
                                destinationCountryCode: "CN",
                                destinationCurrencyCode: "CNY",
                                baseAmount: amount,
                                marketplaceId: "A1RKKUPIHCS9HS"
                            )
                        )
                    } catch {}
                }
            )
        }
    }
#endif
