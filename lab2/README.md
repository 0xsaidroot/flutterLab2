# Lab 2 · Dart and Your First Screens


## Part 1: Dart Fundamentals (Steps 1–4)

The Dart exercises for this lab are implemented in the `lib/` directory:
* **Step 1 (`lib/price.dart`):** Implemented `price({required double unit, required int quantity, double discount = 0})` with named parameters, required fields, and a default discount value.
* **Step 2 (`lib/findTown.dart`):** Implemented `String? findTown(String code)` using nullable types and the null-coalescing operator (`??`) to safely handle unknown town codes.
* **Step 3 (`lib/listFunctions.dart`):** Used collection methods (`where`, `map`, and `fold`) on a list of five prices to filter values above 500, apply a 10% increase, and compute the total.
* **Step 4 (`lib/product.dart`):** Created a `Product` class with a `const` constructor, a computed getter, a `describe()` method, and an `async`/`await` function simulating a 1-second delay.


## Part 2: Flutter UI & Debugging (Steps 5–9)

### Step 5 & 6: ProfileCard & `ListView.builder`
* Built the `ProfileCard` widget in `lib/main.dart` and customized the theme using `ColorScheme.fromSeed`.
* Replaced the single card with a dynamic list of three custom items rendered inside a `Scaffold` with an `AppBar` using `ListView.builder`.

*(Optional: Insert screenshot of your final `ListView.builder` screen here)*
> ![ListView Output](lib/imgs/listViewBuilder.png)

---

### Step 7: Layout Overflow & `Expanded` Fix
* **The Issue:** Placing long text inside a `Row` without constraining its width caused a `RenderFlex overflowed` warning (yellow/black striped tape) because `Row` allows children to take infinite horizontal space.

![Overflow Error](lib/imgs/Exercise7Overflow.png)

* **The Fix:** Wrapped the `Text` widget inside an `Expanded` widget so it constrains itself to the remaining available width within the `Row` and wraps cleanly.

![Overflow Fixed](lib/imgs/Exercise7Fix.png)

---

### Step 8: Flutter Inspector (Size & Constraints)
Using the Flutter Widget Inspector, I inspected the layout constraints passed down from parent to child:
* **Selected Widget:** `[Insert Widget Name, e.g., Card / Row / Text]`
* **Constraints:** `[Insert Constraints from Inspector, e.g., BoxConstraints(0.0<=w<=380.0, 0.0<=h<=Infinity)]`
* **Size:** `[Insert Size from Inspector, e.g., Size(380.0, 84.0)]`

![Flutter Inspector](lib/imgs/fluttterInspector.png)

---

## What I Learned and What Blocked Me

**What I learned:**  
Working through this lab solidified how Dart handles null safety (`?` and `??`), named/default parameters, and functional list operations (`where`, `map`, `fold`) before transitioning into Flutter's declarative UI tree. On the Flutter side, seeing how `ListView.builder` efficiently renders dynamic lists and learning how to read `BoxConstraints` in the Flutter Inspector made it much easier to understand why layout overflows happen and how `Expanded` resolves them.

**What blocked me:**  
Initially, triggering and fixing the `Row` overflow error required understanding the difference between unbounded constraints in a `Row` versus bounded constraints provided by `Expanded`. Additionally, locating the exact `size` and `constraints` details inside the Flutter Inspector panel took a moment to navigate, as well as organizing the standalone Dart files alongside the main Flutter project structure.