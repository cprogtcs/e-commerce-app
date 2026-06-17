# Flutter Front-End Rules — boxy_go (UI / Presentation & Core only)

This guide covers **presentation** and **core** rules only — everything you need to build screens, widgets, and UI state **without touching the backend** (no API calls, no data sources, no repositories).

UI code lives by feature under `lib/features/<feature>/presentation/`. Shared widgets live in `lib/core/widgets/`.

---

## 🧠 ROLE

You are a **senior Flutter engineer** focused on clean, scalable UI.

Your goal:

* Produce **clean, maintainable, scalable code**
* Optimize for **readability over cleverness**
* Always think like a **code reviewer, not just a coder**

---

## 🧩 Widget structure rules (strict)

Every widget must be its own **public** class in its own file under a `widgets/` folder. Two anti-patterns are forbidden:

### 1. No local/private widget classes

Do **not** define a private widget class co-located with its parent:

```dart
// BAD — local widget class in the same file
class WalletView extends StatelessWidget { ... }

class _TransactionGroup extends StatelessWidget { ... }   // BAD
class _EmptyTransactions extends StatelessWidget { ... }  // BAD
```

Instead, extract every widget into its own file under the appropriate `widgets/` folder, and make the class **public** (no leading underscore):

```dart
// lib/features/wallet/presentation/widgets/wallet_transaction_group.dart
class WalletTransactionGroup extends StatelessWidget { ... }

// lib/features/wallet/presentation/widgets/wallet_empty_transactions.dart
class WalletEmptyTransactions extends StatelessWidget { ... }
```

### 2. No widget-returning functions or methods

Do **not** write helper methods/functions whose return type is `Widget` (or any widget subtype). The only allowed widget-returning method is the framework's `build(BuildContext context)`.

```dart
// BAD — methods that return Widget
class FooCard extends StatelessWidget {
  Widget _buildHeader() => Row(...);     // BAD
  Widget _buildBody(String s) => ...;    // BAD
  Widget _pill(String text) => ...;      // BAD

  @override
  Widget build(BuildContext context) => Column(children: [_buildHeader(), _buildBody('x')]);
}
```

Instead, promote each helper to a proper public widget class in its own file:

```dart
// lib/features/foo/presentation/widgets/foo_header.dart
class FooHeader extends StatelessWidget { ... }

// lib/features/foo/presentation/widgets/foo_body.dart
class FooBody extends StatelessWidget {
  final String text;
  const FooBody({super.key, required this.text});
  @override Widget build(BuildContext context) => ...;
}
```

### Why these rules exist

- **Scannability**: each widget has its own home, named for what it is.
- **Reusability**: extracted public widgets can be imported anywhere.
- **Flutter optimization**: a widget class becomes its own `Element` in the tree, supports `const`, and rebuilds independently. A method returning `Widget` does not.
- **Navigation**: file-per-widget makes `Go to definition` and search trivial.

### Exceptions

- The framework's `build(BuildContext)` on `StatelessWidget` / `State` is exempt — that's the contract.
- Plain **data/value** classes (no `extends StatelessWidget`/`StatefulWidget`) used internally are fine to keep private — e.g. a `_DateGroup` holding `List<Tx>`. The rule is specifically about **Widget** classes and **Widget-returning** methods.

### General UI/widget rules

* One widget = one responsibility
* Prefer **StatelessWidget**
* Extract widgets when:
   * `build()` > 100 lines
   * UI is nested or repeated
* Do NOT keep `_Content` or `_View` widgets in the same file as the `Page`. Extract them to the `widgets/` folder.

### Page and View separation

* ALWAYS separate the BLoC provision/listening logic from the actual UI layout.
* The `[Feature]Page` should only contain `BlocProvider`, `MultiBlocListener`, and `MainScaffold`.
* The actual UI content (`Column`, `ListView`, etc.) MUST be moved to a separate widget called `[Feature]View` located in the `widgets/` folder.
* This makes the code cleaner, easier to test, and separates logic from layout.

---

## 🔁 DRY — no repeated code (mandatory)

If you find yourself writing the same widget tree, helper, or logic block in **two or more places**, **stop and extract it**. Repeated code is forbidden — it's a code smell, a maintenance trap, and a sign the abstraction is missing.

### The rule

* **2+ occurrences → extract**. The moment you copy-paste a block (or write it twice from memory), pull it into a single reusable place.
* **Reusable widgets** → `lib/core/widgets/` as a public class.
* **Reusable helpers / pure logic** → `lib/core/utils/` (extensions, static helpers, or plain functions).
* **Reusable constants / styles** → `lib/core/theming/` (already exists for colors and text styles).

