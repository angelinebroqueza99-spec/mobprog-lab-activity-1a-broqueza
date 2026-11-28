## Lab Activity 1: Discussion

### Integrating Images Dynamically in `newsfeed_card.dart`
In `newsfeed_card.dart`, image rendering is made dynamic by passing post image properties (`hasImage` and `imageUrl`) into `NewsFeedCard` and handling them inside a helper method (`_buildPostImage()`):

1. **Checking Whether a Post Has an Image (`hasImage`):** When `hasImage` is `false`, `_buildPostImage()` skips rendering an image container or placeholder and returns a minimal `SizedBox` instead. This keeps text-only posts compact and prevents an empty image slot from appearing.
2. **Rendering the Image When Present (`imageUrl`):** When `hasImage` is `true`, `_buildPostImage()` checks `imageUrl`. If a valid path or URL is provided, it displays the image using `Image.asset` (for local `assets/` files) or `Image.network` (for online URLs) with `BoxFit.cover` and loading/error fallbacks. If no `imageUrl` is supplied, it falls back to a `Placeholder()` widget.
3. **Reusable Avatar & Action Widgets:** Alongside dynamic post images, `_buildAvatar()` dynamically resolves user profile avatars (falling back to an `Icons.person` icon when no image is given), and `_buildActionButton()` groups the Like and Comment controls into clean, reusable widgets.