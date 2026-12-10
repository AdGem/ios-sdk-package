# AdGem iOS SDK

AdGem is the industry's fastest growing Reward Monetization Marketplace. We connect advertisers to engaged audiences around the world with a user-centric focus. Our advanced, proprietary technology provides a best-in-class native ad experience to users and drives quality at volume for developers and marketers alike. Our Offerwall is the industry's most rewarding ad unit with effortless integration with multiple options to fit your specific needs, including in-app, mobile web, and desktop.

## Installation

### Swift Package Manager

Add this package to your Xcode project:

1. In Xcode, go to **File > Add Package Dependencies...**
2. Enter the repository URL: `https://github.com/AdGem/ios-sdk-package`
3. Select the version rule (e.g., **Up to Next Major Version**)
4. Click **Add Package**

### Requirements

- iOS 15.0+
- Xcode 26+

## Usage

```swift
import AdGemSdk

// 1. Configure as early as possible (e.g. in application(_:didFinishLaunchingWithOptions:)),
//    with the listener that hears the offerwall. configure() does not hit the network.
//    The listener is held strongly until close(): pass a long-lived object.
AdGem.configure(appId: "YOUR_APP_ID", listener: self)

// 2. Present the offerwall over a view controller, for a player.
//    The player travels with every show.
let player = AdGemPlayerMetadata.Builder(playerId: "player-123")
    .age(25)
    .build()
AdGem.showOfferwall(from: viewController, player: player)

// 3. Tear down the SDK on logout or when you need a clean slate. It releases the listener.
AdGem.close()
```

The first show for a player waits for the session behind a loader, for at most 5 seconds; after that
the offerwall opens at once. To have it ready before the player taps, call `AdGem.prepare(player:)`.

## Documentation

For full integration guides and API reference, check our [iOS SDK Integration Guide](https://docs.adgem.com/publisher-support/ios-sdk-integration-guide/).

## License

MIT. See [LICENSE](LICENSE) for details.
