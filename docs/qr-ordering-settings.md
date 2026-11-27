# Bật/tắt gọi món qua QR

Nhà hàng bật hoặc tắt riêng từng kênh gọi món qua QR ở **Cài đặt → Gọi món
qua QR** (`/app/settings`), ngay dưới mục Nhà hàng:

- **Gọi món tại bàn** (`tableEnabled`): QR dán ở từng bàn.
- **Gọi món mang đi** (`takeawayEnabled`): QR menu chung ở quầy (xem
  `docs/menu-link-qr.md`).

Kênh tắt thì khách vẫn xem được menu nhưng không gọi món được. Một kênh chỉ
nhận gọi món khi công tắc bật **và** gói có tính năng tương ứng.

## Quyền và gói

| Điều kiện | Hiển thị |
| --- | --- |
| Không có `RESTAURANT_PROFILE_VIEW` | Không có mục, không gọi API |
| Có `RESTAURANT_PROFILE_VIEW`, không có `RESTAURANT_PROFILE_UPDATE` | Chỉ xem: công tắc khoá, ghi chú "Bạn chỉ có quyền xem cài đặt này." |
| Có `RESTAURANT_PROFILE_UPDATE` (mặc định OWNER, MANAGER) | Gạt được |
| Gói thiếu `QR_TABLE_ORDER` / `QR_STATIC_ORDER` | Công tắc của kênh đó khoá, kèm "Gói dịch vụ hiện tại chưa có tính năng …" |

Tính năng gói lấy từ `AppSession.features` (danh sách feature của
subscription hiện tại), qua `AccessPolicy.hasQrOrderingFeature`. API này không
trả thông tin gói. Quyền sửa qua `AccessPolicy.canManageQrOrdering`.

## API (sau /api/v1)

| Method | Path | Body / kết quả | Quyền |
| --- | --- | --- | --- |
| GET | /restaurants/me/qr-ordering | `{tableEnabled, takeawayEnabled}` | RESTAURANT_PROFILE_VIEW |
| PUT | /restaurants/me/qr-ordering | Gửi đủ cả hai field boolean; trả cùng dạng | RESTAURANT_PROFILE_UPDATE |

Cả hai trả `Cache-Control: no-store`; app không cache, mỗi lần mở Cài đặt đọc
lại. Lỗi: 400 `VALIDATION_ERROR`, 401, 403, 404 `RESTAURANT_NOT_FOUND`, tất cả
qua `ApiErrorMapper`. Response thiếu field hoặc field không phải boolean bị coi
là lỗi.

## Luồng UI

- Gạt **tắt** một kênh luôn hỏi lại: "Các yêu cầu QR đang chờ của kênh
  này sẽ bị huỷ." Huỷ thì không gửi gì.
- Gạt **bật** gửi ngay.
- Mỗi lần lưu gửi đủ cả hai field: kênh không gạt giữ nguyên giá trị đang có.
  Trong lúc lưu, công tắc hiện giá trị mới và cả hai công tắc khoá. Lưu xong
  áp đúng response của PUT; lỗi thì công tắc quay về giá trị cũ và SnackBar
  báo lỗi.
- Tắt một kênh làm backend huỷ request PENDING của kênh đó
  (`QR_ORDERING_DISABLED`). Inbox nhận sự kiện realtime như mọi lần huỷ khác
  (xem `docs/qr-order-management.md`).

## Mã nguồn

- Domain: `lib/features/settings/domain/entities/qr_ordering_settings.dart`
  (`QrOrderingSettings`, `QrOrderingChannel`),
  `domain/repositories/qr_ordering_settings_repository.dart`.
- Data: `data/qr_ordering_settings_remote_data_source.dart`,
  `data/qr_ordering_settings_repository_impl.dart`.
- Presentation: `QrOrderingSettingsController`
  (`presentation/controllers/qr_ordering_settings_controller.dart`);
  `qrOrderingSettingsRepositoryProvider` và `qrOrderingSettingsProvider` trong
  `settings_providers.dart` (reset theo `settingsScopeProvider`);
  `_QrOrderingSection` trong `settings_screen.dart`.

## Kiểm thử

- `test/features/settings/qr_ordering_settings_test.dart`: entity, repository
  (GET/PUT, body đủ hai field, response sai dạng, mã lỗi) và controller (giữ
  kênh còn lại, áp response, quay lại khi lỗi, chặn lưu chồng).
- `test/features/settings/settings_screen_test.dart`: xác nhận khi tắt, bật
  không hỏi, chỉ xem, thiếu tính năng gói, không có quyền xem, lỗi tải/lưu,
  màn 320 px chữ 200%.
- `test/core/auth/access_policy_test.dart`: `canManageQrOrdering`,
  `hasQrOrderingFeature`.
- `test/features/qr_order/qr_request_widget_test.dart`: nhãn lý do huỷ
  `QR_ORDERING_DISABLED`.
