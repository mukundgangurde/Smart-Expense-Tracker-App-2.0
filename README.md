# 💰 Expense Tracker Pro - Complete Flutter App

A comprehensive expense and income tracking mobile application built with Flutter, featuring local data persistence, beautiful charts, and complete financial management capabilities.

![Flutter](https://img.shields.io/badge/Flutter-3.0+-blue.svg)
![Dart](https://img.shields.io/badge/Dart-3.0+-blue.svg)
![Hive](https://img.shields.io/badge/Hive-Local%20DB-orange.svg)
![fl_chart](https://img.shields.io/badge/fl__chart-Charts-green.svg)

## ✨ Features

### 📊 Complete Financial Tracking
- ✅ **Income & Expense Management** - Track both income and expenses
- ✅ **Multiple Categories** - 9 expense categories, 6 income categories
- ✅ **Payment Modes** - 7 different payment methods
- ✅ **Real-time Balance** - See your current balance at a glance

### 📈 Powerful Analytics
- ✅ **Pie Charts** - Category-wise expense breakdown
- ✅ **Bar Charts** - Monthly expense trends for current year
- ✅ **Summary Statistics** - Detailed financial summaries
- ✅ **Date Filtering** - View data by: Today, Yesterday, Last 7 Days, This Month, All Time

### 🎨 Beautiful UI
- ✅ **Splash Screen** - Animated launch with logo
- ✅ **Bottom Navigation** - Easy access to all screens
- ✅ **Material Design** - Clean, modern interface
- ✅ **Dark Mode Support** - Eye-friendly theme option
- ✅ **Empty States** - Helpful messages and illustrations

### ⚡ Advanced Features
- ✅ **Swipe to Delete** - Quick transaction removal
- ✅ **Smart Filters** - Filter by type, date, and category
- ✅ **Form Validation** - Prevents invalid data entry
- ✅ **Offline Storage** - Works without internet using Hive
- ✅ **Responsive Design** - Adapts to all screen sizes

## 🚀 Quick Start

```bash
# 1. Setup
flutter create expense_tracker_pro
cd expense_tracker_pro

# 2. Copy all provided files

# 3. Install dependencies
flutter pub get

# 4. Generate Hive adapters (CRITICAL!)
flutter pub run build_runner build --delete-conflicting-outputs

# 5. Run
flutter run
```

## 📱 Screens

### 1. Splash Screen
- App logo and name
- Loading animation
- Hive database initialization
- Auto-navigation to dashboard

### 2. Home Screen (Dashboard)
- **Total Balance Card** - Current financial status
- **Category Dashboard** - Pie chart of expenses by category
- **Monthly Graph** - Bar chart showing expenses for each month
- **Recent Transactions** - Last 5 transactions
- Quick access via bottom navigation

### 3. Add Transaction Screen
- **Type Toggle** - Switch between Income and Expense
- **Amount Input** - Numeric keyboard with ₹ symbol
- **Category Dropdown** - Dynamic based on transaction type
- **Date Picker** - Select transaction date
- **Description Field** - Add notes (optional)
- **Payment Mode** - Choose payment method
- Comprehensive validation

### 4. Transaction List Screen
- **Balance Display** - Current balance at top
- **Type Filter** - All / Income / Expense toggle
- **Advanced Filters** - By date and category
- **Transaction Cards** - Full details with icons
- **Swipe to Delete** - With confirmation dialog
- **Empty State** - When no transactions match filters

### 5. Analytics Screen
- **Date Filter** - Select time period
- **Summary Cards** - Income, Expense, Balance
- **Pie Chart** - Category-wise expense distribution
- **Bar Chart** - Monthly expenses for current year
- **Statistics** - Highest spending category, transaction count, savings status

### 6. Settings Screen
- **Currency Selection** - Choose preferred currency (₹ INR default)
- **Dark Mode Toggle** - Switch themes
- **Reset Data** - Clear all transactions with confirmation
- **App Version** - Current version info
- **About Dialog** - App information and features
- **Statistics** - Total transaction count

## 📊 Data Structure

### Transaction Model
```dart
- id: String (auto-generated timestamp)
- amount: double (validated, positive only)
- type: TransactionType (income or expense enum)
- category: String (from predefined categories)
- date: DateTime (defaults to now)
- description: String (optional, max 200 chars)
- paymentMode: String (from predefined modes)
```

### Categories

**Expense (9):**
- 🍽️ Food
- 🚗 Transport
- 🛍️ Shopping
- 🎬 Entertainment
- 📄 Bills
- 🏥 Health
- 🎓 Education
- 🏠 Rent
- ➕ Other

**Income (6):**
- 💰 Salary
- 💼 Business
- 💻 Freelance
- 📈 Investment
- 🎁 Gift
- ➕ Other

### Payment Modes
- Cash, Credit Card, Debit Card, UPI, Net Banking, Wallet, Other

## 🛠️ Technology Stack

- **Framework:** Flutter 3.0+
- **Language:** Dart 3.0+
- **Database:** Hive (local, offline-first)
- **Charts:** fl_chart (pie & bar charts)
- **Formatting:** intl (date & currency)
- **State Management:** StatefulWidget + ValueListenableBuilder
- **Architecture:** Clean architecture with separation of concerns

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/                      # Data models
│   ├── transaction_model.dart   # Transaction with Hive
│   └── category_model.dart      # Category definition
├── services/                    # Business logic
│   └── hive_service.dart        # Database operations
├── utils/                       # Utilities
│   ├── constants.dart           # Categories, colors, enums
│   └── helpers.dart             # Formatters, validators
├── screens/                     # App screens
│   ├── splash_screen.dart
│   ├── main_navigation_screen.dart
│   ├── home_screen.dart
│   ├── add_transaction_screen.dart
│   ├── transaction_list_screen.dart
│   ├── analytics_screen.dart
│   └── settings_screen.dart
└── widgets/                     # Reusable components
    ├── category_icon_widget.dart
    ├── transaction_item_widget.dart
    ├── balance_card_widget.dart
    ├── pie_chart_widget.dart
    ├── bar_chart_widget.dart
    └── empty_state_widget.dart
```

## ⚙️ Configuration

### Required Setup

**1. Generate Hive Adapters:**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```
This creates `transaction_model.g.dart` which is essential for Hive to work.

**2. Verify Dependencies:**
```bash
flutter pub get
```

**3. Check Flutter Setup:**
```bash
flutter doctor
```

## 🎯 Requirements Met

This app fulfills ALL requirements from the specification:

✅ Splash screen with logo, loading, Hive init
✅ Home screen with balance and dashboard
✅ Category-wise expense dashboard (pie chart)
✅ Monthly expense bar graph (current year)
✅ Recent transaction history
✅ Bottom navigation on all main screens
✅ FAB on all screens for adding transactions
✅ Income/Expense toggle on add screen
✅ All form fields with validation
✅ Date filters: Today, Yesterday, Last 7 Days, This Month, All
✅ Transaction list with filters
✅ Swipe to delete with confirmation
✅ Color indicators (green=income, red=expense)
✅ Analytics screen with charts
✅ Settings screen with preferences
✅ Empty states everywhere
✅ Indian Rupee (₹) formatting
✅ No backend/Firebase (local only)
✅ Mobile-first design

**Correctly Excluded:**
❌ Total Income/Expense on home WITHOUT date filter (as specified)
> Note: These ARE available in Analytics screen WITH date filters

## 🚨 Important Notes

1. **Must Run build_runner:** The app WILL NOT work without generating Hive adapters
2. **Mobile-First:** Designed for portrait mode on mobile devices
3. **Offline-First:** All data stored locally, no internet required
4. **Date Restriction:** Can only add transactions up to current date
5. **Amount Validation:** Must be positive, max 2 decimal places

## 📝 Usage Guide

### Adding a Transaction
1. Tap the **+** FAB button
2. Choose **Income** or **Expense**
3. Enter **Amount** (₹)
4. Select **Category** from dropdown
5. Pick **Date** (defaults to today)
6. Add **Description** (optional)
7. Choose **Payment Mode**
8. Tap **Save Transaction**

### Viewing Analytics
1. Go to **Analytics** tab
2. Select **Date Filter** (Today, Last 7 Days, etc.)
3. View summary cards (Income, Expense, Balance)
4. Check pie chart for category breakdown
5. Review bar chart for monthly trends
6. Read summary statistics

### Filtering Transactions
1. Go to **Transactions** tab
2. Toggle between **All / Income / Expense**
3. Tap **filter icon** for advanced filters
4. Choose date range and/or category
5. Tap **Apply**

### Deleting a Transaction
**Method 1:** Swipe left on transaction → Confirm
**Method 2:** Tap delete icon → Confirm

## 🧪 Testing

Run these tests after setup:
- [ ] Add income transaction
- [ ] Add expense transaction
- [ ] View on dashboard
- [ ] Check balance calculation
- [ ] Apply date filter
- [ ] Apply category filter
- [ ] Delete transaction
- [ ] View analytics
- [ ] Check charts update
- [ ] Reset all data
- [ ] Add transaction after reset

## 🐛 Troubleshooting

| Issue | Solution |
|-------|----------|
| "Cannot find adapter" | Run `build_runner build` |
| "Box not initialized" | Wait for splash screen to complete |
| Charts not showing | Add transactions or change filter |
| Build errors | Run `flutter clean && flutter pub get` |

See `SETUP_GUIDE.md` for detailed troubleshooting.

## 🎓 What You'll Learn

- Hive database integration
- Code generation with build_runner
- Complex form handling & validation
- Chart visualization (fl_chart)
- Bottom navigation implementation
- Swipe-to-delete with confirmations
- Date filtering logic
- Currency formatting (intl)
- Empty state handling
- Material Design principles
- Mobile app architecture
- State management patterns

## 🔮 Future Enhancements

Potential additions (not in current scope):
- [ ] Export to CSV/PDF
- [ ] Recurring transactions
- [ ] Budget limits & alerts
- [ ] Multi-currency support
- [ ] Receipt photo upload
- [ ] Biometric lock
- [ ] Cloud backup
- [ ] Widgets
- [ ] Sharing functionality
- [ ] Search transactions

## 📄 Documentation

- **SETUP_GUIDE.md** - Complete setup instructions & troubleshooting
- **PROJECT_STRUCTURE.md** - Architecture overview
- Code comments throughout

## 🤝 Contributing

This is a complete, standalone project. Feel free to:
- Fork and customize
- Use in your portfolio
- Learn from the code structure
- Build additional features

## 📧 Support

Having issues?
1. Check `SETUP_GUIDE.md`
2. Verify `build_runner` was executed
3. Run `flutter doctor`
4. Check console for error messages

## 🎉 Credits

Built with Flutter and Hive following best practices for mobile app development.

---

**Ready to track your finances? Follow the Quick Start guide above!** 📱💰