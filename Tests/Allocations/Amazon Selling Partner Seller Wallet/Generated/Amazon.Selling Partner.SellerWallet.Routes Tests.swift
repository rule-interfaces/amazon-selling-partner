#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Seller_Wallet
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.List.route)
            }
            Self.record("AmazonSellingPartnerSellerWalletContracts.API.Accounts.List.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerSellerWalletContracts.API.Accounts.List.route) }
            Self.record("AmazonSellingPartnerSellerWalletContracts.API.Accounts.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerSellerWalletContracts.API.Accounts.Get.route) }
            Self.record("AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Get.route)
            }
            Self.record("AmazonSellingPartnerSellerWalletContracts.API.Transactions.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerSellerWalletContracts.API.Transactions.List.route)
            }
            Self.record("AmazonSellingPartnerSellerWalletContracts.API.Transactions.Create.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerSellerWalletContracts.API.Transactions.Create.route)
            }
            Self.record("AmazonSellingPartnerSellerWalletContracts.API.Transactions.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerSellerWalletContracts.API.Transactions.Get.route)
            }
            Self.record("AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.List.route)
            }
            Self.record("AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Create.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Create.route)
            }
            Self.record("AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Update.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Update.route)
            }
            Self.record("AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Get.route)
            }
            Self.record("AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Delete.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Delete.route)
            }
        }
    }
#endif
