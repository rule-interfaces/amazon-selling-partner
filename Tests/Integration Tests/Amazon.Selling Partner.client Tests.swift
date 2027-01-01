#if HTTPClient
    import Amazon_Login
    import Amazon_Selling_Partner_HTTP_Client
    import Amazon_Selling_Partner_Orders
    import Amazon_Selling_Partner_Tokens
    import Byte
    import Clock_Concurrency
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_6749
    import OAuth
    import Testing
    import Time

    @Suite struct `Amazon.Selling Partner.client Tests` {}

    extension `Amazon.Selling Partner.client Tests` {
        actor Service {
            private(set) var asked: [HTTP.Router.Request] = []

            func answer(_ request: HTTP.Router.Request) -> HTTP.Router.Response {
                asked.append(request)
                let isLogin = request.target.reference?.hasSuffix("/auth/o2/token") == true
                let body = isLogin ? #"{"access_token":"access-invented","token_type":"bearer","expires_in":3600}"# : #"{"orders":[]}"#
                return HTTP.Router.Response(status: .ok, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            }

            nonisolated var client: HTTP.Client { .answered { request in await self.answer(request) } }
        }

        static let wall = Clock.Wall(fixed: Time.Instant(secondsSinceUnixEpoch: 1_798_000_000))
        static let agent = IETF.RFC.`9110`.Field.Value(unchecked: "Shop/1.0 (Language=Swift)")

        static func login(over client: HTTP.Client) throws -> Amazon.Login {
            Amazon.Login(
                in: .europe,
                as: try .init("client-invented"),
                secret: OAuth.Hidden(try .init("secret-invented")),
                over: client,
                wall: wall
            )
        }

        @Test
        func `a call is one whole request, with the token of the seller, the date and the name of the application`() async throws {
            let service = Service()
            let credential = try Self.login(over: service.client).credential(refreshing: OAuth.Hidden(.init("refresh-invented")))
            let client = Amazon.`Selling Partner`.client(in: .europe, by: credential, as: Self.agent, over: service.client, wall: Self.wall)
            let orders = Amazon.`Selling Partner`.Orders.Path(Amazon.`Selling Partner`.Orders.API(over: client)).orders
            _ = try await orders.list(fulfillmentStatuses: [.unshipped], marketplaceIds: ["A1805IZSGTT6HS"])
            _ = try await orders.list(fulfillmentStatuses: [.unshipped], marketplaceIds: ["A1805IZSGTT6HS"])

            let asked = await service.asked
            #expect(asked.count == 3)
            let request = try #require(asked.last)
            #expect(request.method == .get)
            #expect(
                request.target.reference
                    == "https://sellingpartnerapi-eu.amazon.com/orders/2026-01-01/orders?fulfillmentStatuses=UNSHIPPED&marketplaceIds=A1805IZSGTT6HS"
            )
            #expect(request.headers[.init(unchecked: "x-amz-access-token")].map(\.text) == ["access-invented"])
            #expect(request.headers[.init(unchecked: "x-amz-date")].map(\.text) == ["20261223T042640Z"])
            #expect(request.headers[.userAgent].map(\.text) == ["Shop/1.0 (Language=Swift)"])
            #expect(request.headers[.authorization].isEmpty)
            #expect(request.content == nil)
        }

        @Test
        func `a restricted data token takes the place of the access token`() async throws {
            let service = Service()
            let client = try Amazon.`Selling Partner`.client(
                in: .america,
                for: .sandbox,
                restricted: OAuth.Hidden("restricted-invented"),
                as: Self.agent,
                over: service.client,
                wall: Self.wall
            )
            _ = try await Amazon.`Selling Partner`.Tokens.Path(Amazon.`Selling Partner`.Tokens.API(over: client)).restrictedDataToken
                .create(restrictedResources: [.init(method: .get, path: "/mfn/v0/shipments/{shipmentId}")])

            let request = try #require(await service.asked.first)
            #expect(request.method == .post)
            #expect(request.target.reference == "https://sandbox.sellingpartnerapi-na.amazon.com/tokens/2021-03-01/restrictedDataToken")
            #expect(request.headers[.init(unchecked: "x-amz-access-token")].map(\.text) == ["restricted-invented"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"restrictedResources":[{"method":"GET","path":"/mfn/v0/shipments/{shipmentId}"}]}"#
            )
        }

        @Test
        func `each region has its address, and its sandbox`() {
            let addresses = Amazon.Login.Region.allCases.flatMap { region in
                Amazon.`Selling Partner`.Stage.allCases.map { Amazon.`Selling Partner`.origin(in: region, for: $0).value }
            }
            #expect(
                addresses == [
                    "https://sellingpartnerapi-na.amazon.com", "https://sandbox.sellingpartnerapi-na.amazon.com",
                    "https://sellingpartnerapi-eu.amazon.com", "https://sandbox.sellingpartnerapi-eu.amazon.com",
                    "https://sellingpartnerapi-fe.amazon.com", "https://sandbox.sellingpartnerapi-fe.amazon.com",
                ]
            )
        }
    }
#endif
