#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Services
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerServicesContracts.API.ServiceJobs.Cancellations.Run.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerServicesContracts.API.ServiceJobs.Cancellations.Run.route)
            }
            Self.record("AmazonSellingPartnerServicesContracts.API.ServiceJobs.Completions.Run.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerServicesContracts.API.ServiceJobs.Completions.Run.route)
            }
            Self.record("AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources.Assign.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources.Assign.route)
            }
            Self.record("AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment.Set.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment.Set.route)
            }
            Self.record("AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Add.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Add.route)
            }
            Self.record("AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reschedule.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Reschedule.route)
            }
            Self.record("AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerServicesContracts.API.ServiceJobs.AppointmentSlots.List.route)
            }
            Self.record("AmazonSellingPartnerServicesContracts.API.ServiceJobs.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerServicesContracts.API.ServiceJobs.Get.route) }
            Self.record("AmazonSellingPartnerServicesContracts.API.ServiceJobs.List.route", expected: 10) { Benchmark.consume(AmazonSellingPartnerServicesContracts.API.ServiceJobs.List.route) }
            Self.record("AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Get.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Get.route)
            }
            Self.record("AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Fixed.Get.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Fixed.Get.route)
            }
            Self.record("AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Update.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Update.route)
            }
            Self.record("AmazonSellingPartnerServicesContracts.API.Reservation.Create.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerServicesContracts.API.Reservation.Create.route) }
            Self.record("AmazonSellingPartnerServicesContracts.API.Reservation.Update.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerServicesContracts.API.Reservation.Update.route) }
            Self.record("AmazonSellingPartnerServicesContracts.API.Reservation.Cancel.route", expected: 4) { Benchmark.consume(AmazonSellingPartnerServicesContracts.API.Reservation.Cancel.route) }
            Self.record("AmazonSellingPartnerServicesContracts.API.AppointmentSlots.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerServicesContracts.API.AppointmentSlots.List.route)
            }
            Self.record("AmazonSellingPartnerServicesContracts.API.Documents.Create.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerServicesContracts.API.Documents.Create.route) }
            Self.record("Amazon.`Selling Partner`.Services.Joined.Fields.shape", expected: 2) { Benchmark.consume(Amazon.`Selling Partner`.Services.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.Services.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.Services.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.Services.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Services.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.Services.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.Services.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Services.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
