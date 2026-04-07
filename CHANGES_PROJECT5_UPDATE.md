# Project 5 update summary

## Frontend
- Added property detail page: `/san-pham/{id}`.
- Upgraded property listing with better CTA buttons and accessory links.
- Added accessory shopping page: `/phu-kien`.
- Added accessory detail page: `/phu-kien/{id}`.
- Added cart page with quantity update, remove item, clear cart and checkout: `/phu-kien/gio-hang`.
- Added order success page after checkout.
- Updated web header/footer to include accessory and cart navigation.
- Added new responsive UI styles in `src/main/webapp/css/site.css`.

## Backend
- Home controller now pushes real building and accessory data to JSP views.
- Added `AccessoryController` for accessory listing, detail, cart and checkout flow.
- Added `CustomerController` for `/admin/customer-list`.
- Added `StaffController` for `/admin/staff-overview`.
- Added `GlobalViewDataAdvice` to provide common view data like districts, type codes and cart count.
- Extended `BuildingService` and `BuildingServiceImpl`:
  - building detail loading
  - building options for accessory filters/checkout
  - building staff assignment persistence
- Fixed admin building assignment flow and building delete JSON response.
- Fixed staff role code lookup from `staff` to `STAFF`.
- Added customer mapping to staff (`assignmentcustomer`) through `UserEntity` and new `CustomerEntity`.
- Added accessory/order domain:
  - `AccessoryEntity`
  - `AccessoryOrderEntity`
  - `AccessoryOrderItemEntity`
  - repositories and services for search, cart and order placement

## Database
Run `database/project5_extension.sql` after the base database script.

New tables:
- `accessory`
- `accessory_order`
- `accessory_order_item`

Existing tables now used in backend/admin view:
- `customer`
- `assignmentcustomer`
- `assignmentbuilding`

## Notes
- This environment did not include Maven, so the project was updated structurally and carefully reviewed, but I could not run a full `mvn compile` verification here.
