<img src="FlowerCatalogAPP/Assets.xcassets/logo.imageset/bloom-blossom-high-resolution-logo-transparent%20(1).png" alt="Bloom Blossom logo" width="120">

# Bloom Blossom

An iOS app for choosing flowers: browse a catalog, read how to care for a bouquet, get a random suggestion and find flower shops. The interface is in Georgian.

It was my final project in July 2024 and combines SwiftUI and UIKit in one app.

> **Current state:** the flower and shop data came from a free mock API that is no longer online, so those lists are empty now. The petal game and the care tips do not need it. See [Data](#data).

## Features

- **Home:** previews of the catalog, popular flowers and shops, with links to every section
- **Catalog and details:** description, color, height, lifespan and what each flower looks best with
- **Search and filter:** search by name or description, filter by color
- **Random bouquet picker:** suggests one flower and opens its details
- **Petal game:** remove daisy petals one by one to decide whether to buy flowers now or later
- **Care tips:** ten illustrated tips for keeping a bouquet fresh
- **Shops:** recommended flower shops with an address and phone number

## Technology

| Part         | Tools                                                                                     |
| ------------ | ----------------------------------------------------------------------------------------- |
| Interface    | SwiftUI and UIKit, iOS 17.4 or newer                                                      |
| Game         | SpriteKit                                                                                 |
| State        | Combine                                                                                   |
| Networking   | [SimpleNetworking](https://github.com/Ninibardv/SimpleNetworking), my small Swift package |
| Architecture | MVVM                                                                                      |

## Run

Requires a Mac with Xcode 15.3 or newer.

```sh
git clone https://github.com/Ninibardv/FlowerBouquetApp.git
cd FlowerBouquetApp
open FlowerCatalogAPP.xcodeproj
```

Xcode downloads SimpleNetworking by itself. Choose an iPhone simulator and press Run.

## Structure

Everything is in `FlowerCatalogAPP/`:

| Folder                                        | Content                                   |
| --------------------------------------------- | ----------------------------------------- |
| `App/`                                        | Start of the app, tab bar, UIKit wrappers |
| `HomePage/`                                   | Home screen and its cards                 |
| `FlowerCatalog/`, `FlowerDetails/`, `Search/` | Catalog, details, search and color filter |
| `RandomFlowerPicker/`, `Game/`                | Random picker and petal game              |
| `CareTips/`, `PopularPage/`, `Shops/`         | Care tips, popular flowers and shops      |
| `Models/`                                     | `Flower`, `FlowerCareTip` and `Store`     |

## Technical decisions

- **SwiftUI and UIKit together.** The tab bar, home screen and game use SwiftUI. The other screens are UIKit view controllers, connected with `UIViewControllerRepresentable`.
- **Networking in its own package.** One generic function loads and decodes any `Decodable` type, and the app reuses it for flowers and shops.
- **Petal game in SpriteKit.** Each game has a random number of petals, from 18 to 22, so the answer is not known in advance.

## Data

The app loads flowers and shops as JSON from [mocki.io](https://mocki.io). Those addresses now return `404`. To see the lists again, host JSON in the format described in `Models/Model.swift` and replace the `mocki.io` addresses in the project.

## Known limitations

- Without the mock API the catalog, popular flowers, search, random picker and shops have no data, and the app does not show an error message.
- The interface has only one language.
- There are no automated tests.
