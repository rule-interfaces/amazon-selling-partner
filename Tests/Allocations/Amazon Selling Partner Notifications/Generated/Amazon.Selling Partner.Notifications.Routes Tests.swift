#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Notifications
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerNotificationsContracts.API.Subscriptions.List.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerNotificationsContracts.API.Subscriptions.List.route)
            }
            Self.record("AmazonSellingPartnerNotificationsContracts.API.Subscriptions.GetNotificationTypeQuery.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerNotificationsContracts.API.Subscriptions.GetNotificationTypeQuery.route)
            }
            Self.record("AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Create.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Create.route)
            }
            Self.record("AmazonSellingPartnerNotificationsContracts.API.Subscriptions.GetNotificationTypeSubscriptionId.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerNotificationsContracts.API.Subscriptions.GetNotificationTypeSubscriptionId.route)
            }
            Self.record("AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Delete.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerNotificationsContracts.API.Subscriptions.Delete.route)
            }
            Self.record("AmazonSellingPartnerNotificationsContracts.API.Subscriptions.SendTestNotification.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerNotificationsContracts.API.Subscriptions.SendTestNotification.route)
            }
            Self.record("AmazonSellingPartnerNotificationsContracts.API.Destinations.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerNotificationsContracts.API.Destinations.List.route)
            }
            Self.record("AmazonSellingPartnerNotificationsContracts.API.Destinations.Create.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerNotificationsContracts.API.Destinations.Create.route)
            }
            Self.record("AmazonSellingPartnerNotificationsContracts.API.Destinations.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerNotificationsContracts.API.Destinations.Get.route)
            }
            Self.record("AmazonSellingPartnerNotificationsContracts.API.Destinations.Delete.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerNotificationsContracts.API.Destinations.Delete.route)
            }
            Self.record("Amazon.`Selling Partner`.Notifications.Joined.Fields.shape", expected: 2) { Benchmark.consume(Amazon.`Selling Partner`.Notifications.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.Notifications.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.Notifications.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.Notifications.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Notifications.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.Notifications.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.Notifications.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Notifications.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