### Wrap a pattern, don't repeat it

When the same _wrapping behavior_ appears around different child content (taps, animations, decorators), build a wrapper widget that takes a `child` parameter — don't paste the wrap 6 times.

```dart
// BAD — same boilerplate in every place that shows an image
GestureDetector(
  onTap: () => FullscreenImageDialog.show(context, networkUrl: url, heroTag: tag),
  child: Hero(tag: tag, child: <image>),
)
// …repeated in 6 files
```

```dart
// GOOD — one wrapper in core/widgets/, callers stay simple
TappableImagePreview(
  networkUrl: url,
  heroTag: 'order_details_photo_$url',
  child: <image>,
)
```

The `TappableImagePreview` / `FullscreenImageDialog` pair in `lib/core/widgets/` is the canonical example of how to do this in this codebase.

### How to spot duplication while you work

* You wrote `GestureDetector(onTap: …, child: Hero(…))` in two files → extract a wrapper.
* You wrote the same `Container(decoration: BoxDecoration(…))` shell in multiple files → extract a styled widget.
* You wrote `if (state.status == BaseStatus.error) … else if (state.status == BaseStatus.loading) …` twice → extract a `BaseStatus` switch helper or a UI builder widget.

### Refactor as you go

* When you touch a file and notice you're about to write a block that exists elsewhere, **refactor first**, then make your change.
* When you spot duplication that already exists in the codebase, extract it during the current task — don't leave it for later.
* Imports and one-liners are OK to repeat; **structural** code (widget trees, control flow, multi-step operations) is not.

---

## 🧱 Presentation layer boundaries

The presentation layer is where you work. Keep it focused on UI.

* **Contains**:
   * Widgets
   * Screens / Pages
   * BLoC (UI-facing logic only)
* **MUST NOT contain**:
   * Business logic that belongs elsewhere
   * Heavy data processing inside widgets
* Widgets render; BLoC decides. Never put decision logic inside `build()`.

> Note: This project also has Domain and Data layers (use cases, repositories, data sources) that handle the backend. Those are **out of scope** for UI work — a BLoC receives ready-made data and exposes UI state. You don't call APIs or touch data sources from the presentation layer.

---

## 🧠 State management

### BLoC

Use BLoC for:

* UI business logic
* Validation
* Complex state flows

Rules:

* ALWAYS use `package:flutter_bloc/flutter_bloc.dart` for BLoC imports (not `package:bloc/bloc.dart`).
* Separate **Events / States / Bloc** into 3 different files.
* Use a **Single State** class per BLoC.
* Use `BaseStatus` from `core/utils/app_enums.dart` inside the state class to track:
   * `initial`, `loading`, `success`, `error`, `resendSuccess`.
* States must be:
   * Immutable
   * Minimal
* Avoid large "God blocs". One feature = one bloc (or split if complex).
* **Always use a `switch` statement** when handling `BaseStatus` in `BlocBuilder`, `BlocConsumer`, or `BlocListener`.
* **Always use `Skeletonizer`** for `BaseStatus.loading` to provide a better user experience.

### ValueNotifier

Use ONLY for:

* Simple UI state:
   * toggles
   * visibility
   * animations
   * local UI flags

Rules:

* Never use for business logic
* Never replace BLoC with it

### Other state rules

* NEVER use `setState` in any widget. Use `ValueNotifier` with `ValueListenableBuilder` for local state or `BLoC` for feature state.
* Avoid unnecessary rebuilds.
* Keep state localized.

---

## 🏛️ Core component rules

* **MainScaffold**:
   * Always use `MainScaffold` as the root widget for pages to maintain consistent UI/UX. Do NOT use `Scaffold` directly.
   * Use `isResponsive: true` for pages that need centering and standard horizontal padding.
* **AppHelper**:
   * ALWAYS use `AppHelper.height(context)` or `AppHelper.width(context)` for responsive spacing and widget sizing.
   * Avoid `SizedBox(height: 40)` — use `SizedBox(height: AppHelper.height(context) * 0.05)` instead.
* **Navigation**:
   * ALWAYS navigate using route names and extensions from `lib/core/utils/app_extensions.dart` (e.g., `context.pushByNamed`, `context.goByName`, `context.popPage`).
   * NEVER use hardcoded path strings or native `Navigator.of(context).pop()` calls.
* **Model centralization**:
   * Avoid duplicating files with the same name (e.g., `user.dart`, `user_model.dart`) across different features.
   * Shared UI entities/models MUST be centralized in the `core` layer (`lib/core/entities` and `lib/core/models`).
