Bloom Blossom is a flower bouquet catalog app built using SwiftUI and UIKit. This app provides a delightful experience for users to explore various flower bouquets, learn about flower care, play an engaging flower petal game, and find recommended stores.

Main Page: Overview of the app with navigation options.
Catalog Page: Browse and search for flowers with filters by occasion, color, name, and type.
Detailed Flower View: In-depth information about each flower, including lifespan, color, and more.
Random Flower Bouquet Picker: Discover random flower bouquets.
Flower Petal Game: A fun game where daisy petals fall off as you play "should I get them flowers?" or "do it for later."
Flower Care Tips: Helpful tips for taking care of your flowers.
Popular Flower Bouquets: Display of popular flower bouquet recommendations.
Store Recommendations: Find stores that offer the best flower bouquets.

This app follows the MVVM (Model-View-ViewModel) architecture, ensuring a clean and maintainable codebase.

Models: Represents the data layer. All models are final classes and conform to Decodable.
Views: UI components built using SwiftUI and UIKit.
ViewModels: Handles the business logic and data manipulation.

The app includes mock data for:

Flowers: Includes id, name, details, lifespan, color, length, looksBestWith, and picture.
Care Tips: Manual configuration with pictures stored in assets.
Stores: Includes store information with a number property.
