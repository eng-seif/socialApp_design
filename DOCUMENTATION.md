# SocialVibe — Static Flutter UI & ASP.NET Core 8 API Documentation

## Project Structure

This solution consists of **two independent projects**:

1. **Flutter Static UI (`socialapp`)**: `c:\Users\seife\OneDrive\Desktop\Flutter\socialapp\socialapp`
   - Pure static Material 3 UI design using local `MockData` (no HTTP/fetch logic included so you can write your own state management & API integration).
2. **ASP.NET Core 8 Web API (`SocialApp.API`)**: `c:\Users\seife\source\repos\SocialApp\SocialApp.API`
   - Ready-to-run REST API with Swagger UI, CORS enabled, and an in-memory `SocialDataStore` seeded with realistic data.

---

## Design System

- **Primary Color**: `#5B4FE9` (Indigo/Violet)
- **Secondary / Like Accent**: `#FF5C77` (Coral Pink)
- **Background**: `#F7F8FC`
- **Surface / Cards**: `#FFFFFF` with `1px` `#E8EBF2` border and `18px`–`20px` border radius
- **Story Ring Gradient**: `#5B4FE9` → `#FF5C77` → `#FFB347`

---

## Static Flutter Screens (5 Screens)

### 1. Feed Screen — Posts & Stories (`lib/screens/feed_screen.dart`)
Displays the top app bar, a horizontal Stories strip (with gradient rings for unviewed stories and a full-screen Story Viewer dialog on tap), and a vertical feed of `PostCard` widgets.

```text
+------------------------------------------+
| [⚡] SocialVibe               [+] [🔔]   |
+------------------------------------------+
|  ( + )    (O)      (O)      (O)      (O) |
|  Your     lina     omar     nour    karim|
|  Story   designs  travels  codes    lens |
+------------------------------------------+
|  (A) Lina Mansour ✓           [Design]   |
|      @lina.designs • Alexandria, Egypt   |
|  Just wrapped up the new social app UI   |
|  kit! Soft cards, clean typography...    |
|  +------------------------------------+  |
|  |                                    |  |
|  |           [ Post Image ]           |  |
|  |                                    |  |
|  +------------------------------------+  |
|  ♥ 342   💬 2   ✈ Share             🔖  |
+------------------------------------------+
| [🏠 Feed]  [🧭 Explore]  [➕ Post]  [👤] |
+------------------------------------------+
```

**Key Widgets:**
- `StoryAvatar` (`lib/widgets/story_avatar.dart`)
- `PostCard` (`lib/widgets/post_card.dart`)

---

### 2. Add Post Screen (`lib/screens/add_post_screen.dart`)
Clean post composer with author header, multi-line caption input, category `ChoiceChip` selector, location input, image URL input + quick photo presets, and live image preview.

```text
+------------------------------------------+
| Create Post                   [Publish]  |
+------------------------------------------+
|  (A) Seif El-Din                         |
|      [ Public • Everyone ]               |
|                                          |
|  +------------------------------------+  |
|  | What's on your mind? Add #hashtags |  |
|  |                                    |  |
|  +------------------------------------+  |
|                                          |
|  Category                                |
|  (Design) (Tech) (Travel) (Photography)  |
|                                          |
|  [📍 Add location (e.g., Cairo, Egypt)]  |
|  [🖼 Image URL (or pick a sample below)] |
|                                          |
|  Quick Photo Presets                     |
|  [ Img1 ]  [ Img2 ]  [ Img3 ]  [ Img4 ]  |
|                                          |
|  +------------------------------------+  |
|  |        [ Live Image Preview ]      |  |
|  +------------------------------------+  |
+------------------------------------------+
```

---

### 3. Comments Screen (`lib/screens/comments_screen.dart`)
Opens when tapping the comment icon on any post. Shows a compact post summary banner at the top, a scrollable list of comments with like buttons, quick emoji reactions, and a sticky bottom comment input bar.

```text
+------------------------------------------+
| ←  Comments (2)                          |
+------------------------------------------+
|  (A) Lina Mansour                        |
|      Just wrapped up the new social app..|
+------------------------------------------+
|  (S) +------------------------------+    |
|      | Seif El-Din  28m             | ♥  |
|      | The spacing and color...     | 14 |
|      +------------------------------+    |
|                                          |
|  (N) +------------------------------+    |
|      | Nourhan Adel  15m            | ♡  |
|      | Love the story ring gradient |  7 |
|      +------------------------------+    |
|                                          |
+------------------------------------------+
|   🔥     ❤️     👏     😍     🚀     💯  |
|  (S) [ Write a comment...        ] [➤]   |
+------------------------------------------+
```

---