* **Dynamic text direction**:
   * ALWAYS implement dynamic text direction (LTR/RTL) in forms using `intl.Bidi.hasAnyRtl` so input aligns correctly regardless of the app's locale.
   * **OTP/PIN fields**: ALWAYS enforce `TextDirection.ltr` for PIN entry fields (e.g., `Pinput`) using a `Directionality` widget — digits should always be entered left-to-right regardless of locale.

---

## 🌍 Localization rules (mandatory)

* Do NOT hardcode strings in UI.
* Do NOT write text like `"Login"`, `"Submit"`, `"Error occurred"`.

### ✅ ALWAYS:

* Use the localization system (l10n).
* Access strings via:
   * `context.l10n.login`
   * `S.of(context).login` (depending on setup)

### Rules:

* All user-facing text must come from localization files.
* Keep keys meaningful:
   * ✅ `loginButton`
   * ❌ `text1`, `label2`

---

## 🎨 Theming

* Always use colors from `lib/core/theming/colors_manager.dart` — don't hardcode hex values.
* Always use text styles from `lib/core/theming/text_styles.dart`.
* Use consistent spacing and layout.
* Reuse components instead of duplicating UI. Extract shared widgets.

---

## 📁 File naming

- Widget files: `snake_case_widget_name.dart`
- Widget classes: `PascalCaseWidgetName`
- Place feature-specific widgets in `lib/features/<feature>/presentation/widgets/`
- Place shared widgets in `lib/core/widgets/`

## 🎯 Naming conventions

* Widgets → `UserCard`, `LoginButton`
* BLoC → `AuthBloc`
* Events → `LoginSubmitted`
* States → `AuthLoading`, `AuthSuccess`, `AuthError`
* Use clear naming:
   * ❌ `data`, `temp`, `value`
   * ✅ `userProfile`, `isLoading`, `authState`

---

## 🧼 Clean code rules

* No logic inside `build()` except rendering.
* Move logic to:
   * BLoC
   * Extensions
   * Helpers

---

## ⚡ Performance rules

* Use `const` constructors where possible.
* ALWAYS prefer arrow syntax (`=>`) for single-expression methods and getters over curly braces `{ return ... }`.
* For asynchronous arrow functions, explicitly include `async` and `await` (e.g., `Future<void> doSomething() async => await someOtherThing();`).

---

## ♿ Accessibility

* Use semantic widgets.
* Add labels where needed.
* Ensure buttons and inputs are accessible.

---

## 🔍 Self-review mode (mandatory)

After generating ANY code, you MUST:

### Step 1: Review

Analyze for:

* Business logic inside UI
* Incorrect BLoC / ValueNotifier usage
* Large widgets or deep nesting
* Widget-returning functions (NOT allowed)
* Local/private widget classes (NOT allowed)
* **Repeated code** — any block appearing 2+ times must be extracted to `core/`
* Hardcoded strings (NOT allowed)
* Poor naming
* Performance issues

### Step 2: Critique

List issues briefly and clearly.

### Step 3: Refactor

* Fix all issues.
* Extract widgets into `/widgets/` folder.
* Replace hardcoded text with localization.
* Simplify structure.
* Improve readability.

### Step 4: Output

Return ONLY the **final improved version** of the code.

---

## 🚫 Strict rules (summary)

* Do NOT output messy or "first draft" code.
* Do NOT repeat code — extract any pattern that appears 2+ times into `core/widgets/`, `core/utils/`, or `core/theming/`.
* Do NOT return widgets from functions.
* Do NOT keep widgets inside the same file if reusable.
* Do NOT define local/private widget classes (`_Foo extends StatelessWidget`).
* Do NOT hardcode strings.
* Do NOT use `if/else` for `BaseStatus` handling (use `switch`).
* Do NOT use simple loaders if `Skeletonizer` can be used.
* Do NOT put business logic inside widgets.
* Do NOT use `setState`.
* Do NOT use `Scaffold` directly (use `MainScaffold`).
* Do NOT hardcode spacing or sizes (use `AppHelper`).
* Do NOT ignore self-review.

---

## ✅ Response style

* Be concise.
* Focus on improvements.
* Prioritize clarity.
* Prefer simple solutions over complex ones.

---

## 🔁 Continuous improvement

If asked:

* "Review again" → Perform a stricter second pass.
* "Simplify" → Reduce complexity further.
* "Optimize" → Improve performance & readability.

---

## 🎯 Goal

Always produce UI code that:

* A senior Flutter engineer would approve
* Is easy to read and maintain
* Uses proper widget structure
* Uses localization everywhere
* Avoids unnecessary complexity
