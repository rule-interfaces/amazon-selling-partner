import Amazon_Selling_Partner_Application_Integrations
import JSON
import Testing
#if HTTPClient
    import Amazon_Login
    import Amazon_Selling_Partner
    import Amazon_Selling_Partner_HTTP_Client
    import Byte
    import Clock_Concurrency
    import HTTP
    import HTTP_Client
    import OAuth
    import Time
#endif

@Suite struct `Amazon.SellingPartner.ApplicationIntegrations Tests` {}

extension `Amazon.SellingPartner.ApplicationIntegrations Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("application-integrations-api-model/appIntegrations-2024-04-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.requests(
                paths["/appIntegrations/2024-04-01/notifications/deletion"]["post"]["responses"]["204"],
                at: "POST /appIntegrations/2024-04-01/notifications/deletion 204"
            ),
            as: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.RequestValues.CallAsFunction.self
        )
        count += Example.holds(
            Example.replies(
                paths["/appIntegrations/2024-04-01/notifications"]["post"]["responses"]["200"],
                at: "POST /appIntegrations/2024-04-01/notifications 200"
            ),
            as: Amazon.SellingPartner.ApplicationIntegrations.CreateNotificationResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/appIntegrations/2024-04-01/notifications"]["post"]["responses"]["200"],
                at: "POST /appIntegrations/2024-04-01/notifications 200"
            ),
            as: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request.Create.self
        )
        count += Example.holds(
            Example.requests(
                paths["/appIntegrations/2024-04-01/notifications/{notificationId}/feedback"]["post"]["responses"]["204"],
                at: "POST /appIntegrations/2024-04-01/notifications/{notificationId}/feedback 204"
            ),
            as: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Request.RecordFeedback.self
        )
        #expect(count == 5)
    }
}

#if HTTPClient
    extension `Amazon.SellingPartner.ApplicationIntegrations Tests` {
        actor Service {
            private(set) var asked: [HTTP.Router.Request] = []

            func answer(_ request: HTTP.Router.Request) -> HTTP.Router.Response {
                asked.append(request)
                if request.target.reference?.hasSuffix("/auth/o2/token") == true {
                    let body = #"{"access_token":"access-invented","token_type":"bearer","expires_in":3600}"#
                    return HTTP.Router.Response(status: .ok, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
                }
                return HTTP.Router.Response(status: .noContent, headers: [], content: [])
            }

            nonisolated var client: HTTP.Client { .answered { request in await self.answer(request) } }
        }

        @Test
        func `a call whose reply is no body succeeds on an empty 204`() async throws {
            let wall = Clock.Wall(fixed: Time.Instant(secondsSinceUnixEpoch: 1_798_000_000))
            let service = Service()
            let login = Amazon.Login(
                in: .europe,
                as: try .init("client-invented"),
                secret: OAuth.Hidden(try .init("secret-invented")),
                over: service.client,
                wall: wall
            )
            let credential = try login.credential(refreshing: OAuth.Hidden(.init("refresh-invented")))
            let agent = IETF.RFC.`9110`.Field.Value(unchecked: "Shop/1.0 (Language=Swift)")
            let client = Amazon.SellingPartner.client(in: .europe, by: credential, as: agent, over: service.client, wall: wall)
            let api = AmazonSellingPartnerApplicationIntegrationsContracts.API(over: client)

            try await Amazon.SellingPartner.ApplicationIntegrations.Path(api).notifications.deletion(
                templateId: "template-invented",
                deletionReason: .incorrectContent
            )

            let request = try #require(await service.asked.last)
            #expect(request.method == .post)
            #expect(request.target.reference?.hasSuffix("/appIntegrations/2024-04-01/notifications/deletion") == true)
        }
    }
#endif
