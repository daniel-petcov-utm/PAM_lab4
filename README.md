# GemStore — PAM Lab 4

Flutter shop app that loads all its data from a **REST API** over HTTP,
organized with **Clean Architecture** (Presentation / Domain / Data).
The UI is the same as in the previous lab; only the data source changed
(local JSON file → web service).

## API

| Endpoint | Used for |
|---|---|
| `GET https://test-api-jlbn.onrender.com/lab2026/v1/feed` | Home screen (store name, categories, banners, products, collections) |
| `GET https://test-api-jlbn.onrender.com/lab2026/v1/feed/details?id=<productId>` | Product details screen |

> The app sends the tapped product's id, but the lab API always returns the
> same product (`p003`, *Sportwear Set*). The `GetProductDetails` use case
> checks that the returned product is the one that was requested; if not, the
> product page shows *"This product is unavailable right now"* with a
> "Back to shop" button. Only *Sportwear Set* opens its full details page.
>
> The API is hosted on Render's free tier and sleeps when idle: the first
> request can take ~30–50 s (the app waits up to 60 s before reporting a
> timeout).

## Project structure

```
lib/
├── main.dart                         # Composition root: builds and wires all layers
├── core/                             # Shared, layer-independent code
│   ├── constants/api_constants.dart  # Base URL, paths, timeout
│   ├── network/api_client.dart       # HTTP GET + JSON decoding + error conversion
│   ├── error/exceptions.dart         # Technical errors (data layer)
│   ├── error/failures.dart           # User-facing errors (domain/presentation)
│   ├── result.dart                   # Result<T> = Ok(value) | Err(failure)
│   └── utils/price_formatter.dart
├── domain/                           # Business layer — pure Dart, no Flutter/HTTP/JSON
│   ├── entities/                     # HomeFeed, Product, ProductDetails...
│   ├── repositories/feed_repository.dart   # Abstract contract
│   └── usecases/                     # GetHomeFeed, GetProductDetails
├── data/                             # Implements the domain contracts
│   ├── models/                       # JSON models: fromJson / toJson / toEntity
│   ├── datasources/feed_remote_data_source.dart  # Calls the endpoints
│   └── repositories/feed_repository_impl.dart    # Model → entity, exception → failure
└── presentation/                     # Flutter UI
    ├── cubits/                       # HomeCubit, ProductCubit, FavoritesCubit
    ├── pages/                        # HomePage, ProductPage
    └── widgets/
        ├── common/                   # Reusable: LoadingView, ErrorView, AppNetworkImage,
        │                             #           SectionHeader, PriceText
        ├── home/                     # Home sections (receive data via constructor)
        └── product/                  # Product details sections
```

**Dependency rule:** `presentation → domain ← data`. The domain layer does not
import anything from the other two. The data layer implements the domain's
`FeedRepository` interface, and `main.dart` connects them.

## Data flow: UI → web service → UI

```mermaid
sequenceDiagram
    participant UI as HomePage (BlocBuilder)
    participant C as HomeCubit
    participant UC as GetHomeFeed (use case)
    participant R as FeedRepositoryImpl
    participant DS as FeedRemoteDataSource
    participant API as ApiClient (http)
    participant S as REST API

    UI->>C: load() (app start / "Try again" / pull-to-refresh)
    C-->>UI: emit HomeLoading → spinner
    C->>UC: call()
    UC->>R: getHomeFeed()
    R->>DS: fetchHomeFeed()
    DS->>API: getJson('/feed')
    API->>S: HTTP GET /lab2026/v1/feed
    S-->>API: 200 OK + JSON body
    API-->>DS: Map<String, dynamic> (jsonDecode)
    DS-->>R: HomeFeedModel.fromJson(json)
    R-->>UC: Ok(model.toEntity())  /  Err(Failure)
    UC-->>C: Result<HomeFeed>
    C-->>UI: emit HomeLoaded(feed) / HomeError(message)
    UI->>UI: rebuild widgets with the new data
```

Step by step:

1. **UI** — `HomePage` listens to `HomeCubit` with a `BlocBuilder`. On start,
   `main.dart` calls `HomeCubit.load()`.
2. **Cubit** — emits `HomeLoading` (the UI shows a spinner), then calls the
   `GetHomeFeed` use case. It does not know anything about HTTP.
3. **Use case** — asks the abstract `FeedRepository` for the feed.
4. **Repository (data)** — calls the remote data source and wraps the outcome
   in a `Result`: `Ok(entity)` on success, `Err(failure)` on error.
5. **Remote data source** — calls `ApiClient.getJson('/feed')` and
   **deserializes** the JSON into `HomeFeedModel` (`fromJson`).
6. **ApiClient** — sends the HTTP GET with the `http` package. It converts
   timeouts, connection errors, non-2xx statuses and invalid JSON into
   `ApiException`s.
7. On the way back: the JSON model becomes a domain entity (`toEntity()`).
   Exceptions become `Failure`s with a user-friendly message.
8. **Cubit** — `switch`es on the `Result` and emits `HomeLoaded(feed)`,
   `HomeEmpty` or `HomeError(message)`.
9. **UI** — rebuilds. Every home section widget is stateless and receives its
   piece of `feed` through the constructor, so it can be reused anywhere.

The product screen works the same way: tapping a product opens
`ProductPage(productId)` → `ProductCubit.load(id)` → `GetProductDetails` →
`GET /feed/details?id=<id>` → the use case verifies the returned id matches.

### Error handling

| What happens | Exception (data) | Failure (domain) | What the user sees |
|---|---|---|---|
| No internet / connection refused | `NetworkException` | `NetworkFailure` | Error screen + "Try again" |
| Server too slow (>60 s) | `RequestTimeoutException` | `TimeoutFailure` | Error screen + "Try again" |
| HTTP 404, or the server returned a different product | `ServerException(404)` / — | `NotFoundFailure` | "This product is unavailable" + "Back to shop" |
| Other HTTP error (5xx...) | `ServerException(code)` | `ServerFailure` | Error screen + "Try again" |
| Unexpected JSON | `ParsingException` | `ParsingFailure` | Error screen + "Try again" |
| Pull-to-refresh fails | — | any | Old content stays, SnackBar with the error |

## Running

```bash
flutter pub get
flutter run          # with an emulator running or a device connected
flutter test         # unit + widget tests (use saved API responses, no network)
```
