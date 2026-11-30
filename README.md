# Posts App

A Flutter app that talks to a remote REST API. It fetches a list of posts with a **GET** request and creates a new post with a **POST** request, using the free fake API [JSONPlaceholder](https://jsonplaceholder.typicode.com).

## Features

- Fetches 100 posts from the API and displays them in a scrollable list
- Shows a loading spinner while data is being fetched
- Shows an error message if the request fails
- Creates a new post when the **+** button is tapped and confirms it with a snackbar (the API returns ID 101)

## Tech Stack

- [Flutter](https://flutter.dev) (Dart)
- [`http`](https://pub.dev/packages/http) package for network requests
- [JSONPlaceholder](https://jsonplaceholder.typicode.com) as the backend

## Project Structure

```
lib/
├── main.dart                     # App entry point and UI
├── models/
│   └── post.dart                 # Post model (fromJson / toJson)
└── repository/
    └── post_repository.dart      # All API communication (GET and POST)
```

The UI never calls the API directly. It goes through `PostRepository`, which keeps networking code separate from the screen.

## API Endpoints

| Method | Endpoint | Description | Success status |
|---|---|---|---|
| GET | `/posts` | Returns a list of all posts | 200 OK |
| POST | `/posts` | Creates a post and returns it | 201 Created |

Base URL: `https://jsonplaceholder.typicode.com`

Each post has the following fields:

```json
{
  "userId": 1,
  "id": 1,
  "title": "post title",
  "body": "post body"
}
```

When creating a post, the `id` is not sent. The server generates it.

## Getting Started

### Prerequisites

- Flutter SDK installed (run `flutter doctor` to check)
- An emulator, a physical device, or Chrome
- Postman (optional, for testing the API)

### Installation

1. Clone or download the project:

   ```bash
   git clone <your-repository-url>
   cd posts_app
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Run the app:

   ```bash
   flutter run
   ```

## How It Works

1. When the app starts, `initState` calls `PostRepository.fetchPosts()`.
2. The repository sends a GET request, checks for status `200`, decodes the JSON body, and converts each item into a `Post` object.
3. `FutureBuilder` shows a spinner, then the list of posts (or an error).
4. Tapping **+** builds a `Post`, converts it with `toJson()`, and sends it in a POST request with the `Content-Type: application/json` header.
5. If the response status is `201`, the created post is returned and its ID is shown in a snackbar.

## Testing the API in Postman

Test the endpoints before writing app code:

1. **GET** `https://jsonplaceholder.typicode.com/posts` should return `200` and 100 posts.
2. **POST** the same URL with a raw JSON body:

   ```json
   {
     "userId": 1,
     "title": "hello flutter",
     "body": "this is a test post"
   }
   ```

   It should return `201` and `"id": 101`.

## Troubleshooting

| Problem | Fix |
|---|---|
| Error when creating a post | Check that the endpoint is spelled `/posts` |
| `Failed to load posts` | Check your internet connection and the URL |
| Works in debug but not in a release build on Android | Add `<uses-permission android:name="android.permission.INTERNET"/>` to `android/app/src/main/AndroidManifest.xml` |

## Note

JSONPlaceholder is a fake API. New posts are not actually saved, so the list will not grow after a POST. The returned ID of 101 confirms the request worked.

## Future Improvements

- Add PUT, PATCH, and DELETE requests
- Let the user type the title and body of a new post
- Add authentication with API keys or bearer tokens
- Use a state management solution for larger apps

## Author

Felix Uwakara