### 4. Explore & Search Screen (`lib/screens/explore_screen.dart`)
Includes a live search bar, horizontal category filter chips, a horizontal Suggested People carousel with Follow/Following buttons, and a 2-column grid of trending posts.

```text
+------------------------------------------+
| Explore & Search                         |
+------------------------------------------+
| [🔍 Search posts, people, or #tags... ]  |
| (All) (Design) (Tech) (Travel) (Photo)   |
+------------------------------------------+
| Suggested People                         |
| +------------+  +------------+  +------+ |
| |    (A)     |  |    (A)     |  | (A)  | |
| | Lina M.    |  | Omar K.    |  | Nour | |
| | @lina      |  | @omar      |  | @nour| |
| | [Following]|  | [Following]|  | [Fol]| |
| +------------+  +------------+  +------+ |
|                                          |
| Trending Posts                           |
| +-----------------+  +-----------------+ |
| |                 |  |                 | |
| | @lina.designs   |  | @omar_travels   | |
| | ♥ 342   💬 2    |  | ♥ 819   💬 2    | |
| +-----------------+  +-----------------+ |
+------------------------------------------+
```

---

### 5. Profile Screen (`lib/screens/profile_screen.dart`)
Features a cover banner, overlapping circular avatar, Edit Profile button, verified badge, bio, location, stats card (Posts, Followers, Following), and a 2-tab 3-column grid (`Posts` and `Saved`).

```text
+------------------------------------------+
| @seif_dev                           [⚙]  |
+------------------------------------------+
| +--------------------------------------+ |
| |            [ Cover Image ]           | |
| +-( A )--------------------------------+ |
|                           [Edit Profile] |
| Seif El-Din ✓                            |
| Flutter & .NET Developer ✨ | Cairo      |
|                                          |
| +--------------------------------------+ |
| |    12           2480         315     | |
| |   Posts       Followers   Following  | |
| +--------------------------------------+ |
|       [ ▦ Posts ]      [ 🔖 Saved ]      |
| +-----------+ +-----------+ +----------+ |
| |  [Post 1] | |           | |          | |
| +-----------+ +-----------+ +----------+ |
+------------------------------------------+
```

---

## ASP.NET Core 8 API Endpoints (`SocialApp.API`)

Base URL (HTTP profile in `launchSettings.json`): `http://localhost:5176`
Swagger UI: `http://localhost:5176/swagger`

| Feature | Method | Endpoint | Description |
| :--- | :--- | :--- | :--- |
| **Posts** | `GET` | `/api/posts?category=` | Get all posts (optional category filter) |
| **Posts** | `GET` | `/api/posts/{id}` | Get a single post by ID |
| **Posts** | `POST` | `/api/posts` | Create a new post (`caption`, `imageUrl`, `location`, `category`, `tags`) |
| **Posts** | `POST` | `/api/posts/{id}/like` | Toggle like on a post |
| **Posts** | `POST` | `/api/posts/{id}/bookmark` | Toggle bookmark on a post |
| **Posts** | `DELETE` | `/api/posts/{id}` | Delete a post |
| **Stories** | `GET` | `/api/stories` | Get active stories |
| **Stories** | `POST` | `/api/stories` | Create a story (`imageUrl`, `caption`) |
| **Stories** | `POST` | `/api/stories/{id}/view` | Mark a story as viewed |
| **Comments** | `GET` | `/api/posts/{postId}/comments` | Get comments for a post |
| **Comments** | `POST` | `/api/posts/{postId}/comments` | Add a comment (`content`) |
| **Comments** | `POST` | `/api/posts/{postId}/comments/{commentId}/like` | Toggle like on a comment |
| **Explore** | `GET` | `/api/explore?category=` | Get categories, suggested users, and trending posts |
| **Search** | `GET` | `/api/explore/search?q=` | Search posts and users by keyword or `#tag` |
| **Profile** | `GET` | `/api/profile` | Get current user's profile |
| **Profile** | `GET` | `/api/profile/{userId}` | Get a user's profile by ID |
| **Profile** | `PUT` | `/api/profile` | Update current user's profile (`name`, `bio`, `location`) |
| **Profile** | `POST` | `/api/profile/{userId}/follow` | Toggle follow/unfollow on a user |
| **Profile** | `GET` | `/api/profile/{userId}/posts` | Get posts created by a user |
| **Profile** | `GET` | `/api/profile/bookmarks` | Get current user's bookmarked posts |

### Running Both Projects

1. **Run the API:**
   ```powershell
   cd c:\Users\seife\source\repos\SocialApp\SocialApp.API
   dotnet run
   ```
2. **Run the Flutter UI:**
   ```powershell
   cd c:\Users\seife\OneDrive\Desktop\Flutter\socialapp\socialapp
   flutter run
   ```
