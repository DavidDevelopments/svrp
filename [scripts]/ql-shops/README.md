# QL Shops - Advanced Ownable Shop System

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![Framework](https://img.shields.io/badge/framework-ESX%20%7C%20QBCore%20%7C%20QBox-green.svg)

> Professional ownable shop system with boss management, stock control, dynamic pricing, and complete multi-framework support for FiveM roleplay servers.

**Developed by [QuantumLab](https://QuantumLab.tebex.io)**

---

## 🌟 Features

### Core Features
- ✅ **Multi-Framework Support** - ESX, QBCore, QBox
- ✅ **Multi-Inventory Support** - ox_inventory, qb-inventory (auto weight checking)
- ✅ **Multi-Target Support** - ox_target, qtarget, qb-target, community_bridge
- ✅ **Multi-DrawText Support** - ox_lib, qb-core
- ✅ **Shop Ownership System** - Buy and manage your own shops
- ✅ **Boss Menu** - Complete management interface for shop owners
- ✅ **Employee System** - Hire/fire employees with grade permissions
- ✅ **Dynamic Stock** - Real-time inventory management with restock options
- ✅ **Dynamic Pricing** - Custom price control for each item
- ✅ **Transaction History** - Track all sales, restocks, and fund movements
- ✅ **Invoice System** - Automated transaction receipts
- ✅ **Shop Levels** - Progression system based on sales
- ✅ **Rental & Lifetime Ownership** - Flexible ownership types
- ✅ **Activity Logs** - Complete shop activity tracking
- ✅ **Job-Based Shops** - Police/EMS/Mechanic armories with job restrictions

### Shop Types Included
- **10x 24/7 Markets** - Food, drinks, snacks
- **6x Liquor Stores** - Alcohol, tobacco
- **1x Hardware Store** - Tools, electronics
- **9x Ammunation** - Weapons and ammunition
- **3x Police Armories** - LSPD equipment (MRPD, Sandy, Paleto)
- **2x EMS Supply** - Medical supplies (Pillbox, Sandy)

### Boss Menu Features
- 📊 Shop Dashboard & Statistics
- 💰 Fund Management (Deposit/Withdraw)
- 📦 Stock Management & Restocking
- 💵 Price Override System
- 👥 Employee Management (Hire/Fire/Grade)
- 📈 Sales Analytics
- 📜 Transaction History
- 🧾 Invoice Records
- 📋 Activity Logs
- ⚙️ Shop Settings

---

## 📋 Requirements

### Dependencies (Required)
- [ox_lib](https://github.com/overextended/ox_lib) - UI & callbacks
- [oxmysql](https://github.com/overextended/oxmysql) - Database
- **Inventory System:**
  - [ox_inventory](https://github.com/overextended/ox_inventory) **OR**
  - [qb-inventory](https://github.com/qbcore-framework/qb-inventory)
- **Target System (if using target interaction):**
  - [ox_target](https://github.com/overextended/ox_target) **OR**
  - [qtarget](https://github.com/overextended/qtarget) **OR**
  - [qb-target](https://github.com/qbcore-framework/qb-target) **OR**
  - [community_bridge](https://github.com/TheOrderFivem/community_bridge)

### Framework Support
- ✅ ESX Legacy
- ✅ QBCore
- ✅ QBox

---

## 📥 Installation

### Step 1: Download & Extract
1. Download the latest release
2. Extract the `ql-shops` folder
3. Place it in your server's `resources/[standalone]` folder

### Step 2: Database Setup
1. Open your database management tool (HeidiSQL, phpMyAdmin, etc.)
2. Import the SQL file:
   ```sql
   installtion/ql-shops.sql
   ```
3. Verify that 9 tables were created:
   - `ql_shop_history`
   - `ql_shop_owners`
   - `ql_shop_employees`
   - `ql_shop_stock`
   - `ql_shop_activity`
   - `ql_shop_transactions`
   - `ql_shop_orders`
   - `ql_shop_fund_transactions`
   - `ql_shop_invoices`

### Step 3: Resource Configuration

#### server.cfg
Add this to your `server.cfg` **AFTER** your framework and dependencies:

```cfg
# Framework (load first)
ensure es_extended          # If using ESX
ensure qb-core              # If using QBCore
ensure qbx_core             # If using QBox

# Dependencies
ensure oxmysql
ensure ox_lib
ensure ox_inventory         # OR qb-inventory
ensure ox_target           # OR qtarget/qb-target/community_bridge

# QL Shops (load last)
ensure apex-shops
```

### Step 4: Configure Your Setup

#### Main Configuration (`config.lua`)

```lua
-- Framework Selection
Config.Framework = 'qbox'  -- Options: 'esx', 'qbcore', 'qbox'

-- Inventory System
Config.Inventory = 'ox_inventory'  -- Options: 'ox_inventory', 'qb-inventory'

-- Interaction Type
Config.InteractionType = 'drawtext'  -- Options: 'target', 'drawtext'
Config.DrawTextSystem = 'ox_lib'     -- Options: 'ox_lib', 'qb-core' (if using drawtext)
Config.TargetSystem = 'ox_target'    -- Options: 'ox_target', 'qtarget', 'qb-target' (if using target)

-- NPC Options
Config.UseNPCs = false  -- Set to true if you want shop keeper NPCs

-- ox_inventory Sync
Config.SyncOxInventoryShops = false  -- Keep false to use ql-shops configurations
```

### Step 5: Prevent Duplicate Shops

**IMPORTANT:** If you have ox_inventory shops enabled, you'll see duplicate shops!

#### Option 1: Use Only QL Shops (Recommended)
1. Open `ox_inventory/data/shops.lua`
2. Comment out ALL shop definitions (add `--` before each line):
   ```lua
   -- return {
   --     General = {
   --         name = 'Shop',
   --         ...
   --     }
   -- }
   ```
3. Keep `Config.SyncOxInventoryShops = false` in ql-shops
4. Restart server

#### Option 2: Sync from ox_inventory
1. **FIRST**, comment out `ox_inventory/data/shops.lua` (required!)
2. Set `Config.SyncOxInventoryShops = true` in ql-shops `config.lua`
3. ql-shops will automatically use ox_inventory's shop locations
4. Restart server

**Never run both systems at the same time!**

### Step 6: Start Server & Test
1. Start/restart your server
2. Check console for:
   ```
   [ql-shops] Framework detected: QBox
   [ql-shops] Loaded X shops from config-shops.lua
   [ql-shops] Loaded X shops from config-ammunitions.lua
   [ql-shops] Loaded X shops from config-armory.lua
   ```
3. Go to any shop location
4. You should see ONE interaction option
5. Test purchasing items
6. Test boss menu (if shop has ownership enabled)

---


### Adding a New Shop

1. **Choose the right config file:**
   - General store? → `config-shops.lua`
   - Weapon shop? → `config-ammunitions.lua`
   - Job shop? → `config-armory.lua`

2. **Copy an existing shop and modify:**

```lua
['my_new_shop'] = {
    label = 'My Shop Name',
    categories = { 'food_drinks', 'snacks' },  -- Categories to sell
    ped = {
        model = 'mp_m_shopkeep_01',
        coords = vector4(x, y, z, heading)  -- Your location
    },
    blip = {
        sprite = 59,      -- Blip icon
        color = 17,       -- Blip color
        scale = 0.7,      -- Blip size
        label = 'My Shop'
    },
    boss = {
        enabled = true,  -- Enable ownership & boss menu
        coords = vector4(x, y, z, heading),  -- Boss menu location (optional)
        size = vector3(2.0, 1.0, 2.0),
        heading = 0.0
    }
},
```

3. **Restart the resource:** `restart apex-shops`

### Available Categories

| Category | Description |
|----------|-------------|
| `food_drinks` | Food and beverages |
| `snacks` | Snacks and candy |
| `alcohol` | Beer, wine, spirits |
| `tobacco` | Cigarettes, lighters |
| `tools` | Tools and equipment |
| `electronics` | Phones, gadgets |
| `medical` | Medical supplies |
| `weapons` | Firearms, melee |
| `ammo` | Ammunition |
| `police_weapons` | Police firearms |
| `police_equipment` | Police gear |
| `ems_equipment` | EMS medical gear |
| `mechanic_parts` | Vehicle parts |

### Adding Items

Items are defined in `config.lua` under `Config.Items`:

```lua
['water'] = {
    label = 'Water Bottle',
    price = 5,
    category = 'food_drinks',
    description = 'Stay hydrated on the go.',
    icon = 'water_drop'
},
```

**Item name MUST match your inventory system's item name!**

### Job-Based Shops (No Ownership)

For shops that require a job but don't have ownership:

```lua
['police_armory_mrpd'] = {
    label = 'LSPD Armory',
    job = 'police',  -- Required job to access
    categories = { 'police_weapons', 'police_equipment' },
    ped = {
        model = 's_m_y_cop_01',
        coords = vector4(452.6, -980.0, 30.68, 90.0)
    },
    blip = {
        sprite = 110,
        color = 29,
        scale = 0.0,  -- Hidden blip (only for police)
        label = 'LSPD Armory'
    },
    -- NO boss section = no ownership system
},
```

---

## 🎮 Usage Guide

### For Players

#### Shopping
1. Walk up to any shop blip on the map
2. Press **[E]** (drawtext) or click (target) to open shop
3. Browse categories and items
4. Select quantity and click "Purchase"
5. Choose payment method (Cash/Bank)
6. Receive your items and invoice

#### Buying a Shop
1. Find a shop with boss menu enabled
2. Go to the boss menu location (briefcase blip or coordinates)
3. Press **[E]** (drawtext) or click (target) to open boss menu
4. Click "Purchase Shop" (if not owned)
5. Choose ownership type:
   - **Lifetime** - Pay once, own forever
   - **Rental** - Pay weekly/monthly fee
6. Confirm purchase

### For Shop Owners

#### Managing Your Shop
1. Go to your shop's boss menu location
2. Open the boss menu
3. Available options:
   - **Dashboard** - View sales stats and shop info
   - **Stock Management** - Restock items, check inventory
   - **Price Management** - Set custom prices
   - **Employee Management** - Hire/fire staff, set grades
   - **Fund Management** - Deposit/withdraw money
   - **Transaction History** - View all sales
   - **Activity Logs** - Monitor shop activity

#### Hiring Employees
1. Open boss menu → Employees
2. Click "Hire Employee"
3. Enter player's citizen ID
4. Set employee grade (0-4)
5. Employees can access the shop based on their grade

#### Restocking Items
1. Open boss menu → Stock Management
2. Find the item to restock
3. Enter restock quantity
4. Cost is deducted from shop balance
5. Stock updates in real-time

---

## 🔧 Troubleshooting

### Duplicate Shops Appearing?
- Comment out `ox_inventory/data/shops.lua`
- Set `Config.SyncOxInventoryShops = false`
- Restart server

### QBox Export Errors?
- Make sure `qbx_core` is started **before** `apex-shops`
- Verify QBox is up to date
- Check server console for specific export errors

### Boss Menu Not Showing?
- Check `boss.enabled = true` in shop config
- Verify you're at the correct `boss.coords`
- For job shops, confirm you have the required job

### DrawText Not Hiding?
- Update to latest `client/main.lua`
- Verify `Config.InteractionType = 'drawtext'`
- Check that `isShopOpen` variable is working

### Shop Not Appearing?
- Verify shop ID is unique
- Check coordinates are correct
- Confirm categories exist in `config.lua`
- Check server console for errors

### Inventory Issues?
- For qb-inventory: Set `Config.Inventory = 'qb-inventory'`
- For ox_inventory: Set `Config.Inventory = 'ox_inventory'`
- Verify item names match your inventory's items
- Check weight limits (qb-inventory uses QBCore.Config.Player.MaxWeight)

---

## 📊 Database Schema

### Tables Created
- `ql_shop_history` - Purchase history tracking
- `ql_shop_owners` - Shop ownership records
- `ql_shop_employees` - Employee management
- `ql_shop_stock` - Inventory stock tracking
- `ql_shop_activity` - Activity logs
- `ql_shop_transactions` - Transaction records
- `ql_shop_orders` - Order history
- `ql_shop_fund_transactions` - Fund movements
- `ql_shop_invoices` - Invoice system

All tables include proper indexes, foreign keys, and constraints for optimal performance.

---

## 🛡️ Security Features

- ✅ Server-side validation for all transactions
- ✅ SQL injection protection via parameterized queries
- ✅ Job-based access control
- ✅ Ownership verification
- ✅ Employee permission system
- ✅ Anti-cheat measures for inventory manipulation
- ✅ Weight checking for qb-inventory
- ✅ Transaction logging for auditing

---

## 🚀 Performance

- Optimized database queries with indexes
- Efficient blip management with distance checking
- Client-side caching for shop data
- Minimal server impact
- Real-time stock updates
- Async database operations

---

## 📝 Support

### Getting Help
- Check this README for common issues
- Review configuration files carefully
- Check server console for errors
- Verify all dependencies are installed

### Community
- [QuantumLab Tebex Store](https://QuantumLab.tebex.io)

---

## 📜 License

This resource is proprietary software developed by QuantumLab.
Unauthorized distribution, modification, or resale is prohibited.

---

## 🎯 Credits

**Developed by QuantumLab**
- Version: 1.0.0
- Framework Support: ESX, QBCore, QBox
- Inventory Support: ox_inventory, qb-inventory
- Target Support: ox_target, qtarget, qb-target, community_bridge

---

## 🔄 Changelog

### Version 1.0.0
- ✅ Initial release
- ✅ Multi-framework support (ESX, QBCore, QBox)
- ✅ Multi-inventory support (ox_inventory, qb-inventory)
- ✅ Complete boss menu system
- ✅ Employee management
- ✅ Dynamic stock & pricing
- ✅ Transaction history & invoices
- ✅ Shop ownership (rental & lifetime)
- ✅ Job-based shop access
- ✅ Activity logging
- ✅ Shop level progression

---

**Enjoy your new shop system! 🛒**

*For updates and more resources, visit [QuantumLab.tebex.io](https://QuantumLab.tebex.io)*
