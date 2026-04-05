# 🚀 Flurzi Market

A premium, high-performance **Multi-Vendor Marketplace & Learning Ecosystem** built with Flutter. Designed with a **"Confident Tech"** aesthetic, Flurzi Market seamlessly bridges the gap between commerce, professional services, and technical education.

## 🏗️ Technical Architecture
Flurzi Market uses a **Feature-First Clean Architecture** to ensure scalability as the MERN/Flutter stack expands.

* **State Management:** Ready for Provider/Riverpod integration.
* **Routing:** Declarative navigation via **GoRouter**.
* **Theming:** Centralized `AppColors` system for consistent "Tech-Modern" UI/UX.
* **Multi-Mode Logic:** Integrated context switching for **Buyers**, **Sellers**, and **Learners**.

## ✨ Core Features

### 🛒 Buyer Experience
- **Smart Marketplace:** Trending product grids and featured tech promotion banners.
- **Universal Search:** Global search delegate for products, services, and courses.
- **Order Tracking:** Real-time status updates for physical and digital purchases.

### 📊 Merchant Dashboard (Section 8)
- **Sales Analytics:** High-impact visual cards for revenue, orders, and ratings.
- **Inventory Management:** Streamlined product and stock control.
- **Payout System:** Integrated wallet for earnings and transaction history.

### 🎓 Learning Hub (Section 9)
- **Course Management:** Premium educational interface for tech students.
- **Hybrid Support:** Designed to complement onsite/online learning models.


## 📂 Project Structure
```text
lib/
 ├── core/                         # 🏛️ The Foundation
 │    ├── common_widgets/          # Shared components (loaders, overlays)
 │    │    ├── flurzi_loader.dart
 │    │    └── loading_overlay.dart
 │    ├── constants/               # Single source of truth
 │    │    ├── app_colors.dart
 │    │    └── app_assets.dart
 │    ├── theme/                   # Unified Brand Identity
 │    │    └── app_theme.dart
 │    └── utils/                   # Logic helpers (validators, formatters)
 ├── features/                     # 🏛️ Domain Logic (Feature-First)
 │    ├── auth/                    # Verification & Guard Rails
 │    │    └── presentation/
 │    │         ├── screens/       # Splash, Welcome, Sign-in, OTP
 │    │         └── widgets/       # Auth-specific UI
 │    ├── home/                    # Multi-mode Orchestration
 │    │    └── presentation/
 │    │         ├── screens/       # AuthTransition, PurposeSelection
 │    │         └── widgets/       # seller_tabs/, buyer_tabs/
 │    ├── market/                  # Product Discovery & Listings
 │    │    └── widgets/            # market_product_card.dart
 │    ├── profile/                 # User Identity & Preferences
 │    │    └── presentation/screens/
 │    ├── wallet/                  # FinTech Layer
 │    │    └── presentation/widgets/# flc_balance_pill.dart
 │    ├── notifications/           # Real-time Signals
 │    └── settings/                # System Config
 ├── routes/                       # 🏛️ Navigation Engine
 │    └── app_router.dart          # Centralized GoRouter + Transitions
 └── main.dart                     # 🏛️ App Entry Point
```

---

## 🛠️ Getting Started
1. **Clone the Repo:**
   ```bash
   git clone https://github.com/Hilosthone/flurzi_market.git
   ```
2. **Install Dependencies:**
   ```bash
   flutter pub get
   ```
3. **Run the App:**
   ```bash
   flutter run
   ```

---

## 👷 Lead Developer
*Hilosthone Sulyman* *Full-Stack & Mobile Developer*

---
