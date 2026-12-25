// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Xây POS';

  @override
  String get settingsAppSection => 'Ứng dụng';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get settingsLanguageDialogTitle => 'Chọn ngôn ngữ';

  @override
  String get settingsLanguageVietnamese => 'Tiếng Việt';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguageSaveError =>
      'Đã đổi ngôn ngữ nhưng chưa lưu được cho lần mở app sau.';

  @override
  String get settingsLanguageReadError => 'Chưa đọc được ngôn ngữ đã lưu.';

  @override
  String get settingsAutoUpdateReadError =>
      'Chưa đọc được lựa chọn đã lưu. Bạn có thể bật lại khi cần.';

  @override
  String get settingsAutoUpdateSaveError =>
      'Lựa chọn đã áp dụng nhưng chưa được lưu cho lần mở app sau.';

  @override
  String get settingsAutoUpdateTitle => 'Cập nhật tự động';

  @override
  String get settingsAutoUpdateSubtitle =>
      'Tự nhận đơn, món và cảnh báo mới mà không cần tải lại.';

  @override
  String get settingsPrivacyPolicy => 'Chính sách quyền riêng tư';

  @override
  String get settingsTermsOfUse => 'Điều khoản sử dụng';

  @override
  String get settingsVersion => 'Phiên bản';

  @override
  String get commonClose => 'Đóng';

  @override
  String get commonBack => 'Quay lại';

  @override
  String get commonCancel => 'Huỷ';

  @override
  String get commonCancelAlt => 'Hủy';

  @override
  String get commonEdit => 'Sửa';

  @override
  String get commonSave => 'Lưu';

  @override
  String get commonConfirm => 'Xác nhận';

  @override
  String get commonRetry => 'Thử lại';

  @override
  String get commonRefresh => 'Làm mới';

  @override
  String get commonLoadMore => 'Tải thêm';

  @override
  String get commonSearch => 'Tìm kiếm';

  @override
  String get commonClearSearch => 'Xoá tìm kiếm';

  @override
  String get commonFilter => 'Bộ lọc';

  @override
  String get commonClearFilter => 'Xóa bộ lọc';

  @override
  String get commonCloseFilter => 'Đóng bộ lọc';

  @override
  String get commonMenu => 'Menu';

  @override
  String get commonMore => 'Khác';

  @override
  String get commonLogout => 'Đăng xuất';

  @override
  String get commonCopy => 'Sao chép';

  @override
  String get commonOpen => 'Mở';

  @override
  String get commonCloseMenu => 'Đóng menu';

  @override
  String get commonCloseNotice => 'Đóng thông báo';

  @override
  String get commonExitAppTitle => 'Thoát ứng dụng?';

  @override
  String get commonExitAppMessage => 'Bạn có chắc muốn thoát không?';

  @override
  String get commonStay => 'Ở lại';

  @override
  String get commonExit => 'Thoát';

  @override
  String get navCategorySalesOps => 'BÁN HÀNG & VẬN HÀNH';

  @override
  String get navCategoryKitchen => 'BẾP';

  @override
  String get navCategoryManagement => 'QUẢN LÝ';

  @override
  String get navCategoryReports => 'BÁO CÁO';

  @override
  String get navCategoryInventory => 'KHO';

  @override
  String get navCategoryAccount => 'TÀI KHOẢN';

  @override
  String get navOverview => 'Tổng quan';

  @override
  String get navOrders => 'Đơn hàng';

  @override
  String get navOrderCreate => 'Gọi món';

  @override
  String get navTakeawayOrders => 'Đơn mang đi';

  @override
  String get navTakeawayShort => 'Mang đi';

  @override
  String get navKitchenDisplay => 'Màn hình bếp';

  @override
  String get navKitchenShort => 'Bếp';

  @override
  String get navStaff => 'Nhân viên';

  @override
  String get navMenu => 'Thực đơn';

  @override
  String get navTables => 'Sơ đồ bàn';

  @override
  String get navTablesShort => 'Bàn';

  @override
  String get navDailyRevenue => 'Doanh thu ngày';

  @override
  String get navReports => 'Báo cáo';

  @override
  String get navReferenceMargin => 'Giá vốn & lãi tham chiếu';

  @override
  String get navCashbook => 'Sổ thu chi';

  @override
  String get navInventory => 'Tồn kho';

  @override
  String get navInventoryDocuments => 'Chứng từ kho';

  @override
  String get navInventoryAlerts => 'Cảnh báo tồn kho';

  @override
  String get navInventoryAudits => 'Kiểm kê';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get navSearchFeaturesHint => 'Tìm chức năng…';

  @override
  String get navNoPermissionsTitle => 'Chưa được cấp quyền';

  @override
  String get navNoPermissionsHint =>
      'Tài khoản chưa có chức năng nào. Liên hệ chủ quán để được phân quyền.';

  @override
  String navNoMatchingFeature(String query) {
    return 'Không có chức năng “$query”';
  }

  @override
  String get navNoMatchingFeatureHint =>
      'Thử từ khác, ví dụ: đơn, kho, báo cáo.';

  @override
  String navSearchResultsCount(int count) {
    return '$count kết quả';
  }

  @override
  String navCollapseGroup(String group) {
    return 'Thu gọn $group';
  }

  @override
  String navExpandGroup(String group) {
    return 'Mở rộng $group';
  }

  @override
  String navPackageLabel(String code) {
    return 'Gói $code';
  }

  @override
  String navBadgeItems(int count) {
    return '$count mục';
  }

  @override
  String get navNoAccessibleFeature =>
      'Tài khoản chưa được cấp quyền truy cập chức năng nào.';

  @override
  String get navSelectFeatureHint => 'Chọn chức năng từ menu.';

  @override
  String navScreenComingSoon(String label) {
    return 'Màn hình $label đang được hoàn thiện.';
  }

  @override
  String get routeOrderDetail => 'Chi tiết đơn hàng';

  @override
  String get routeRecipe => 'Công thức';

  @override
  String get routeWarehouses => 'Quản lý kho';

  @override
  String get routeAlertDetail => 'Chi tiết cảnh báo';

  @override
  String get routeStockAuditCreate => 'Tạo kiểm kê';

  @override
  String get routeStockAuditDetail => 'Chi tiết kiểm kê';

  @override
  String get routeStockDocumentCreate => 'Tạo chứng từ';

  @override
  String get routeStockDocumentDetail => 'Chi tiết chứng từ';

  @override
  String get routeInventoryTransactions => 'Biến động kho';

  @override
  String get routeInventoryTransactionHistory => 'Lịch sử biến động kho';

  @override
  String realtimeQrNewWithTakeaway(int total, int takeaway) {
    return 'Có $total yêu cầu QR mới chờ duyệt ($takeaway mang đi).';
  }

  @override
  String realtimeQrNewTableOnly(int tables) {
    return 'Có $tables yêu cầu QR tại bàn mới chờ duyệt.';
  }

  @override
  String realtimeKitchenNewItems(int count) {
    return 'Bếp có $count lượt món mới cần chế biến.';
  }

  @override
  String get realtimeBannerHalted =>
      'Cập nhật tự động đang dừng. Dữ liệu chỉ mới khi bạn tải lại màn hình.';

  @override
  String get realtimeBannerReconnecting =>
      'Mất kết nối cập nhật tức thời. Đang thử kết nối lại…';

  @override
  String get realtimeBannerRecovered => 'Đã kết nối lại.';

  @override
  String get startupConfigErrorTitle => 'Không tải được cấu hình';

  @override
  String get startupConfigErrorMessage =>
      'Hãy cập nhật hoặc cài lại ứng dụng, sau đó thử lại.';

  @override
  String get qrPrintCard => 'Thẻ in';

  @override
  String get qrCodeLabel => 'Mã QR';

  @override
  String qrSavedFile(String fileName) {
    return 'Đã lưu $fileName.';
  }

  @override
  String get qrSaveFailed => 'Không lưu được tệp. Vui lòng thử lại.';

  @override
  String get qrLinkCopied => 'Đã sao chép đường dẫn.';

  @override
  String get qrOpenLinkFailed => 'Không mở được liên kết.';

  @override
  String get qrCardSemantic => 'Thẻ QR';

  @override
  String get qrRenderFailed => 'Không hiển thị được ảnh QR.';

  @override
  String get qrLoadFailed => 'Không tải được ảnh QR.';

  @override
  String get qrCustomerScanLink => 'Đường dẫn khách quét';

  @override
  String get qrSharePrintCard => 'Chia sẻ / lưu thẻ in';

  @override
  String get qrShareQrCode => 'Chia sẻ / lưu mã QR';

  @override
  String get qrDownloadPrintCard => 'Tải thẻ in';

  @override
  String get qrDownloadQrCode => 'Tải mã QR';

  @override
  String get elapsedJustNow => 'Vừa vào';

  @override
  String elapsedMinutes(int minutes) {
    return '$minutes phút';
  }

  @override
  String elapsedHours(int hours) {
    return '$hours giờ';
  }

  @override
  String elapsedHoursMinutes(int hours, int minutes) {
    return '$hours giờ $minutes phút';
  }

  @override
  String elapsedDays(int days) {
    return '$days ngày';
  }

  @override
  String elapsedDaysHours(int days, int hours) {
    return '$days ngày $hours giờ';
  }

  @override
  String get errGeneric => 'Đã xảy ra lỗi. Vui lòng thử lại.';

  @override
  String get errGenericShort => 'Đã xảy ra lỗi.';

  @override
  String get errNetwork => 'Không thể kết nối đến máy chủ. Vui lòng thử lại.';

  @override
  String get errServerInternal =>
      'Đã xảy ra lỗi trên máy chủ. Vui lòng thử lại sau.';

  @override
  String errOperationFailed(String code) {
    return 'Không thể thực hiện thao tác ($code).';
  }

  @override
  String get errInsufficientAvailableStockShortage =>
      'Kho không đủ nguyên liệu cho một số món. Chưa có thay đổi nào được lưu.';

  @override
  String get errCostPriceRequired =>
      'Nhập giá vốn tham chiếu để xác nhận cấu hình.';

  @override
  String get errInvalidCostConfiguration =>
      'Chưa cấu hình giá vốn không thể đi kèm giá dương. Hãy chọn đặt giá hoặc xóa cấu hình.';

  @override
  String get errActiveRecipeRequired =>
      'Cần một công thức hiện hành hợp lệ trước khi bật sử dụng hoặc gửi món dùng công thức.';

  @override
  String get errRecipeApplicationEnabled =>
      'Món đang sử dụng công thức này. Hãy tắt sử dụng công thức trước khi lưu trữ phiên bản hiện hành.';

  @override
  String get errIngredientCostNotConfigured =>
      'Chưa thể ước tính giá vốn vì có nguyên liệu chưa cấu hình giá tham chiếu.';

  @override
  String get errInvalidImage => 'Chỉ hỗ trợ ảnh JPG, PNG hoặc WebP.';

  @override
  String get errImageTooLarge => 'Ảnh vượt quá 5 MB. Hãy chọn ảnh nhỏ hơn.';

  @override
  String get errImageUploadFailed => 'Chưa tải được ảnh lên. Vui lòng thử lại.';

  @override
  String get errImageStorageNotConfigured =>
      'Máy chủ chưa được cấu hình nơi lưu ảnh. Hãy liên hệ quản trị viên.';

  @override
  String get errLowStockAlertNotFound =>
      'Không tìm thấy cảnh báo hoặc bạn không có quyền truy cập.';

  @override
  String get errInvalidLowStockAlertTransition =>
      'Đợt cảnh báo đã kết thúc hoặc không còn cho phép xác nhận đã xem.';

  @override
  String get errConcurrentLowStockAlertUpdate =>
      'Cảnh báo vừa thay đổi. Hãy tải lại chi tiết trước khi xác nhận.';

  @override
  String get errStockAuditNotFound =>
      'Không tìm thấy phiên kiểm kê hoặc bạn không có quyền truy cập.';

  @override
  String get errStockAuditItemNotFound =>
      'Dòng kiểm kê không thuộc phiên này hoặc không còn truy cập được. Cả batch chưa được lưu.';

  @override
  String get errInvalidStockAuditTransition =>
      'Trạng thái phiên kiểm kê không cho phép thao tác này. Hãy tải lại để đối chiếu.';

  @override
  String get errConcurrentStockAuditUpdate =>
      'Phiên kiểm kê vừa được cập nhật. Bản nhập được giữ; hãy tải lại và đối chiếu trước khi lưu tiếp.';

  @override
  String get errWarehouseStockAuditInProgress =>
      'Kho đã có một phiên đang kiểm kê. Hãy mở danh sách phiên của kho để kiểm tra.';

  @override
  String get errStockAuditEmpty =>
      'Không có hàng hóa phù hợp để bắt đầu kiểm kê.';

  @override
  String get errStockAuditIncomplete =>
      'Phiên còn hàng hóa chưa đếm. Hãy mở bộ lọc Chưa đếm và lưu đủ số đếm.';

  @override
  String get errStockAuditSnapshotStale =>
      'Tồn vật lý đã biến động sau khi bắt đầu. Giữ số đếm để tham khảo; cần hủy phiên và kiểm kê lại.';

  @override
  String get errStockDocumentManagedByAudit =>
      'Chứng từ được sinh từ kiểm kê và chỉ có thể xem. Không sửa hoặc xác nhận qua luồng chứng từ.';

  @override
  String get errStockAuditAdjustmentOutOfRange =>
      'Chênh lệch hoặc tổng giá trị điều chỉnh vượt giới hạn. Hãy kiểm tra dữ liệu kiểm kê.';

  @override
  String get errInvalidInventoryCostData =>
      'Giá tham chiếu kiểm kê không hợp lệ. Hãy đối chiếu dữ liệu trước khi chốt.';

  @override
  String get errIdempotencyKeyRequired =>
      'Thiếu mã xác định yêu cầu tạo. Hãy giữ ngữ cảnh và thử lại đúng yêu cầu.';

  @override
  String get errReservedIdempotencyNamespace =>
      'Mã yêu cầu thuộc vùng dành riêng của hệ thống, không dùng để tạo chứng từ thủ công.';

  @override
  String get errOrderNotFound =>
      'Đơn hoặc dòng món không còn tồn tại hoặc bạn không có quyền truy cập.';

  @override
  String get errConcurrentOrderUpdate =>
      'Đơn đã được cập nhật. Bản đang sửa được giữ; hãy tải lại để đối chiếu.';

  @override
  String get errPaymentNotFound =>
      'Không tìm thấy giao dịch thanh toán hoặc bạn không có quyền truy cập.';

  @override
  String get errOrderAlreadyPaid =>
      'Đơn đã được thanh toán. Hãy tải lại đơn để đối chiếu.';

  @override
  String get errOrderNotPayable =>
      'Đơn hiện không đủ điều kiện thanh toán. Hãy kiểm tra trạng thái và số tiền.';

  @override
  String get errTransferAccountNotConfigured =>
      'Nhà hàng chưa cài tài khoản nhận chuyển khoản. Chủ nhà hàng có thể thêm trong Cài đặt.';

  @override
  String get errTransferQrCurrencyUnsupported =>
      'Mã QR chuyển khoản chỉ hỗ trợ đơn tính bằng VND.';

  @override
  String get errInvalidTransferAccount =>
      'Thông tin tài khoản nhận chuyển khoản không hợp lệ. Hãy kiểm tra ngân hàng, số tài khoản và tên chủ tài khoản.';

  @override
  String get errPaymentAmountMismatch =>
      'Số tiền thanh toán phải bằng tổng tiền mới nhất của đơn. Hãy tải lại và đối chiếu.';

  @override
  String get errConcurrentPaymentUpdate =>
      'Thanh toán đã được cập nhật. Hãy kiểm tra lại trước khi tiếp tục.';

  @override
  String get errPaymentIdempotencyKeyReused =>
      'Yêu cầu thanh toán có key xung đột. Giữ yêu cầu hiện tại và đối chiếu giao dịch trước khi tiếp tục.';

  @override
  String get errInvalidPaymentGroupOrders =>
      'Chọn từ 2 đến 20 đơn hợp lệ để thanh toán gộp.';

  @override
  String get errDuplicateOrderInGroup =>
      'Danh sách thanh toán gộp bị trùng đơn hàng.';

  @override
  String get errTransferReferenceRequired =>
      'Vui lòng nhập mã giao dịch ngân hàng khi thanh toán chuyển khoản.';

  @override
  String get errMixedCurrencyPaymentGroup =>
      'Chỉ có thể gộp thanh toán các đơn có cùng loại tiền tệ.';

  @override
  String get errOrderNotPaid =>
      'Đơn chưa được thanh toán đủ tiền nên chưa thể hoàn tất.';

  @override
  String get errOrderNotReadyForCompletion =>
      'Đơn chưa thể hoàn tất. Tất cả món chưa hủy phải được phục vụ.';

  @override
  String get errTableSessionNotReadyToClose =>
      'Phiên bàn còn đơn hoặc nghĩa vụ thanh toán chưa xử lý nên chưa thể đóng.';

  @override
  String get errIdempotencyKeyReused =>
      'Yêu cầu có key xung đột. Không tự tạo key mới; hãy đối chiếu trước khi gửi lại.';

  @override
  String get errOrderCodeConflict => 'Mã đơn xung đột. Yêu cầu chưa được lưu.';

  @override
  String get errOrderNotEditable => 'Đơn hoặc dòng món không còn cho phép sửa.';

  @override
  String get errInvalidOrderTransition =>
      'Trạng thái đơn không cho phép thao tác này.';

  @override
  String get errInvalidOrderItemTransition =>
      'Món đã đổi trạng thái. Hãy tải lại để kiểm tra trước khi thao tác tiếp.';

  @override
  String get errEmptyOrder => 'Đơn cần ít nhất một món còn hiệu lực.';

  @override
  String get errTableSessionNotOpen =>
      'Phiên bàn không còn mở. Hãy kiểm tra lại bàn.';

  @override
  String get errTableSessionHasServingOrder =>
      'Bàn đã có đơn đang phục vụ. Giữ giỏ và kiểm tra đơn hiện tại để gọi thêm.';

  @override
  String get errInconsistentOrderOrSessionState =>
      'Dữ liệu phiên/đơn chưa nhất quán. Không tự chọn đơn; hãy tải lại hoặc liên hệ quản lý.';

  @override
  String get errTableSessionInUse =>
      'Phiên đang có đơn hoặc nghĩa vụ thanh toán, không thể hủy phiên.';

  @override
  String get errItemNotSellable =>
      'Món vừa hết hàng hoặc không còn được bán. Hãy kiểm tra giỏ món.';

  @override
  String get errOrderCurrencyMismatch =>
      'Tiền tệ hiện tại khác đơn cũ. Không thể thêm dòng vào đơn này.';

  @override
  String get errOrderHasFinancialObligations =>
      'Đơn có nghĩa vụ thanh toán, không thể gọi thêm hoặc hủy trong luồng hiện tại.';

  @override
  String get errInvalidIdempotencyKey =>
      'Idempotency-Key phải không trống và tối đa 100 ký tự.';

  @override
  String get errDineInSessionRequired =>
      'Đơn tại bàn cần mã bàn hoặc phiên đang mở.';

  @override
  String get errAmbiguousOrderSeating =>
      'Chỉ dùng mã bàn hoặc mã phiên, không gửi đồng thời cả hai.';

  @override
  String get errTableOrderRequiresSubmit =>
      'Tạo từ bàn phải gửi SUBMIT, không được tạo nháp.';

  @override
  String get errTakeawayTableNotAllowed => 'Đơn mang đi không được gắn bàn.';

  @override
  String get errTakeawaySessionNotAllowed =>
      'Đơn mang đi không được có phiên bàn.';

  @override
  String get errUnsupportedOrderSource =>
      'Kênh gọi món không được hỗ trợ trên API nhân viên.';

  @override
  String get errOrderAmountLimitExceeded => 'Tổng tiền vượt giới hạn cho phép.';

  @override
  String get errTableAreaNameExists => 'Tên khu vực đã được sử dụng.';

  @override
  String get errTableCodeExists =>
      'Mã bàn đã được sử dụng hoặc đang được giữ bởi bàn đã xóa.';

  @override
  String get errTableAreaInactive => 'Khu vực đang ngừng hoạt động.';

  @override
  String get errTableAreaNotEmpty =>
      'Khu vực còn bàn. Hãy chuyển hoặc xóa các bàn trước.';

  @override
  String get errTableAreaHasOpenSessions =>
      'Khu vực có bàn đang phục vụ, chưa thể tắt.';

  @override
  String get errTableInactive => 'Bàn đang ngừng hoạt động.';

  @override
  String get errTableAlreadyOccupied =>
      'Bàn đã có phiên phục vụ. Vui lòng tải lại.';

  @override
  String get errSameTableTransferNotAllowed =>
      'Bàn đích đang là bàn hiện tại của phiên.';

  @override
  String get errTableSessionMaxTablesExceeded =>
      'Một phiên bàn chỉ được ghép tối đa 10 bàn.';

  @override
  String get errTableSessionLastTableCannotDetach =>
      'Không thể tách bàn cuối cùng của phiên. Hãy dùng Đóng bàn hoặc Hủy phiên.';

  @override
  String get errInconsistentTableSessionState =>
      'Dữ liệu bàn và phiên chưa nhất quán. Hãy tải lại hoặc liên hệ quản lý.';

  @override
  String get errTableHasOpenSession =>
      'Bàn đang có khách, không thể thực hiện thao tác này.';

  @override
  String get errInvalidTableSessionTransition =>
      'Trạng thái phiên không cho phép thao tác này.';

  @override
  String get errConcurrentUpdate =>
      'Dữ liệu đã được người khác cập nhật. Vui lòng tải lại để kiểm tra.';

  @override
  String get errResourceNotFound =>
      'Tài nguyên không còn tồn tại hoặc bạn không còn quyền truy cập.';

  @override
  String get errQrTokenConflict => 'Chưa thể tạo mã QR mới. Vui lòng thử lại.';

  @override
  String get errPublicMenuLinkNotInitialized =>
      'Nhà hàng chưa tạo link menu cho khách.';

  @override
  String get errRestaurantNotFound => 'Không tìm thấy thông tin nhà hàng.';

  @override
  String get errEmptyUpdateRequest => 'Chưa có thay đổi để lưu.';

  @override
  String get errInvalidRequestBody =>
      'Nội dung yêu cầu không hợp lệ. Vui lòng kiểm tra dữ liệu.';

  @override
  String get errMenuGroupNameExists => 'Tên nhóm đã được sử dụng.';

  @override
  String get errSkuExists =>
      'SKU đã được sử dụng hoặc đang được giữ bởi món bán, nguyên liệu hoặc bản ghi đã xóa.';

  @override
  String get errMenuGroupInactive =>
      'Nhóm đã ngừng hoạt động. Vui lòng tải lại lựa chọn nhóm.';

  @override
  String get errMenuGroupNotEmpty =>
      'Nhóm còn món chưa xóa, kể cả món ngừng bán. Hãy chuyển, bỏ nhóm hoặc xóa các món trước.';

  @override
  String get errMenuItemNotFound =>
      'Món không còn tồn tại hoặc bạn không còn quyền truy cập.';

  @override
  String get errIngredientNotFound =>
      'Nguyên liệu không còn tồn tại hoặc bạn không còn quyền truy cập.';

  @override
  String get errMenuGroupNotFound =>
      'Nhóm không còn tồn tại hoặc bạn không còn quyền truy cập.';

  @override
  String get errInvalidMenuItemTransition =>
      'Trạng thái món không cho phép thao tác này. Vui lòng tải lại chi tiết.';

  @override
  String get errInvalidIngredientTransition =>
      'Trạng thái nguyên liệu không cho phép thao tác này. Vui lòng tải lại chi tiết.';

  @override
  String get errRecipeNotFound =>
      'Phiên bản công thức không còn tồn tại hoặc bạn không có quyền truy cập.';

  @override
  String get errOrderItemRecipeSnapshotConflict =>
      'Dữ liệu công thức của dòng món chưa nhất quán. Hãy tải lại đơn để kiểm tra.';

  @override
  String get errInvalidRecipeSnapshotData =>
      'Công thức chưa đủ dữ liệu hợp lệ để gửi món. Giỏ món được giữ nguyên.';

  @override
  String get errRecipeYieldUnitMismatch =>
      'Đơn vị sản lượng công thức khác đơn vị món. Cần kiểm tra công thức trước khi gửi.';

  @override
  String get errRecipeIngredientUnitMismatch =>
      'Đơn vị nguyên liệu trong công thức không còn phù hợp. Không tự quy đổi; hãy kiểm tra lại.';

  @override
  String get errRecipeIngredientUnavailable =>
      'Nguyên liệu trong công thức không còn hợp lệ để gửi món. Hãy liên hệ quản lý.';

  @override
  String get errQuantityOutOfRange =>
      'Lượng cần dùng vượt giới hạn hỗ trợ. Giỏ món được giữ nguyên.';

  @override
  String get errInventoryDefaultWarehouseRequired =>
      'Chưa có kho mặc định hợp lệ để giữ hàng hóa. Hãy liên hệ quản lý cấu hình kho rồi thử lại.';

  @override
  String get errInsufficientAvailableStock =>
      'Tồn khả dụng không đáp ứng thao tác hoặc số đếm thấp hơn lượng đang giữ. Yêu cầu chưa được ghi nhận; hãy đối chiếu trước khi thử lại.';

  @override
  String get errInventoryTrackingModeConflict =>
      'Món không thể vừa trừ tồn trực tiếp vừa dùng công thức. Hãy chọn một chế độ.';

  @override
  String get errStockTrackingChangeNotAllowed =>
      'Chưa thể đổi chế độ tồn kho vì món còn tồn, đang được giữ, có phiếu kho nháp hoặc đang nằm trong phiên kiểm kho đang đếm. Hãy xử lý trước rồi tải lại.';

  @override
  String get errStockItemUnitChangeNotAllowed =>
      'Chưa thể đổi đơn vị vì hàng hóa còn tồn, đang được giữ, có phiếu kho nháp hoặc đang nằm trong phiên kiểm kho đang đếm. Hãy xử lý trước rồi tải lại.';

  @override
  String get errStockItemDeleteNotAllowed =>
      'Chưa thể xóa vì hàng hóa còn tồn, đang được giữ, có phiếu kho nháp hoặc đang nằm trong phiên kiểm kho đang đếm. Hãy xử lý trước rồi tải lại.';

  @override
  String get errReceiptUnitCostRequired => 'Vui lòng nhập đơn giá nhập kho.';

  @override
  String get errReceiptZeroCostConfirmationRequired =>
      'Đơn giá nhập bằng 0đ cần được xác nhận (hàng tặng/0đ) trước khi lưu.';

  @override
  String get errStockDocumentAmountOutOfRange =>
      'Số lượng hoặc thành tiền vượt quá giới hạn cho phép.';

  @override
  String get errStockDocumentLineLimitExceeded =>
      'Mỗi phiếu kho thủ công chỉ được tối đa 100 mặt hàng.';

  @override
  String get errWarehouseHasDraftDocuments =>
      'Không thể tắt/xóa kho vì vẫn còn phiếu kho ở trạng thái Nháp. Hãy xác nhận hoặc hủy các phiếu nháp trước.';

  @override
  String get errWarehouseHasActiveStockAudit =>
      'Không thể tắt/xóa kho vì đang có phiên kiểm kho (Nháp hoặc Đang đếm). Hãy hoàn tất hoặc hủy phiên kiểm kho trước.';

  @override
  String get errIngredientHasDraftDocuments =>
      'Nguyên liệu đang nằm trong phiếu kho Nháp, chưa thể thay đổi hoặc xóa.';

  @override
  String get errIngredientInActiveStockAudit =>
      'Nguyên liệu đang được kiểm kho (Đang đếm), chưa thể thay đổi hoặc xóa.';

  @override
  String get errStockReceiptZeroTotal =>
      'Không thể tạo phiếu chi liên kết với phiếu nhập có tổng giá trị bằng 0.';

  @override
  String get errCashbookExpenseExceedsReceiptTotal =>
      'Tổng số tiền chi vượt quá giá trị phiếu nhập. Hãy giảm số tiền hoặc hủy (VOID) phiếu chi cũ trước để giải phóng hạn mức.';

  @override
  String get errInvalidStockItemReference =>
      'Hàng hóa trong phiếu không hợp lệ. Hãy chọn lại hàng hóa.';

  @override
  String get errInventoryAllocationNotFound =>
      'Dòng món đã gửi chưa có quyết định kho hợp lệ. Hãy tải lại hoặc liên hệ quản lý kiểm tra dữ liệu.';

  @override
  String get errInventoryAllocationConflict =>
      'Trạng thái giữ kho của món đã thay đổi. Hãy tải lại để đối chiếu.';

  @override
  String get errInventoryReservationInvariantViolation =>
      'Dữ liệu giữ hàng hóa chưa nhất quán. Hãy kiểm tra; không tự trừ hoặc giữ bù.';

  @override
  String get errWarehouseHasReservations =>
      'Kho còn hàng hóa đang giữ cho món. Cần xử lý các món đang giữ chỗ trước khi thay đổi.';

  @override
  String get errIngredientHasReservations =>
      'Hàng hóa đang được giữ cho món. Cần xử lý phần giữ chỗ trước khi thay đổi.';

  @override
  String get errConcurrentInventoryUpdate =>
      'Tồn hoặc lượng giữ chỗ đã thay đổi. Hãy tải lại để đối chiếu trước khi thử lại.';

  @override
  String get errIngredientCostUnitMismatch =>
      'Đơn vị trong công thức khác đơn vị hiện tại của nguyên liệu. Không thể ước tính.';

  @override
  String get errIngredientCostUnavailable =>
      'Thiếu nguồn giá tham chiếu của nguyên liệu.';

  @override
  String get errInvalidIngredientReferenceCost =>
      'Giá tham chiếu của nguyên liệu không hợp lệ.';

  @override
  String get errInvalidRecipeCostData =>
      'Dữ liệu công thức chưa đủ hợp lệ để ước tính.';

  @override
  String get errActiveRecipeNotFound => 'Món chưa có công thức đang áp dụng.';

  @override
  String get errActiveRecipeAlreadyExists =>
      'Món đã có công thức đang áp dụng. Bản đang sửa được giữ; hãy tải lại để đối chiếu.';

  @override
  String get errRecipeNotActive =>
      'Công thức này đã ngừng áp dụng. Hãy tải lại công thức hiện tại trước khi tiếp tục.';

  @override
  String get errDuplicateRecipeIngredient =>
      'Nguyên liệu đã có trong công thức. Mỗi nguyên liệu chỉ được xuất hiện một lần.';

  @override
  String get errIngredientInactive =>
      'Nguyên liệu đã ngừng sử dụng. Hãy chọn nguyên liệu đang sử dụng để thay thế.';

  @override
  String get errSameRecipeVersionNotAllowed =>
      'Công thức chưa có thay đổi thực tế.';

  @override
  String get errConcurrentRecipeUpdate =>
      'Công thức đã được người khác cập nhật. Bản đang sửa được giữ; hãy tải lại để đối chiếu.';

  @override
  String get errMenuItemUnitInUse =>
      'Đơn vị món đang được công thức áp dụng sử dụng. Hãy kiểm tra công thức trước khi đổi đơn vị.';

  @override
  String get errMenuItemHasActiveRecipe =>
      'Món đang có công thức áp dụng nên chưa thể xóa. Hãy kiểm tra công thức trước.';

  @override
  String get errIngredientUsedByActiveRecipe =>
      'Nguyên liệu đang được công thức áp dụng sử dụng nên chưa thể ngừng sử dụng hoặc xóa.';

  @override
  String get errIngredientUnitInUse =>
      'Đơn vị nguyên liệu đang được công thức áp dụng sử dụng. Hãy kiểm tra công thức trước khi đổi đơn vị.';

  @override
  String get errInvalidReportDateRange => 'Khoảng ngày báo cáo không hợp lệ.';

  @override
  String get errReportRangeTooLarge =>
      'Khoảng ngày báo cáo vượt quá giới hạn cho phép (tối đa 366 ngày).';

  @override
  String get errInvalidReportCurrency => 'Mã tiền tệ báo cáo không hợp lệ.';

  @override
  String get errInvalidReportSort => 'Tiêu chí sắp xếp báo cáo không hợp lệ.';

  @override
  String get errInvalidReportTimezone =>
      'Cấu hình múi giờ của nhà hàng không hợp lệ. Vui lòng liên hệ quản lý.';

  @override
  String get errInvalidCredentials => 'Email hoặc mật khẩu không đúng';

  @override
  String get errLoginTemporarilyLockedReason =>
      'Bạn đã nhập sai quá nhiều lần.';

  @override
  String get errTooManyRequestsReason => 'Bạn đã gửi quá nhiều yêu cầu.';

  @override
  String errRetryAfterFewMinutes(String reason) {
    return '$reason Vui lòng thử lại sau ít phút.';
  }

  @override
  String errRetryAfterMinutes(String reason, int minutes) {
    return '$reason Vui lòng thử lại sau $minutes phút.';
  }

  @override
  String get errRestaurantInactive =>
      'Nhà hàng đang bị khóa hoặc tạm ngừng hoạt động. Vui lòng liên hệ quản trị viên.';

  @override
  String get errInvalidRefreshToken => 'Phiên đăng nhập đã hết hạn';

  @override
  String get errSubscriptionExpired => 'Gói dịch vụ của nhà hàng đã hết hạn.';

  @override
  String get errSubscriptionMissing => 'Nhà hàng chưa có gói hoạt động.';

  @override
  String get errFeatureNotEntitled => 'Gói hiện tại không hỗ trợ chức năng này';

  @override
  String get errForbidden => 'Bạn không có quyền thực hiện chức năng này';

  @override
  String get errEmailExists => 'Email này đã được sử dụng bởi tài khoản khác.';

  @override
  String get errStaffAccountDeletionPending =>
      'Nhân viên này đang có yêu cầu tự xóa tài khoản nên không thể kích hoạt lại.';

  @override
  String get errAccountDeletionPending =>
      'Tài khoản đang trong thời gian chờ xóa vĩnh viễn.';

  @override
  String get errSuperAdminDeletionNotAllowed =>
      'Tài khoản quản trị hệ thống không được phép tự xóa.';

  @override
  String get errRestaurantDeletionConfirmationRequired =>
      'Vui lòng xác nhận xóa toàn bộ nhà hàng và các tài khoản nhân viên trước khi tiếp tục.';

  @override
  String get errAccountDeletionAlreadyPending =>
      'Tài khoản hoặc nhà hàng đã có yêu cầu xóa đang chờ xử lý.';

  @override
  String get errAccountDeletionNotFound =>
      'Không tìm thấy yêu cầu xóa tài khoản đang chờ xử lý.';

  @override
  String get errAccountDeletionGraceExpired =>
      'Đã quá thời hạn 30 ngày ân hạn nên không thể khôi phục tài khoản.';

  @override
  String get errRestaurantUnavailable =>
      'Nhà hàng không còn hoạt động hoặc đã bị xóa nên không thể khôi phục tài khoản.';

  @override
  String get errStaffLimitExceededRestore =>
      'Nhà hàng đã đạt giới hạn số lượng nhân viên của gói dịch vụ hiện tại nên chưa thể khôi phục.';

  @override
  String get errStaffLimitReached =>
      'Đã đạt giới hạn số lượng nhân viên của gói dịch vụ.';

  @override
  String get errOwnerAccountProtected =>
      'Tài khoản Chủ nhà hàng (OWNER) được bảo vệ, không thể sửa/vô hiệu hóa.';

  @override
  String get errStaffSelfManagementNotAllowed =>
      'Bạn không thể tự chỉnh sửa, vô hiệu hóa hoặc xóa tài khoản của chính mình tại đây. Để tự xóa tài khoản, hãy vào Cài đặt → Tài khoản → Xóa tài khoản.';

  @override
  String get errStaffTargetForbidden =>
      'Bạn không có quyền thao tác với tài khoản có vai trò này.';

  @override
  String get errPermissionEscalationNotAllowed =>
      'Bạn không thể phân quyền mà tài khoản của bạn chưa có.';

  @override
  String get errStaffRoleNotAllowed => 'Bạn không có quyền gán vai trò này.';

  @override
  String get errPermissionEffectConflict =>
      'Xung đột phân quyền: Cùng một quyền không thể vừa gán vừa chặn.';

  @override
  String get errUserNotFound => 'Không tìm thấy thông tin nhân viên.';

  @override
  String get errValidationError => 'Thông tin nhập chưa hợp lệ.';

  @override
  String get roleOwner => 'Chủ nhà hàng';

  @override
  String get roleManager => 'Quản lý';

  @override
  String get roleWaiter => 'Phục vụ';

  @override
  String get roleKitchen => 'Bếp';

  @override
  String get roleCashier => 'Thu ngân';

  @override
  String get roleSuperAdmin => 'Super Admin';

  @override
  String get authLoginGreeting => 'Đăng nhập để bắt đầu ca làm việc';

  @override
  String get authRegisterUnavailable => 'Chưa có trang đăng ký.';

  @override
  String authRegisterOpenFailed(String host) {
    return 'Không mở được trang đăng ký $host.';
  }

  @override
  String get authRestoreSuccess => 'Đã khôi phục tài khoản thành công.';

  @override
  String get authRestoreUnavailable =>
      'Chức năng khôi phục tài khoản chưa sẵn sàng.';

  @override
  String get authRestoreLoginFailed => 'Không thể đăng nhập sau khi khôi phục.';

  @override
  String get authEmailRequired => 'Vui lòng nhập email.';

  @override
  String get authEmailInvalid => 'Email không đúng định dạng.';

  @override
  String get authPasswordRequired => 'Vui lòng nhập mật khẩu.';

  @override
  String get authSessionExpired => 'Phiên đăng nhập đã hết hạn';

  @override
  String get authSessionChanged => 'Phiên làm việc đã thay đổi.';

  @override
  String get authEmailLabel => 'Gmail';

  @override
  String get authEmailHint => 'ten@gmail.com';

  @override
  String get authPasswordLabel => 'Mật khẩu';

  @override
  String get authPasswordHint => 'Nhập mật khẩu';

  @override
  String get authShowPassword => 'Hiện mật khẩu';

  @override
  String get authHidePassword => 'Ẩn mật khẩu';

  @override
  String get authLoggingIn => 'Đang đăng nhập…';

  @override
  String get authLoginButton => 'Đăng nhập';

  @override
  String get authNoAccountPrompt => 'Chưa có tài khoản?';

  @override
  String get authRegisterRestaurant => 'Đăng ký nhà hàng';

  @override
  String get authLoginErrorTitle => 'Không đăng nhập được';

  @override
  String authSupportCallFailed(String phone) {
    return 'Không mở được trình gọi. Hotline: $phone';
  }

  @override
  String authSupportWebFailed(String host) {
    return 'Không mở được trang $host.';
  }

  @override
  String get authSupportCallPrefix => 'Gọi ';

  @override
  String authSupportCallSemantics(String phone) {
    return 'Gọi hotline $phone';
  }

  @override
  String authSupportWebSemantics(String host) {
    return 'Mở trang web $host';
  }

  @override
  String get authSupportHintPhoneOnly => 'Cần hỗ trợ? Gọi hotline Xây POS';

  @override
  String get authSupportHintPhoneAndWeb =>
      'Cần hỗ trợ? Gọi hoặc truy cập trang Xây POS';

  @override
  String get authSplashLoadingAccess => 'Đang tải quyền truy cập...';

  @override
  String get authSplashRestoringSession => 'Đang khôi phục phiên đăng nhập...';

  @override
  String get authBootstrapErrorTitle => 'Chưa vào được ứng dụng';

  @override
  String get authBootstrapErrorMessage => 'Không thể tải phiên đăng nhập.';

  @override
  String get authDeletionTitle => 'Xóa tài khoản';

  @override
  String get authDeletionLoadingPreview =>
      'Đang kiểm tra ảnh hưởng xóa tài khoản…';

  @override
  String get authDeletionScheduledTitle => 'Đã tiếp nhận yêu cầu xóa tài khoản';

  @override
  String authDeletionScheduledRestaurantBody(String date) {
    return 'Tài khoản của bạn cùng toàn bộ nhà hàng và các tài khoản nhân viên đã bị khóa truy cập và được lên lịch xóa vĩnh viễn vào ngày $date.';
  }

  @override
  String authDeletionScheduledUserBody(String date) {
    return 'Tài khoản của bạn đã bị khóa truy cập và được lên lịch xóa vĩnh viễn vào ngày $date.';
  }

  @override
  String authDeletionScheduledRestoreHint(String date) {
    return 'Bạn vẫn có thể hủy yêu cầu và khôi phục tài khoản bằng cách đăng nhập lại trước thời điểm $date.';
  }

  @override
  String get authDeletionGoLogin => 'Về màn hình đăng nhập';

  @override
  String get authDeletionInfoHeader => 'Thông tin thời gian chờ và dữ liệu';

  @override
  String authDeletionInfoGracePeriod(int days, String date) {
    return 'Tài khoản sẽ bị khóa truy cập ngay lập tức, toàn bộ phiên đăng nhập bị thu hồi và xóa vĩnh viễn sau $days ngày (dự kiến: $date).';
  }

  @override
  String get authDeletionInfoPersonalData =>
      'Thông tin tài khoản cá nhân và quyền đăng nhập sẽ bị xóa khi hết thời hạn chờ.';

  @override
  String get authDeletionInfoAccountingData =>
      'Các chứng từ kế toán, đơn hàng và số liệu thu chi lịch sử (nếu có) sẽ được lưu giữ ở dạng ẩn danh theo quy định.';

  @override
  String authDeletionInfoRestoreNote(int days) {
    return 'Trong vòng $days ngày chờ, bạn vẫn có thể đăng nhập lại bằng email và mật khẩu để hủy yêu cầu và khôi phục tài khoản.';
  }

  @override
  String get authDeletionVerifyHeader => 'Xác thực yêu cầu';

  @override
  String get authDeletionCurrentPasswordLabel => 'Mật khẩu hiện tại *';

  @override
  String get authDeletionCurrentPasswordHint => 'Nhập mật khẩu để xác nhận';

  @override
  String get authDeletionCurrentPasswordWrong =>
      'Mật khẩu hiện tại không đúng.';

  @override
  String get authDeletionCurrentPasswordRequired =>
      'Vui lòng nhập mật khẩu hiện tại.';

  @override
  String get authDeletionPasswordMaxLength => 'Mật khẩu tối đa 200 ký tự.';

  @override
  String get authDeletionReasonMaxLength => 'Lý do tối đa 500 ký tự.';

  @override
  String get authDeletionReasonLabel => 'Lý do xóa tài khoản (không bắt buộc)';

  @override
  String get authDeletionReasonHint =>
      'Ví dụ: Ngưng kinh doanh hoặc chuyển công việc';

  @override
  String get authDeletionBack => 'Quay lại';

  @override
  String get authDeletionSubmitting => 'Đang gửi yêu cầu…';

  @override
  String get authDeletionConfirmSubmit => 'Xác nhận xóa tài khoản';

  @override
  String get authDeletionRestaurantWarningTitle =>
      'Cảnh báo: Xóa toàn bộ nhà hàng và mọi nhân viên';

  @override
  String get authDeletionRestaurantWarningBody =>
      'Bạn là chủ nhà hàng duy nhất. Hành động này sẽ xóa toàn bộ nhà hàng và tất cả tài khoản nhân viên thuộc nhà hàng.';

  @override
  String get authDeletionImpactActiveStaff =>
      'Nhân viên đang hoạt động bị ảnh hưởng';

  @override
  String get authDeletionImpactActiveSubscription =>
      'Gói dịch vụ đang hiệu lực';

  @override
  String authDeletionImpactYesWithDate(String date) {
    return 'Có (hết hạn $date)';
  }

  @override
  String get authDeletionImpactYes => 'Có';

  @override
  String get authDeletionImpactNo => 'Không';

  @override
  String get authDeletionImpactPendingPurchases =>
      'Đơn mua gói chờ thanh toán sẽ bị hủy';

  @override
  String get authDeletionImpactOpenSessions => 'Phiên bàn đang mở hiện tại';

  @override
  String get authDeletionConfirmRestaurantCheckbox =>
      'Tôi hiểu và xác nhận xóa toàn bộ nhà hàng cùng tất cả tài khoản nhân viên liên quan.';

  @override
  String get authRestoreDialogTitle => 'Tài khoản đang chờ xóa vĩnh viễn';

  @override
  String authRestoreDialogBody(String date) {
    return 'Tài khoản của bạn đang chờ xóa vĩnh viễn vào ngày $date. Bạn có muốn hủy yêu cầu xóa và khôi phục tài khoản ngay không?';
  }

  @override
  String get authRestoreDialogRestaurantNote =>
      'Việc khôi phục cũng sẽ kích hoạt lại nhà hàng và các tài khoản nhân viên liên quan.';

  @override
  String get authRestoreInProgress => 'Đang khôi phục…';

  @override
  String get authRestoreAndLogin => 'Khôi phục & Đăng nhập';

  @override
  String get accessOpenSubscribeFailed =>
      'Không mở được trang đăng ký gói. Vui lòng thử lại.';

  @override
  String get accessPackageNotActiveYet =>
      'Gói chưa hoạt động. Nếu vừa thanh toán, vui lòng đợi ít phút.';

  @override
  String get accessPackageExpiredMessage =>
      'Gói dịch vụ đã hết hạn hoặc tạm ngưng. Gia hạn để tiếp tục bán hàng.';

  @override
  String get accessStepOpenWebCaption =>
      'Mở trang Xây POS trên trình duyệt để thanh toán.';

  @override
  String get accessRenewPackage => 'Gia hạn gói';

  @override
  String get accessSubscribePackage => 'Đăng ký gói';

  @override
  String get accessStepRecheckCaption =>
      'Thanh toán xong, quay lại đây và bấm để kiểm tra gói.';

  @override
  String get accessCheckingPackage => 'Đang kiểm tra gói…';

  @override
  String get accessRecheckButton => 'Tôi đã đăng ký xong';

  @override
  String get accessNoticeNotActiveTitle => 'Chưa thấy gói hoạt động';

  @override
  String accessSignedInAs(String email) {
    return 'Đang đăng nhập: $email';
  }

  @override
  String get accessSubRequiredTitle => 'Nhà hàng chưa có gói hoạt động';

  @override
  String get accessSubRequiredOwnerMessage =>
      'Vui lòng chọn hoặc mua gói để tiếp tục.';

  @override
  String get accessSubRequiredStoreOwnerMessage =>
      'Nhà hàng hiện chưa có gói dịch vụ hoạt động. Vui lòng liên hệ bộ phận hỗ trợ Xây POS để được hỗ trợ.';

  @override
  String get accessSubRequiredStaffMessage =>
      'Nhà hàng chưa có gói hoạt động. Vui lòng liên hệ chủ nhà hàng.';

  @override
  String get accessSubUnavailableTitle => 'Gói dịch vụ chưa hoạt động';

  @override
  String get accessSubUnavailableMessage =>
      'Vui lòng liên hệ chủ nhà hàng hoặc quản lý.';

  @override
  String get accessFeatureUnavailableTitle => 'Tính năng chưa khả dụng';

  @override
  String get accessFeatureUnavailableMessage =>
      'Gói hiện tại không hỗ trợ chức năng này.';

  @override
  String get accessNoFeatureTitle => 'Không có chức năng khả dụng';

  @override
  String get accessNoFeatureMessage =>
      'Tài khoản chưa được cấp quyền truy cập chức năng.';

  @override
  String get accessCashierWebOnlyTitle => 'Dùng trên bản web';

  @override
  String get accessCashierWebOnlyMessage =>
      'Tài khoản thu ngân hiện dùng trên hệ thống web dành cho thu ngân.';

  @override
  String get accessAdminWebOnlyTitle => 'Quản trị hệ thống';

  @override
  String get accessAdminWebOnlyMessage =>
      'Tài khoản quản trị hệ thống dùng trên trang quản trị web.';

  @override
  String get accessUnsupportedRoleTitle => 'Vai trò chưa được hỗ trợ';

  @override
  String get accessUnsupportedRoleMessage =>
      'Ứng dụng chưa hỗ trợ vai trò của tài khoản này.';

  @override
  String get settingsRestaurantSection => 'Nhà hàng';

  @override
  String get settingsQrOrderingSection => 'Gọi món qua QR';

  @override
  String get settingsAccountSection => 'Tài khoản';

  @override
  String get settingsMyAccountTitle => 'Tài khoản của tôi';

  @override
  String get settingsLoading => 'Đang tải…';

  @override
  String get settingsRestaurantInfoTitle => 'Thông tin nhà hàng';

  @override
  String get settingsRestaurantLoadFailed =>
      'Không tải được thông tin nhà hàng. Chạm để thử lại.';

  @override
  String get settingsTransferAccountTitle => 'Tài khoản nhận chuyển khoản';

  @override
  String get settingsTransferAccountLoadFailed =>
      'Không tải được tài khoản. Chạm để thử lại.';

  @override
  String get settingsTransferAccountNotConfigured => 'Chưa cài tài khoản';

  @override
  String get settingsPackageTitle => 'Gói dịch vụ';

  @override
  String get settingsPackageLoadFailed =>
      'Không tải được gói dịch vụ. Chạm để thử lại.';

  @override
  String get settingsPackageExpiredLower => 'đã hết hạn';

  @override
  String settingsPackageDaysLeftLower(int days) {
    return 'còn $days ngày';
  }

  @override
  String settingsPackageExpiresOn(String date) {
    return ' (hết hạn $date)';
  }

  @override
  String get settingsMenuLinkTitle => 'QR menu mang đi';

  @override
  String get settingsMenuLinkLoadFailed =>
      'Không tải được link menu. Chạm để thử lại.';

  @override
  String get settingsMenuLinkNotCreated => 'Chưa tạo link menu';

  @override
  String get settingsMenuLinkSummary => 'Thẻ in, mã QR, chia sẻ';

  @override
  String get settingsRestaurantSaved => 'Đã lưu thông tin nhà hàng.';

  @override
  String get settingsRestaurantEditTooltip => 'Sửa thông tin nhà hàng';

  @override
  String get settingsRestaurantName => 'Tên nhà hàng';

  @override
  String get settingsRestaurantCode => 'Mã nhà hàng';

  @override
  String get settingsRestaurantLegalName => 'Tên pháp lý';

  @override
  String get settingsRestaurantLegalNameOptional =>
      'Tên pháp lý (không bắt buộc)';

  @override
  String get settingsRestaurantPhone => 'Số điện thoại';

  @override
  String get settingsRestaurantAddress => 'Địa chỉ';

  @override
  String get settingsRestaurantTimezone => 'Múi giờ';

  @override
  String get settingsRestaurantCurrency => 'Tiền tệ';

  @override
  String get settingsRestaurantStatus => 'Trạng thái';

  @override
  String get settingsStatusActive => 'Đang hoạt động';

  @override
  String get settingsStatusSuspended => 'Tạm ngừng';

  @override
  String get settingsStatusInactive => 'Ngừng hoạt động';

  @override
  String get settingsStatusNotActive => 'Chưa hoạt động';

  @override
  String get settingsRestaurantNameMinLength => 'Tên cần ít nhất 2 ký tự.';

  @override
  String get settingsQrTableChannelLower => 'gọi món tại bàn';

  @override
  String get settingsQrTakeawayChannelLower => 'gọi món mang đi';

  @override
  String get settingsQrTableTitle => 'Gọi món tại bàn';

  @override
  String get settingsQrTakeawayTitle => 'Gọi món mang đi';

  @override
  String settingsQrDisableTitle(String channel) {
    return 'Tắt $channel?';
  }

  @override
  String get settingsQrDisableMessage =>
      'Các yêu cầu QR đang chờ của kênh này sẽ bị huỷ.';

  @override
  String get settingsQrDisableAction => 'Tắt';

  @override
  String settingsQrEnabledToast(String channel) {
    return 'Đã bật $channel qua QR.';
  }

  @override
  String settingsQrDisabledToast(String channel) {
    return 'Đã tắt $channel qua QR.';
  }

  @override
  String settingsQrFeatureMissing(String feature) {
    return 'Gói dịch vụ hiện tại chưa có tính năng $feature.';
  }

  @override
  String get settingsQrEnabledSubtitle =>
      'Khách quét QR để gửi yêu cầu gọi món.';

  @override
  String get settingsQrDisabledSubtitle =>
      'Đang tắt: khách vẫn xem được menu nhưng không gọi món được.';

  @override
  String get settingsViewOnlyHint => 'Bạn chỉ có quyền xem cài đặt này.';

  @override
  String get settingsMenuLinkCreated => 'Đã tạo link menu.';

  @override
  String get settingsMenuLinkRotateTitle => 'Đổi link menu?';

  @override
  String get settingsMenuLinkRotateMessage =>
      'Link và mã QR cũ sẽ ngừng hoạt động. Các thẻ đã in theo mã cũ sẽ không quét được nữa và cần in lại.';

  @override
  String get settingsMenuLinkRotateAction => 'Đổi link';

  @override
  String get settingsMenuLinkRotated => 'Đã đổi link menu. Hãy in lại thẻ QR.';

  @override
  String get settingsMenuLinkRotateTooltip => 'Đổi link menu';

  @override
  String get settingsMenuLinkEmptyBody =>
      'Chưa tạo link menu cho khách mang đi. Tạo link để in thẻ QR đặt ở quầy, khách quét mã để xem menu và đặt món mang đi.';

  @override
  String get settingsMenuLinkCreateAction => 'Tạo link menu';

  @override
  String get settingsTransferSaved => 'Đã lưu tài khoản nhận chuyển khoản.';

  @override
  String get settingsTransferRemoveTitle => 'Gỡ tài khoản nhận chuyển khoản?';

  @override
  String get settingsTransferRemoveMessage =>
      'Khi khách chọn chuyển khoản sẽ không còn hiện mã QR cho đến khi bạn thêm tài khoản mới. Các khoản đã thu không bị ảnh hưởng.';

  @override
  String get settingsTransferRemoveAction => 'Gỡ tài khoản';

  @override
  String get settingsTransferRemoved => 'Đã gỡ tài khoản nhận chuyển khoản.';

  @override
  String get settingsTransferEditTooltip => 'Sửa tài khoản nhận chuyển khoản';

  @override
  String get settingsTransferEmptyEditable =>
      'Chưa có tài khoản nhận chuyển khoản. Thêm tài khoản để hiện mã VietQR có sẵn số tiền khi khách chọn chuyển khoản.';

  @override
  String get settingsTransferEmptyReadOnly =>
      'Nhà hàng chưa cài tài khoản nhận chuyển khoản.';

  @override
  String get settingsTransferAddAction => 'Thêm tài khoản';

  @override
  String get settingsTransferAddTitle => 'Thêm tài khoản nhận chuyển khoản';

  @override
  String get settingsTransferEditTitle => 'Sửa tài khoản nhận chuyển khoản';

  @override
  String get settingsTransferDialogSubtitle =>
      'Khách quét mã VietQR sẽ chuyển tiền vào tài khoản này.';

  @override
  String get settingsTransferBankLabel => 'Ngân hàng';

  @override
  String get settingsTransferAccountNumberLabel => 'Số tài khoản';

  @override
  String get settingsTransferAccountHolderLabel => 'Chủ tài khoản';

  @override
  String get settingsTransferAccountHolderFieldLabel => 'Tên chủ tài khoản';

  @override
  String settingsTransferNormalizedHelper(String name) {
    return 'Sẽ lưu là: $name';
  }

  @override
  String get settingsTransferAccountHolderHint =>
      'Viết như trên thẻ ngân hàng, ví dụ NGUYEN VAN A.';

  @override
  String get settingsTransferUpdatedLabel => 'Cập nhật';

  @override
  String get settingsTransferBankRequired => 'Hãy chọn ngân hàng.';

  @override
  String get settingsTransferAccountNumberRequired => 'Nhập số tài khoản.';

  @override
  String settingsTransferAccountNumberMaxLength(int max) {
    return 'Số tài khoản tối đa $max ký tự.';
  }

  @override
  String get settingsTransferAccountNumberInvalid =>
      'Số tài khoản chỉ gồm chữ số và chữ cái.';

  @override
  String get settingsTransferAccountNameRequired => 'Nhập tên chủ tài khoản.';

  @override
  String settingsTransferAccountNameMaxLength(int max) {
    return 'Tên chủ tài khoản tối đa $max ký tự.';
  }

  @override
  String get settingsTransferAccountNameInvalid =>
      'Tên chủ tài khoản chỉ gồm chữ cái, chữ số và khoảng trắng.';

  @override
  String get settingsBankPickerTitle => 'Chọn ngân hàng';

  @override
  String get settingsBankPickerSearchHint => 'Tìm theo tên hoặc mã BIN';

  @override
  String get settingsBankPickerEmpty => 'Không tìm thấy ngân hàng phù hợp.';

  @override
  String get settingsPackageStartLabel => 'Bắt đầu';

  @override
  String get settingsPackageEndLabel => 'Hết hạn';

  @override
  String get settingsPackageMaxStaffLabel => 'Số nhân viên tối đa';

  @override
  String get settingsPackageUnlimited => 'Không giới hạn';

  @override
  String settingsPackageFeaturesTitle(int count) {
    return 'Tính năng trong gói ($count)';
  }

  @override
  String get settingsPackageContactHint =>
      'Liên hệ quản trị viên Xây POS để thay đổi hoặc gia hạn gói.';

  @override
  String get settingsPackageExpired => 'Đã hết hạn';

  @override
  String settingsPackageDaysCount(int days) {
    return '$days ngày';
  }

  @override
  String get settingsPackageRemaining => 'còn lại';

  @override
  String get settingsAccountFullName => 'Họ tên';

  @override
  String get settingsAccountEmail => 'Email';

  @override
  String get settingsAccountRole => 'Vai trò';

  @override
  String get settingsAccountDeleteSubtitle =>
      'Yêu cầu xóa vĩnh viễn sau 30 ngày chờ';

  @override
  String get pkgFeatureMenuManagement => 'Quản lý thực đơn';

  @override
  String get pkgFeaturePosQuickOrder => 'Gọi món nhanh';

  @override
  String get pkgFeatureOrderManagement => 'Quản lý đơn hàng';

  @override
  String get pkgFeaturePaymentManagement => 'Thanh toán';

  @override
  String get pkgFeatureDailyRevenue => 'Doanh thu ngày';

  @override
  String get pkgFeatureDetailReport => 'Báo cáo chi tiết';

  @override
  String get pkgFeatureQrMenuView => 'Thực đơn QR';

  @override
  String get pkgFeatureQrStaticOrder => 'Gọi món qua QR chung';

  @override
  String get pkgFeatureQrTableOrder => 'Gọi món qua QR tại bàn';

  @override
  String get pkgFeatureReceiptPrint => 'In hóa đơn';

  @override
  String get pkgFeatureReceiptReprint => 'In lại hóa đơn';

  @override
  String get pkgFeatureTableManagement => 'Quản lý bàn';

  @override
  String get pkgFeatureStaffManagement => 'Quản lý nhân viên';

  @override
  String get pkgFeatureStaffPermission => 'Phân quyền nhân viên';

  @override
  String get pkgFeatureKitchenDisplay => 'Màn hình bếp';

  @override
  String get pkgFeatureKitchenTicketPrint => 'In phiếu bếp';

  @override
  String get pkgFeatureKitchenTicketReprint => 'In lại phiếu bếp';

  @override
  String get pkgFeatureInventoryManagement => 'Quản lý kho';

  @override
  String get pkgFeatureRecipeManagement => 'Công thức món';

  @override
  String get pkgFeatureLowStockAlert => 'Cảnh báo tồn thấp';

  @override
  String get pkgFeatureStockAudit => 'Kiểm kê';

  @override
  String get pkgFeatureAdvancedAnalytics => 'Phân tích nâng cao';

  @override
  String get pkgFeatureAiDemandForecast => 'Dự báo nhu cầu (AI)';

  @override
  String get pkgFeatureAiMenuRecommendation => 'Gợi ý thực đơn (AI)';

  @override
  String get orderLabelServiceDineIn => 'Tại bàn';

  @override
  String get orderLabelServiceTakeaway => 'Mang đi';

  @override
  String get orderLabelStatusOpen => 'Chưa xác nhận';

  @override
  String get orderLabelStatusConfirmed => 'Đã xác nhận';

  @override
  String get orderLabelStatusPreparing => 'Đang chế biến';

  @override
  String get orderLabelStatusReady => 'Sẵn sàng';

  @override
  String get orderLabelStatusServed => 'Đã phục vụ';

  @override
  String get orderLabelStatusCompleted => 'Hoàn tất';

  @override
  String get orderLabelStatusCancelled => 'Đã hủy';

  @override
  String get orderLabelItemPending => 'Chờ xử lý';

  @override
  String get orderLabelItemCooking => 'Đang chế biến';

  @override
  String get orderLabelItemReady => 'Sẵn sàng';

  @override
  String get orderLabelItemServed => 'Đã phục vụ';

  @override
  String get orderLabelItemCancelled => 'Đã hủy';

  @override
  String get orderLabelPayUnpaid => 'Chưa thanh toán';

  @override
  String get orderLabelPayPartiallyPaid => 'Thanh toán một phần';

  @override
  String get orderLabelPayPaid => 'Đã thanh toán';

  @override
  String get orderLabelPayPartiallyRefunded => 'Hoàn một phần';

  @override
  String get orderLabelPayRefunded => 'Đã hoàn tiền';

  @override
  String get orderLabelMethodCash => 'Tiền mặt';

  @override
  String get orderLabelMethodTransfer => 'Chuyển khoản';

  @override
  String get orderLabelActionStartCooking => 'Bắt đầu chế biến';

  @override
  String get orderLabelActionMarkReady => 'Đã chế biến xong';

  @override
  String get orderLabelActionMarkServed => 'Đã phục vụ';

  @override
  String get tableErrSelectActiveArea => 'Chọn khu vực đang hoạt động.';

  @override
  String get tableErrScopeChanged =>
      'Phiên làm việc hoặc quyền quản lý bàn đã thay đổi.';

  @override
  String get tableErrOccupied =>
      'Bàn đang có khách, không thể thực hiện thao tác này.';

  @override
  String get tableErrTerminalSession => 'Chỉ phiên đang mở mới được thay đổi.';

  @override
  String get tableErrVersionMismatch =>
      'Version không khớp bản đang sửa. Hãy tải lại dữ liệu.';

  @override
  String get tableErrCheckInput => 'Vui lòng kiểm tra thông tin đã nhập.';

  @override
  String get tableErrBusy => 'Thao tác đang xử lý. Vui lòng chờ.';

  @override
  String get tableErrNetworkUncertain =>
      'Chưa xác định thao tác đã được lưu hay chưa. Hãy tải lại xác minh trước khi gửi lại.';

  @override
  String get tableErrInvalidFilter =>
      'Bộ lọc không hợp lệ; từ khóa tối đa 100 ký tự.';

  @override
  String get tableErrUnexpectedSession =>
      'Máy chủ trả về phiên bàn không đúng yêu cầu.';

  @override
  String get tableErrInvalidIdempotencyKey =>
      'Key phải không trống và tối đa 100 ký tự.';

  @override
  String get tableErrTransferBusy =>
      'Phiên này đang có thao tác chuyển bàn khác.';

  @override
  String get tableErrTransferResultMismatch =>
      'Kết quả chuyển bàn không đúng phiên yêu cầu.';

  @override
  String get tableSaveChanges => 'Lưu thay đổi';

  @override
  String get tableReloadData => 'Tải lại dữ liệu';

  @override
  String get tableDraftReloadTitle => 'Thay thế bản đang sửa?';

  @override
  String get tableDraftReloadMessage =>
      'Tải lại sẽ thay nội dung bạn đang sửa bằng dữ liệu mới nhất từ máy chủ.';

  @override
  String get tableKeepDraft => 'Giữ bản nháp';

  @override
  String get tableReplaceDraft => 'Thay thế bản nháp';

  @override
  String tableAssignAreaTitle(String code) {
    return 'Gán khu vực • $code';
  }

  @override
  String get tableNoArea => 'Không thuộc khu vực';

  @override
  String get tableInactiveSuffix => ' (ngừng hoạt động)';

  @override
  String get tableCannotChangeAreaOccupied =>
      'Không thể đổi khu vực khi bàn đang có khách.';

  @override
  String get tablePickOrClearArea => 'Chọn hoặc bỏ gán khu vực';

  @override
  String get tableAddArea => 'Thêm khu vực';

  @override
  String get tableEditArea => 'Sửa khu vực';

  @override
  String get tableAreaName => 'Tên khu vực';

  @override
  String get tableDescription => 'Mô tả';

  @override
  String get tableDisplayOrder => 'Thứ tự hiển thị';

  @override
  String get tablePickAreaTitle => 'Chọn khu vực';

  @override
  String get tableSearchAreaHint => 'Tìm khu vực';

  @override
  String get tableAllAreas => 'Tất cả khu vực';

  @override
  String get tableNoMatchingArea => 'Không có khu vực phù hợp.';

  @override
  String get tablePrevPage => 'Trang trước';

  @override
  String get tableNextPage => 'Trang sau';

  @override
  String tablePageSummary(int page, int pages, int total) {
    return 'Trang $page/$pages • $total kết quả';
  }

  @override
  String get tableCheckCreationTitle => 'Kiểm tra kết quả tạo';

  @override
  String get tableCheckCreationSubmit => 'Đã kiểm tra, cho phép gửi lại';

  @override
  String get tableCheckCreationBody =>
      'Nếu mục vừa tạo đã có trong danh sách, hãy đóng form để tránh tạo trùng. Chỉ gửi lại sau khi bạn đã kiểm tra kết quả dưới đây.';

  @override
  String get tableCheckCreationEmpty =>
      'Chưa tìm thấy kết quả phù hợp trên máy chủ.';

  @override
  String get tableCancelWrongSessionTitle => 'Hủy phiên mở nhầm';

  @override
  String get tableOpenSessionTitle => 'Mở phiên phục vụ';

  @override
  String get tableEditSessionTitle => 'Sửa phiên phục vụ';

  @override
  String get tableConfirmCancelSession => 'Xác nhận hủy phiên';

  @override
  String tableTableWithCode(String code) {
    return 'Bàn $code';
  }

  @override
  String get tableActionNotAllowedState =>
      'Trạng thái hiện tại không cho phép thao tác này.';

  @override
  String get tableCancelWrongSessionNote =>
      'Chỉ hủy phiên đã mở nhầm. Đây không phải thao tác thanh toán hay đóng bàn sau thanh toán.';

  @override
  String get tableCancelReasonLabel => 'Lý do hủy';

  @override
  String get tableGuestCountLabel => 'Số khách';

  @override
  String get tableGuestCountHelper => 'Có thể lớn hơn sức chứa của bàn.';

  @override
  String get tableNoteLabel => 'Ghi chú';

  @override
  String get tableAddTable => 'Thêm bàn';

  @override
  String get tableEditTableTitle => 'Sửa thông tin bàn';

  @override
  String get tableOccupiedEditHint =>
      'Bàn đang có khách: chỉ sửa tên và thứ tự hiển thị.';

  @override
  String get tableCodeLabel => 'Mã bàn';

  @override
  String get tableNameLabel => 'Tên bàn';

  @override
  String get tableCapacityLabel => 'Sức chứa';

  @override
  String get tableAreaLabel => 'Khu vực';

  @override
  String get tableAreaAndStatusSeparateHint =>
      'Gán khu vực và đổi trạng thái là các thao tác riêng.';

  @override
  String get tableUnassignedArea => 'Chưa gán khu vực';

  @override
  String get tableChoose => 'Chọn';

  @override
  String get tableConfigStatusLabel => 'Trạng thái cấu hình';

  @override
  String get tableStatusActiveShort => 'Hoạt động';

  @override
  String get tableDetailTitle => 'Chi tiết bàn';

  @override
  String tableCodePrefix(String code) {
    return 'Mã bàn $code';
  }

  @override
  String tableCapacityPeople(int count) {
    return '$count người';
  }

  @override
  String get tableCreatedLabel => 'Tạo';

  @override
  String get tableCurrentSessionHeading => 'Phiên hiện tại';

  @override
  String get tableNoOpenSession => 'Bàn chưa có phiên đang mở.';

  @override
  String get tableViewSessionHistory => 'Xem lịch sử phiên';

  @override
  String get tableOccupied => 'Có khách';

  @override
  String tableOccupiedWithGuests(int count) {
    return 'Có khách · $count người';
  }

  @override
  String get tableEmpty => 'Trống';

  @override
  String get tableTransfer => 'Chuyển bàn';

  @override
  String get tableTransferHistory => 'Lịch sử chuyển bàn';

  @override
  String get tableMergeTitle => 'Ghép / tách bàn';

  @override
  String get tableMergeAddButton => 'Ghép thêm bàn';

  @override
  String get tableMergeDetachButton => 'Tách bàn';

  @override
  String get tableMergePrimaryBadge => 'Bàn chính';

  @override
  String get tableMergeSecondaryBadge => 'Ghép chung';

  @override
  String tableMergeMergedWith(String label) {
    return 'Ghép: $label';
  }

  @override
  String tableMergeCurrentTables(int count) {
    return 'Bàn trong phiên ($count/10)';
  }

  @override
  String get tableMergeSelectFreeTables => 'Chọn bàn trống để ghép thêm';

  @override
  String get tableMergeNoFreeTables => 'Không còn bàn trống khả dụng để ghép.';

  @override
  String get tableMergeMaxReached => 'Phiên đã đạt tối đa 10 bàn.';

  @override
  String tableMergeDetachConfirmTitle(String code) {
    return 'Tách bàn $code khỏi phiên?';
  }

  @override
  String get tableMergeDetachPrimaryNote =>
      'Đây là bàn chính. Khi tách, bàn phụ kế tiếp sẽ tự động trở thành bàn chính mới.';

  @override
  String get tableMergeDetachReasonLabel => 'Lý do tách bàn (tùy chọn)';

  @override
  String tableMergeAttachSuccess(String label) {
    return 'Đã ghép bàn: $label';
  }

  @override
  String tableMergeDetachSuccess(String label) {
    return 'Đã tách bàn. Phiên hiện tại: $label';
  }

  @override
  String get tableOpenExtraTablesLabel => 'Ghép thêm bàn trống (tùy chọn)';

  @override
  String tableOpenPrimaryHint(String code) {
    return 'Bàn $code sẽ là bàn chính (tối đa 10 bàn/phiên).';
  }

  @override
  String get tableSessionDetail => 'Chi tiết phiên';

  @override
  String get tableEditSession => 'Sửa phiên';

  @override
  String get tableCancelMistakenOpen => 'Hủy mở nhầm';

  @override
  String get tableSessionServing => 'Đang phục vụ';

  @override
  String get tableSessionClosed => 'Đã đóng';

  @override
  String tableGuestsCount(int count) {
    return '$count khách';
  }

  @override
  String tableOpenedAt(String date) {
    return 'Mở: $date';
  }

  @override
  String tableNotePrefix(String note) {
    return 'Ghi chú: $note';
  }

  @override
  String tableClosedAt(String date) {
    return 'Kết thúc: $date';
  }

  @override
  String tableCancelReasonPrefix(String reason) {
    return 'Lý do hủy: $reason';
  }

  @override
  String get tableSessionHistoryTitle => 'Lịch sử phiên phục vụ';

  @override
  String get tableSessionStatusLabel => 'Trạng thái phiên';

  @override
  String get tableAll => 'Tất cả';

  @override
  String get tableFilterOpenDate => 'Lọc ngày mở';

  @override
  String get tableClearDateFilter => 'Bỏ lọc ngày';

  @override
  String get tableNewestFirst => 'Mới nhất trước';

  @override
  String get tableOldestFirst => 'Cũ nhất trước';

  @override
  String get tableReloadHistory => 'Tải lại lịch sử';

  @override
  String get tableNoMatchingSession => 'Chưa có phiên phù hợp.';

  @override
  String get tableQrManageTitle => 'Quản lý QR bàn';

  @override
  String get tableQrInstruction =>
      'In thẻ và đặt lên bàn. Khách quét mã để xem menu và gọi món tại bàn này.';

  @override
  String get tableQrTechnicalDetails => 'Chi tiết kỹ thuật';

  @override
  String get tableQrTokenLabel => 'Mã QR của bàn';

  @override
  String get tableQrPathLabel => 'Đường dẫn QR';

  @override
  String tableQrVersion(int version) {
    return 'Phiên bản mã QR: $version';
  }

  @override
  String get tableQrRotateWarningShort =>
      'Đổi mã sẽ làm thẻ đã in theo mã cũ không quét được nữa.';

  @override
  String get tableQrRotateTitle => 'Đổi mã QR?';

  @override
  String get tableQrRotateConfirmBody =>
      'Mã QR cũ sẽ ngừng hoạt động. Các thẻ đã in theo mã cũ sẽ không quét được nữa và cần in lại.';

  @override
  String get tableQrRotateButton => 'Đổi mã QR';

  @override
  String get tableDeleteConfirmTitle => 'Xóa bàn?';

  @override
  String tableDeleteConfirmBody(String code, String name) {
    return 'Xóa $code • $name? Mã bàn vẫn được giữ sau khi xóa. Lịch sử phiên vẫn có thể xem.';
  }

  @override
  String get tableDisableTitle => 'Tắt bàn?';

  @override
  String get tableEnableTitle => 'Bật bàn?';

  @override
  String tableToggleStatusBody(String code, String status) {
    return 'Đổi $code sang $status?';
  }

  @override
  String get tableStatusInactiveLower => 'ngừng hoạt động';

  @override
  String get tableStatusActiveLower => 'hoạt động';

  @override
  String get tableNoDescription => 'Chưa có mô tả';

  @override
  String get tableDeleteAreaTitle => 'Xóa khu vực?';

  @override
  String tableDeleteAreaBody(String name) {
    return 'Xóa $name? Khu vực phải không còn bàn, kể cả bàn ngừng hoạt động.';
  }

  @override
  String get tableDisableAreaTitle => 'Tắt khu vực?';

  @override
  String get tableEnableAreaTitle => 'Bật khu vực?';

  @override
  String tableDisableAreaBody(String name) {
    return 'Tắt $name? Không thể tắt khi khu vực có phiên đang phục vụ.';
  }

  @override
  String tableEnableAreaBody(String name) {
    return 'Bật $name? Không thể tắt khi khu vực có phiên đang phục vụ.';
  }

  @override
  String tableActionsFor(String name) {
    return 'Thao tác cho $name';
  }

  @override
  String get tableOccupiedActionDisabled =>
      'Không đổi được khi bàn đang có khách';

  @override
  String get tableSectionServing => 'Phục vụ';

  @override
  String get tableSessionHistoryShort => 'Lịch sử phiên';

  @override
  String get tableSectionConfig => 'Cấu hình';

  @override
  String get tableEditInfo => 'Sửa thông tin';

  @override
  String get tableAssignOrClearArea => 'Gán / bỏ khu vực';

  @override
  String get tableManageQrShort => 'Quản lý QR';

  @override
  String get tableDisableAction => 'Tắt bàn';

  @override
  String get tableEnableAction => 'Bật bàn';

  @override
  String get tableDeleteAction => 'Xóa bàn';

  @override
  String tableTransferReplayed(String code, String name) {
    return 'Đã đối chiếu yêu cầu. Phiên hiện ở $code • $name.';
  }

  @override
  String tableTransferSuccess(String code, String name) {
    return 'Đã chuyển phiên đến $code • $name.';
  }

  @override
  String get tableTransferRetryPrevious => 'Thử lại yêu cầu cũ';

  @override
  String get tableTransferConfirm => 'Xác nhận chuyển bàn';

  @override
  String get tableTransferUncertainNotice =>
      'Chưa xác định lần chuyển trước đã thành công hay chưa. Bàn đích, version và lý do đã được khóa. Hãy thử lại đúng yêu cầu cũ.';

  @override
  String get tableTransferConflictingMutationNotice =>
      'Phiên đang có thao tác tạo, sửa hoặc gọi thêm món. Hãy hoàn tất thao tác đó trước khi chuyển bàn.';

  @override
  String tableTransferCurrentTable(String code, String name) {
    return 'Bàn hiện tại: $code • $name';
  }

  @override
  String get tableTransferOpenOnlyNotice =>
      'Chỉ phiên đang phục vụ mới có thể chuyển bàn.';

  @override
  String get tableTransferSearchEmpty => 'Tìm bàn trống';

  @override
  String get tableTransferSearchHelper => 'Tìm theo mã hoặc tên bàn.';

  @override
  String get tableTransferChangeArea => 'Đổi khu vực';

  @override
  String get tableClearFilterShort => 'Bỏ lọc';

  @override
  String get tableTransferNoAvailableTables =>
      'Hiện không có bàn trống phù hợp.';

  @override
  String get tableTransferNoMatchingFilter =>
      'Không có kết quả phù hợp với bộ lọc.';

  @override
  String tableTransferSelected(String code, String name) {
    return 'Đã chọn: $code • $name';
  }

  @override
  String get tableTransferReasonLabel => 'Lý do chuyển (không bắt buộc)';

  @override
  String get tableTransferHistoryEmpty =>
      'Phiên này chưa có lịch sử chuyển bàn.';

  @override
  String tableTransferActor(String actor) {
    return 'Người chuyển: $actor';
  }

  @override
  String tableTransferReasonPrefix(String reason) {
    return 'Lý do: $reason';
  }

  @override
  String get tableNoViewPermission => 'Bạn không có quyền xem bàn.';

  @override
  String get tableTabTables => 'Bàn';

  @override
  String get tableTabAreas => 'Khu vực';

  @override
  String get tableSearchHint => 'Tìm mã hoặc tên bàn';

  @override
  String get tableFilterTitle => 'Bộ lọc bàn';

  @override
  String get tableServiceStatusLabel => 'Tình trạng phục vụ';

  @override
  String get tableStatusFilterLabel => 'Trạng thái bàn';

  @override
  String get tableSortByLabel => 'Sắp xếp theo';

  @override
  String get tableSortDisplayOrder => 'Thứ tự';

  @override
  String get tableSortCreatedAt => 'Ngày tạo';

  @override
  String get tableSortDirectionAsc => 'Tăng dần';

  @override
  String get tableSortDirectionDesc => 'Giảm dần';

  @override
  String get tableEmptyFilter => 'Không có bàn phù hợp bộ lọc.';

  @override
  String tableEmptySearch(String query) {
    return 'Không có bàn khớp “$query”.';
  }

  @override
  String get tableEmptySearchHint => 'Thử mã hoặc tên khác, hoặc xóa bộ lọc.';

  @override
  String get tableClearSearchAndFilter => 'Xóa tìm kiếm và bộ lọc';

  @override
  String get tableEmptyList => 'Chưa có bàn nào.';

  @override
  String get tableEmptyListHint =>
      'Thêm bàn để nhân viên chọn bàn khi gọi món và khách quét QR tại bàn.';

  @override
  String tableFooterAllShown(int count) {
    return 'Đã hiển thị tất cả $count bàn';
  }

  @override
  String tableCardCapacity(int count) {
    return 'Sức chứa $count người';
  }

  @override
  String get tableAreaFilterTitle => 'Bộ lọc khu vực';

  @override
  String get tableAreaEmptyFilter => 'Không có khu vực phù hợp bộ lọc.';

  @override
  String tableAreaEmptySearch(String query) {
    return 'Không có khu vực khớp “$query”.';
  }

  @override
  String get tableAreaEmptySearchHint => 'Thử tên khác, hoặc xóa bộ lọc.';

  @override
  String get tableAreaEmptyList => 'Chưa có khu vực nào.';

  @override
  String get tableAreaEmptyListHint => 'Chia bàn theo tầng hoặc khu để dễ tìm.';

  @override
  String tableAreaFooterAllShown(int count) {
    return 'Đã hiển thị tất cả $count khu vực';
  }

  @override
  String tableAreaDisplayOrderPrefix(int order) {
    return 'Thứ tự hiển thị: $order';
  }

  @override
  String get tableDetailShort => 'Chi tiết';

  @override
  String get tableDisableAreaAction => 'Tắt khu vực';

  @override
  String get tableEnableAreaAction => 'Bật khu vực';

  @override
  String get tableDeleteShort => 'Xóa';

  @override
  String get kitchenErrAccessChanged =>
      'Phiên làm việc hoặc quyền bếp đã thay đổi.';

  @override
  String get kitchenErrBusy =>
      'Đơn đang có thao tác cần xử lý. Vui lòng hoàn tất hoặc kiểm tra lại.';

  @override
  String get kitchenErrInvalidPage =>
      'Hàng đợi bếp trả về trang hoặc trạng thái không hợp lệ.';

  @override
  String get kitchenErrOrderNotReady =>
      'Đơn vẫn còn món cần xử lý; hãy xem lại đơn.';

  @override
  String get kitchenConfirmReadyOrderTitle => 'Ready cả đơn?';

  @override
  String get kitchenConfirmReadyItemTitle => 'Xác nhận món đã xong?';

  @override
  String get kitchenConfirmReadyOrderBody =>
      'Tất cả món chưa xong của đơn sẽ chuyển sang Đã xong cùng lúc.';

  @override
  String kitchenConfirmReadyItemBody(
    String quantity,
    String unit,
    String name,
  ) {
    return '$quantity $unit · $name\nXác nhận hoàn thành toàn bộ số lượng của dòng này.';
  }

  @override
  String get kitchenNotStartedSuffix => ' (chưa bắt đầu nấu)';

  @override
  String get kitchenConfirmChangedNotice =>
      'Dữ liệu hoặc quyền thao tác đã thay đổi. Hãy quay lại để kiểm tra.';

  @override
  String get kitchenConfirmReadyOrderAction => 'Xác nhận Ready cả đơn';

  @override
  String get kitchenConfirmReadyItemAction => 'Xác nhận đã xong';

  @override
  String get kitchenStatusPending => 'Chờ nấu';

  @override
  String get kitchenStatusCooking => 'Đang nấu';

  @override
  String kitchenOrderedAt(String time) {
    return '· đặt $time';
  }

  @override
  String get kitchenReadyToServe => 'Sẵn sàng phục vụ';

  @override
  String get kitchenSending => 'Đang gửi…';

  @override
  String get kitchenStartCooking => 'Bắt đầu nấu';

  @override
  String get kitchenMarkDone => 'Đã xong';

  @override
  String kitchenProgressItems(int ready, int total) {
    return '$ready/$total món đã xong';
  }

  @override
  String get kitchenIncompleteSuffix => ' · Chưa đủ dữ liệu';

  @override
  String get kitchenOrderServed => 'Đơn đã được phục vụ';

  @override
  String get kitchenWaitingToServe => 'Chờ phục vụ';

  @override
  String get kitchenReadyWholeOrder => 'Sẵn sàng cả đơn';

  @override
  String get kitchenDelivered => 'Đã giao';

  @override
  String kitchenServingHeader(int dishes, int orders) {
    return 'Chờ phục vụ · $dishes món, $orders đơn';
  }

  @override
  String kitchenWaitedPrefix(String elapsed) {
    return 'Chờ $elapsed';
  }

  @override
  String get kitchenSummaryTitle => 'Tổng hợp món cần nấu';

  @override
  String get kitchenSummaryEmpty => 'Không có món chờ nấu hoặc đang nấu.';

  @override
  String kitchenToastOrderReady(String code) {
    return 'Đơn $code đã sẵn sàng.';
  }

  @override
  String kitchenToastItemServed(String name) {
    return 'Đã giao $name.';
  }

  @override
  String get kitchenToastItemUpdated => 'Đã cập nhật trạng thái món.';

  @override
  String kitchenToastOrderServed(String where) {
    return 'Đã giao món cho $where.';
  }

  @override
  String get kitchenNoPermission =>
      'Bạn chưa có quyền xem màn hình bếp, hoặc gói đang dùng chưa có tính năng này. Liên hệ người quản lý để được hỗ trợ.';

  @override
  String kitchenNewItemsToast(int count) {
    return 'Có $count món mới vào bếp.';
  }

  @override
  String get kitchenFilterTodo => 'Cần làm';

  @override
  String get kitchenSearchHint => 'Tìm món, mã đơn, tên bàn…';

  @override
  String get kitchenSearchTooltip => 'Tìm món, mã đơn, tên bàn';

  @override
  String get kitchenCloseSearch => 'Đóng tìm kiếm';

  @override
  String kitchenSoundStatus(String state) {
    return 'Âm báo: $state';
  }

  @override
  String get kitchenOn => 'Bật';

  @override
  String get kitchenOff => 'Tắt';

  @override
  String get kitchenReloadQueueTooltip => 'Tải lại hàng đợi';

  @override
  String get kitchenMuteTooltip => 'Tắt âm báo món mới';

  @override
  String get kitchenUnmuteTooltip => 'Bật âm báo món mới';

  @override
  String get kitchenLoadingQueue => 'Đang tải hàng đợi';

  @override
  String get kitchenSyncing => 'Đang đồng bộ...';

  @override
  String kitchenUpdatedAt(String time) {
    return 'Cập nhật $time';
  }

  @override
  String kitchenLoadingFullQueue(int pages) {
    return 'Đang tải đủ hàng đợi · $pages trang đã tải';
  }

  @override
  String get kitchenIncompleteNotice =>
      'Dữ liệu chưa đầy đủ hoặc đã cũ. Tải lại trước khi thao tác cả đơn.';

  @override
  String get kitchenReload => 'Tải lại';

  @override
  String get kitchenInconsistentNotice =>
      'Một số đơn đang thay đổi giữa các trang. Vui lòng tải lại để đối chiếu.';

  @override
  String get kitchenRetryLoad => 'Thử tải lại';

  @override
  String kitchenOrderPrefix(String code) {
    return 'Đơn $code';
  }

  @override
  String get kitchenUpdatingStatus => 'Đang cập nhật trạng thái…';

  @override
  String get kitchenUncertainNotice =>
      'Chưa xác định kết quả. Cần kiểm tra lại đúng thao tác; tải hiện trạng không xác nhận lần gửi này.';

  @override
  String get kitchenReviewNewData => 'Hãy xem lại dữ liệu mới.';

  @override
  String get kitchenRecheckExactAction => 'Kiểm tra lại đúng thao tác';

  @override
  String get kitchenReviewedNewData => 'Đã xem dữ liệu mới';

  @override
  String get kitchenEmptyBoard => 'Bếp đang trống. Chưa có món trong hàng đợi.';

  @override
  String get kitchenEmptyTodo => 'Không còn món cần nấu.';

  @override
  String kitchenEmptySearch(String query) {
    return 'Không thấy món khớp “$query”.';
  }

  @override
  String get kitchenEmptyFilter => 'Không có món phù hợp trong dữ liệu đã tải.';

  @override
  String kitchenElsewhereShortcut(String status, int count) {
    return '$status có $count món · Xem';
  }

  @override
  String get kitchenModeItems => 'Theo món';

  @override
  String get kitchenModeOrders => 'Theo đơn';

  @override
  String get orderErrAccessChanged =>
      'Phiên làm việc hoặc quyền gọi món đã thay đổi.';

  @override
  String get orderErrBusy => 'Thao tác đang được xử lý.';

  @override
  String get orderErrValidation => 'Vui lòng kiểm tra thông tin đã nhập.';

  @override
  String get orderErrNoLongerServing =>
      'Đơn đã kết thúc trên thiết bị khác. Các món đang chọn chưa được gửi; hãy kiểm tra hoặc bỏ giỏ gọi thêm.';

  @override
  String get orderErrMaxNote => 'Tối đa 2000 ký tự.';

  @override
  String get orderErrMaxLines => 'Tối đa 100 dòng món.';

  @override
  String get orderErrConcurrentAppend =>
      'Đơn đã đổi so với lúc mở giỏ. Hãy tải lại, đối chiếu rồi xác nhận dùng dữ liệu mới.';

  @override
  String get orderErrTotalLimit => 'Tổng dự kiến vượt giới hạn tiền.';

  @override
  String get orderErrInvalidResponse =>
      'Dữ liệu đơn không đúng yêu cầu. Hãy tải lại.';

  @override
  String get orderErrConcurrentEdit =>
      'Đơn đã thay đổi so với bản đang sửa. Hãy kiểm tra dữ liệu mới và mở lại thao tác.';

  @override
  String get orderErrUnverifiedState =>
      'Chưa xác minh được trạng thái đơn. Hãy tải lại để kiểm tra.';

  @override
  String get orderErrNoChanges => 'Chưa có thay đổi.';

  @override
  String get orderErrTableSubmitRequired => 'Gửi từ bàn phải dùng SUBMIT.';

  @override
  String get orderErrInvalidFilter => 'Bộ lọc không hợp lệ.';

  @override
  String get orderErrMaxSearch => 'Tìm kiếm tối đa 100 ký tự.';

  @override
  String get orderErrInvalidTableResponse => 'Dữ liệu bàn không đúng yêu cầu.';

  @override
  String get orderErrInconsistentTableSession =>
      'Bàn và phiên chưa đồng bộ. Hãy tải lại.';

  @override
  String get orderErrViewRequiredForOccupiedTable =>
      'Bạn chưa có quyền xem đơn hàng nên không kiểm tra được đơn của bàn đang sử dụng.';

  @override
  String get orderErrTableOrderNotAllowed =>
      'Chưa đủ quyền gửi đơn/mở phiên, quyền chọn món hoặc bàn không còn khả dụng.';

  @override
  String get orderErrTableSessionNotOpen =>
      'Phiên bàn không còn khả dụng. Hãy chọn lại bàn.';

  @override
  String get orderErrViewRequiredVerify =>
      'Đã ghi nhận kết quả. Cần quyền xem đơn để xác minh trạng thái mới.';

  @override
  String get orderErrPaymentRecheck =>
      'Đã tải lại đơn. Cần kiểm tra lại đúng yêu cầu thanh toán ban đầu để xác nhận kết quả.';

  @override
  String get orderErrPaymentUnverified =>
      'Chưa xác minh được thanh toán trên đơn. Hãy kiểm tra lại; không tạo lần thanh toán mới.';

  @override
  String get orderErrConcurrentSettlement =>
      'Đơn đã thay đổi. Hãy tải lại, đối chiếu rồi mở lại thao tác với dữ liệu mới.';

  @override
  String get orderErrSettlementUnverified =>
      'Chưa xác minh được kết quả thao tác. Hãy kiểm tra lại đơn trước khi tiếp tục.';

  @override
  String get orderReloadToVerify => 'Tải lại để xác minh';

  @override
  String orderViewShortageDishes(int count) {
    return 'Xem $count món thiếu nguyên liệu';
  }

  @override
  String get orderOpenWarehouseManagement => 'Mở quản lý kho';

  @override
  String get orderQuantityAndNoteTitle => 'Số lượng và ghi chú';

  @override
  String get orderQuantityLabel => 'Số lượng';

  @override
  String get orderItemNoteLabel => 'Ghi chú món';

  @override
  String get orderDiscardChanges => 'Bỏ thay đổi';

  @override
  String get orderApply => 'Áp dụng';

  @override
  String orderCartSemanticsCount(int count) {
    return '$count món trong giỏ';
  }

  @override
  String orderRemovedItem(String name) {
    return 'Đã bỏ $name';
  }

  @override
  String get orderUndo => 'Hoàn tác';

  @override
  String get orderExitSettlementTitle =>
      'Cần kiểm tra thanh toán hoặc hoàn tất đơn';

  @override
  String get orderExitSettlementAwaitingRefresh =>
      'Đã ghi nhận tiền. Hãy tải lại đơn để xác minh trạng thái trước khi rời màn hình.';

  @override
  String get orderExitSettlementUnknown =>
      'Thao tác đang xử lý hoặc chưa xác định kết quả. Hãy mở lại phần thanh toán để kiểm tra đúng yêu cầu ban đầu.';

  @override
  String get orderExitBackToCheck => 'Quay lại kiểm tra';

  @override
  String get orderExitTransferTitle => 'Chưa xác định kết quả chuyển bàn';

  @override
  String get orderExitTransferBody =>
      'Hãy mở lại chuyển bàn và thử lại đúng yêu cầu ban đầu trước khi rời màn hình.';

  @override
  String get orderExitAppendTitle => 'Chưa xác định kết quả gọi thêm';

  @override
  String get orderExitAppendBody =>
      'Hãy kiểm tra lại bằng yêu cầu gọi thêm ban đầu trước khi rời luồng. GET hiện trạng không xác nhận lần gửi này.';

  @override
  String get orderExitCreateTitle => 'Chưa xác định kết quả tạo';

  @override
  String get orderExitCreateBody =>
      'Hãy chờ hoặc kiểm tra lại bằng yêu cầu ban đầu trước khi rời luồng.';

  @override
  String get orderExitDiscardCartTitle => 'Bỏ giỏ đang nhập?';

  @override
  String get orderExitDiscardCartBody => 'Giỏ món chưa lưu sẽ bị bỏ.';

  @override
  String get orderExitKeepCart => 'Giữ giỏ';

  @override
  String get orderExitDiscardCart => 'Bỏ giỏ';

  @override
  String get orderMenuNoPermission =>
      'Bạn chưa có quyền xem thực đơn nên chưa chọn được món. Liên hệ người quản lý để được cấp quyền.';

  @override
  String get orderMenuGroupAll => 'Tất cả';

  @override
  String get orderMenuGroupSelected => 'đang chọn';

  @override
  String get orderMenuSearchHint => 'Tìm món…';

  @override
  String orderMenuSearchCountHint(int count) {
    return 'Tìm trong $count món…';
  }

  @override
  String get orderMenuMoreGroups => 'Thêm nhóm';

  @override
  String orderMenuSearchEmpty(String query) {
    return 'Không có món “$query”';
  }

  @override
  String orderMenuSearchEmptyHint(String group) {
    return 'Trong nhóm “$group”. Thử tên khác hoặc xoá tìm kiếm.';
  }

  @override
  String get orderMenuClearSearch => 'Xoá tìm kiếm';

  @override
  String get orderMenuEmpty => 'Không có món phù hợp.';

  @override
  String orderMenuShowingAll(int count) {
    return 'Đã hiển thị tất cả $count món';
  }

  @override
  String get orderItemStatusOutOfStock => 'Hết hàng';

  @override
  String get orderItemStatusInactive => 'Ngừng bán';

  @override
  String get orderItemStatusAvailable => 'Còn món';

  @override
  String get orderItemStatusUnavailable => 'Chưa thể bán';

  @override
  String get orderItemStatusLowStock => 'Sắp hết';

  @override
  String get orderItemMultipleNotes => 'Nhiều ghi chú';

  @override
  String orderItemAddTooltip(String name) {
    return 'Thêm $name';
  }

  @override
  String orderItemRemoveTooltip(String name) {
    return 'Bớt $name';
  }

  @override
  String get orderSheetInCart => 'Đang có trong giỏ';

  @override
  String get orderSheetAddNewPortion => 'Thêm phần mới';

  @override
  String get orderSheetNoteOptionalLabel => 'Ghi chú món (không bắt buộc)';

  @override
  String get orderSheetNoteHint => 'Ví dụ: ít cay, không hành';

  @override
  String get orderSheetCannotSell =>
      'Món này hiện chưa bán được nên chưa thêm vào giỏ.';

  @override
  String orderSheetAddToCart(String amount) {
    return 'Thêm vào giỏ · $amount';
  }

  @override
  String get orderNoNote => 'Không ghi chú';

  @override
  String get orderStepMinus => 'Bớt';

  @override
  String get orderStepPlus => 'Thêm';

  @override
  String get orderViewIngredients => 'Xem nguyên liệu';

  @override
  String get orderViewItemStock => 'Xem kho của món';

  @override
  String get orderTabRecipe => 'Công thức';

  @override
  String get orderTabStock => 'Kho';

  @override
  String get orderIngredientStale =>
      'Dữ liệu lần tải trước. Đơn hoặc tồn kho đã thay đổi; hãy làm mới để đối chiếu.';

  @override
  String get orderIngredientDirectOnly =>
      'Chỉ món trừ tồn trực tiếp mới xem được khi không có quyền công thức.';

  @override
  String orderRecipeVersion(int version) {
    return 'Phiên bản $version';
  }

  @override
  String orderCapturedAt(String time) {
    return 'Lúc $time';
  }

  @override
  String get orderRecipeSnapshotImmutable =>
      'Sửa công thức sau đó không làm đổi dữ liệu này.';

  @override
  String get orderRecipeCheckStockTab =>
      'Nếu món trừ kho trực tiếp, xem ở mục Kho.';

  @override
  String orderCostSource(String source) {
    return 'Nguồn giá vốn: $source';
  }

  @override
  String orderNeededFor(String quantity, String unit) {
    return 'Cần cho $quantity $unit';
  }

  @override
  String orderRecipeNorm(String quantity, String unit, String yieldText) {
    return 'Định mức $quantity $unit / $yieldText';
  }

  @override
  String orderWastePercent(String percent) {
    return 'hao hụt $percent%';
  }

  @override
  String get orderDirectStockDesc =>
      'Món trừ tồn trực tiếp, không dùng công thức.';

  @override
  String get orderAllocReserved => 'Đã giữ chỗ, chưa trừ tồn kho.';

  @override
  String get orderAllocConsumed => 'Đã trừ tồn kho.';

  @override
  String get orderAllocReleased => 'Đã trả lại phần giữ chỗ.';

  @override
  String get orderAllocNotSubmitted => 'Món chưa gửi bếp.';

  @override
  String orderAllocReservedAt(String time) {
    return 'Giữ lúc $time';
  }

  @override
  String orderAllocConsumedAt(String time) {
    return 'Trừ kho lúc $time';
  }

  @override
  String orderAllocReleasedAt(String time) {
    return 'Trả lại lúc $time';
  }

  @override
  String orderWarehousePrefix(String id) {
    return 'Kho: $id';
  }

  @override
  String get orderAllocCommittedQty => 'Số lượng đã chốt';

  @override
  String get orderViewConsumptionHistory => 'Xem giao dịch tiêu thụ';

  @override
  String get orderUntrackedInventory => 'Không theo dõi tồn';

  @override
  String orderNotePrefix(String note) {
    return 'Ghi chú: $note';
  }

  @override
  String get orderLineConfirmOrderFirst =>
      'Xác nhận đơn trước khi chuyển trạng thái món.';

  @override
  String get orderLineCookingNoCancel => 'Món đang chế biến không thể hủy.';

  @override
  String get orderLinePaidNoCancel =>
      'Đơn đã có thanh toán nên không thể hủy món.';

  @override
  String get orderLineOrderChanged =>
      'Đơn đã thay đổi. Đóng và mở lại món để xem trạng thái mới.';

  @override
  String get orderLineNoPermission =>
      'Bạn chưa có quyền thực hiện bước tiếp theo hoặc tính năng chưa khả dụng.';

  @override
  String get orderCancelItem => 'Hủy món';

  @override
  String get orderFormDiscardTitle => 'Bỏ bản đang nhập?';

  @override
  String get orderFormDiscardBody =>
      'Các thay đổi trong hộp thoại chưa được lưu sẽ bị bỏ.';

  @override
  String get orderFormMetadataTitle => 'Thông tin đơn';

  @override
  String get orderFormLineTitle => 'Sửa dòng món';

  @override
  String get orderFormCancelTitle => 'Hủy đơn';

  @override
  String get orderFormCancelLineTitle => 'Hủy dòng món';

  @override
  String get orderFormConfirmTitle => 'Xác nhận đơn';

  @override
  String get orderFormVerificationNotice =>
      'Kết quả đã thay đổi hoặc chưa xác định. Bản đang nhập được giữ. Đóng hộp thoại rồi tải lại đơn để đối chiếu; không tự gửi lại.';

  @override
  String get orderCustomerNameLabel => 'Tên khách';

  @override
  String get orderPhoneLabel => 'Số điện thoại';

  @override
  String get orderGuestCountLabel => 'Số khách';

  @override
  String get orderGuestCountRangeError => 'Nhập số từ 1 đến 32767';

  @override
  String get orderOrderNoteLabel => 'Ghi chú đơn';

  @override
  String get orderCancelReasonLabel => 'Lý do hủy';

  @override
  String get orderFormConfirmNotice =>
      'Xác nhận khóa sửa thông tin và món đã lưu. Bạn vẫn có thể gọi thêm vào đơn này; hủy món sau xác nhận cần ORDER_CANCEL. Chưa gửi bếp hoặc thanh toán.';

  @override
  String get orderProcessingEllipsis => 'Đang xử lý...';

  @override
  String get orderProcessingUnicode => 'Đang xử lý…';

  @override
  String get orderCheckCompletion => 'Kiểm tra hoàn tất';

  @override
  String get orderPaymentRecordedReload => 'Đã thu tiền · tải lại';

  @override
  String get orderCheckPayment => 'Kiểm tra thanh toán';

  @override
  String get orderCompletedBadge => 'Đã hoàn tất';

  @override
  String get orderCompleteOrder => 'Hoàn tất đơn';

  @override
  String get orderNoCompletePermission => 'Bạn không có quyền hoàn tất đơn.';

  @override
  String get orderNeedServePermission =>
      'Cần quyền xác nhận phục vụ tất cả món trước khi hoàn tất.';

  @override
  String get orderPaidMismatch =>
      'Số tiền đã trả chưa khớp tổng đơn. Hãy tải lại để đối chiếu.';

  @override
  String get orderPayBill => 'Thanh toán hóa đơn';

  @override
  String get orderConfirmBeforePay => 'Xác nhận đơn trước khi thanh toán.';

  @override
  String get orderInvalidTotalToPay =>
      'Đơn chưa có số tiền hợp lệ để thanh toán.';

  @override
  String get orderReloadToReconcile => 'Tải lại đơn để đối chiếu';

  @override
  String get orderRecheckPayment => 'Kiểm tra lại lần thanh toán';

  @override
  String get orderReconciledReopenPay => 'Đã đối chiếu · mở lại thanh toán';

  @override
  String orderReceivedAmount(String amount) {
    return 'Đã nhận $amount';
  }

  @override
  String get orderPaymentTitle => 'Thanh toán';

  @override
  String get orderPaymentMethodSection => 'Phương thức thanh toán';

  @override
  String get orderCashGivenLabel => 'Khách đưa';

  @override
  String get orderCashGivenHelper => 'Bỏ trống nếu khách đưa đúng số tiền.';

  @override
  String get orderCashExact => 'Đủ tiền';

  @override
  String get orderTransferRefLabel => 'Mã tham chiếu chuyển khoản';

  @override
  String get orderTransferRefPrefilledHelper =>
      'Đã điền sẵn nội dung chuyển khoản. Có thể thay bằng mã giao dịch ngân hàng.';

  @override
  String get orderTransferRefHelper =>
      'Nhập mã giao dịch đã đối soát từ ngân hàng.';

  @override
  String get orderTransferRefRequired =>
      'Vui lòng nhập mã tham chiếu đã đối soát.';

  @override
  String get orderPaymentUnknownNote =>
      'Chưa xác định kết quả thanh toán. Không thu tiền lần nữa. Kiểm tra lại hoặc gửi lại đúng yêu cầu ban đầu.';

  @override
  String get orderPaymentAwaitingRefreshNote =>
      'Đã ghi nhận thanh toán. Chưa tải được trạng thái mới của đơn; hãy tải lại, không thanh toán lại.';

  @override
  String orderReceiptPrefix(String code) {
    return 'Phiếu thu: $code';
  }

  @override
  String get orderPaymentNeedsReviewNote =>
      'Dữ liệu hoặc trạng thái đơn đã thay đổi. Tải lại và đối chiếu trước khi mở một lần thanh toán mới.';

  @override
  String get orderPaymentChangedNote =>
      'Đơn đã thay đổi từ lúc mở thanh toán. Đóng và mở lại để kiểm tra số tiền, trạng thái và phiên bản mới.';

  @override
  String get orderRecheckCompletion => 'Kiểm tra lại hoàn tất';

  @override
  String get orderReconciledClose => 'Đã đối chiếu · đóng';

  @override
  String get orderConfirmCompletion => 'Xác nhận hoàn tất';

  @override
  String get orderCompleteUnservedNote =>
      'Bạn xác nhận đã phục vụ thực tế tất cả món chưa hủy? Sau khi xác nhận, các món sẽ được đánh dấu Đã phục vụ trước khi hoàn tất đơn.';

  @override
  String get orderCompleteDineInPrompt =>
      'Xác nhận đã thanh toán đủ và phục vụ hết các món. Hoàn tất đơn sẽ đồng thời giải phóng bàn của phiên này.';

  @override
  String get orderCompleteTakeawayPrompt =>
      'Xác nhận đã thanh toán đủ và phục vụ hết các món để hoàn tất đơn.';

  @override
  String get orderServingUnknownNote =>
      'Chưa xác định kết quả đánh dấu phục vụ. Tải lại đơn để đối chiếu trước khi tiếp tục.';

  @override
  String get orderCompleteUnknownNote =>
      'Chưa xác định kết quả hoàn tất. Tải lại đơn để kiểm tra.';

  @override
  String get orderServedBeforeCompleteNote =>
      'Các món đã được đánh dấu phục vụ. Nếu hoàn tất chưa thành công, kết quả phục vụ vẫn được giữ; hãy đối chiếu trước khi hoàn tất lại.';

  @override
  String get orderCompleteChangedNote =>
      'Đơn đã thay đổi. Đóng và mở lại sau khi đối chiếu dữ liệu mới.';

  @override
  String get orderCompleteNeedsReviewNote =>
      'Hãy tải lại và kiểm tra trạng thái đơn trước khi thử lại.';

  @override
  String orderCashShort(String amount) {
    return 'Còn thiếu: $amount';
  }

  @override
  String orderCashChange(String amount) {
    return 'Tiền thừa trả khách: $amount';
  }

  @override
  String orderCodeChip(String code) {
    return 'Đơn $code';
  }

  @override
  String get orderAmountDueLabel => 'Cần thu';

  @override
  String get orderAmountDueHint =>
      'Chỉ xác nhận sau khi đã nhận đủ tiền của khách.';

  @override
  String get orderQrLoadError => 'Chưa tải được mã QR chuyển khoản.';

  @override
  String get orderQrNotConfigured =>
      'Nhà hàng chưa cài tài khoản nhận chuyển khoản nên chưa có mã QR. Vẫn nhận chuyển khoản và ghi mã tham chiếu như bình thường.';

  @override
  String get orderQrGenerating => 'Đang tạo mã QR chuyển khoản…';

  @override
  String get orderQrBankLabel => 'Ngân hàng';

  @override
  String get orderQrAccountNumberLabel => 'Số tài khoản';

  @override
  String get orderQrAccountNameLabel => 'Chủ tài khoản';

  @override
  String get orderQrAmountLabel => 'Số tiền';

  @override
  String get orderQrContentLabel => 'Nội dung';

  @override
  String get orderQrZoomSemantics => 'Phóng to mã QR cho khách quét';

  @override
  String get orderQrZoomHint => 'Chạm vào mã để phóng to cho khách quét.';

  @override
  String get orderQrAmountMismatch =>
      'Số tiền trong mã QR khác số cần thu. Hãy tải lại đơn trước khi cho khách quét.';

  @override
  String get orderQrSemanticLabel => 'Mã VietQR chuyển khoản';

  @override
  String orderQrCopied(String label) {
    return 'Đã sao chép $label.';
  }

  @override
  String orderQrCopyTooltip(String label) {
    return 'Sao chép $label';
  }

  @override
  String orderQrContentPrefix(String content) {
    return 'Nội dung: $content';
  }

  @override
  String get orderShortageTitle => 'Không đủ nguyên liệu';

  @override
  String get orderShortageSingle =>
      'Kho không đủ nguyên liệu cho món dưới đây.';

  @override
  String orderShortageMultiple(int count) {
    return 'Kho không đủ nguyên liệu cho $count món dưới đây.';
  }

  @override
  String get orderShortageNothingSent =>
      'Chưa có gì được gửi đi, các món đã chọn vẫn còn nguyên.';

  @override
  String get orderShortageGotIt => 'Đã hiểu';

  @override
  String get orderShortageEditCart => 'Sửa giỏ hàng';

  @override
  String orderShortageReduceChip(String amount) {
    return 'Bớt $amount';
  }

  @override
  String get orderShortageSoldOutChip => 'Hết';

  @override
  String get orderShortageInsufficientChip => 'Không đủ';

  @override
  String orderShortageOrdered(String amount) {
    return 'Đã gọi $amount';
  }

  @override
  String orderShortageCanMake(String ordered, String amount) {
    return '$ordered · làm được tối đa $amount';
  }

  @override
  String orderShortageOutOfStockSummary(String ordered) {
    return '$ordered · kho đã hết nguyên liệu';
  }

  @override
  String orderShortageInsufficientSummary(String ordered) {
    return '$ordered · kho không đủ';
  }

  @override
  String get orderShortageRemoveDishHint => 'Bỏ món này khỏi đơn.';

  @override
  String get orderShortageReduceAnyHint => 'Bớt ở phần nào cũng được.';

  @override
  String orderShortageSharedWithHint(String dishes) {
    return 'Dùng chung nguyên liệu với $dishes; bớt món đó cũng được.';
  }

  @override
  String get orderShortageMayShareHint =>
      'Có thể dùng chung nguyên liệu với món khác trong đơn; bớt món đó cũng được.';

  @override
  String orderShortagePortionIndex(int index) {
    return 'Phần $index';
  }

  @override
  String orderShortageMissingIngredient(String name) {
    return 'Thiếu $name';
  }

  @override
  String orderShortageIngredientDetail(String available, String required) {
    return ': còn $available · cả đơn cần $required';
  }

  @override
  String get orderTakeawayStageWaiting => 'Chờ xác nhận';

  @override
  String get orderTakeawayStageCooking => 'Đang làm';

  @override
  String get orderTakeawayStageHandover => 'Chờ giao / thanh toán';

  @override
  String get orderTakeawayActionConfirm => 'Xác nhận';

  @override
  String get orderTakeawayActionAppend => 'Gọi thêm';

  @override
  String get orderTakeawayActionPay => 'Thanh toán';

  @override
  String get orderTakeawayActionComplete => 'Giao khách & hoàn tất';

  @override
  String get orderTakeawayJustOrdered => 'Vừa đặt';

  @override
  String orderTakeawayWaitedMinutes(int minutes) {
    return '$minutes phút';
  }

  @override
  String orderTakeawayWaitedHours(int hours) {
    return '$hours giờ';
  }

  @override
  String orderTakeawayWaitedHoursMinutes(int hours, int minutes) {
    return '$hours giờ $minutes phút';
  }

  @override
  String get orderTakeawayConfirmInvalid =>
      'Đơn chưa có món hoặc đã đổi trạng thái. Hãy mở đơn để kiểm tra.';

  @override
  String get orderTakeawayPayInvalid =>
      'Đơn không còn ở trạng thái chờ thanh toán.';

  @override
  String get orderTakeawayCompleteInvalid =>
      'Đơn chưa đủ điều kiện hoàn tất. Hãy mở đơn để kiểm tra.';

  @override
  String get orderTakeawayAppendInvalid =>
      'Đơn đã thanh toán hoặc kết thúc, không gọi thêm được.';

  @override
  String get orderWalkInCustomer => 'Khách lẻ';

  @override
  String get orderTakeawayDraftCreated => 'Đã tạo đơn nháp';

  @override
  String get orderTakeawayOrderCompleted => 'Đơn đã hoàn tất';

  @override
  String get orderTakeawaySentToKitchen => 'Đã gửi đơn xuống bếp';

  @override
  String orderCustomerPrefix(String name) {
    return 'Khách: $name';
  }

  @override
  String get orderTakeawayDraftNotice =>
      'Đơn nháp chưa xuống bếp. Mở đơn để xác nhận khi sẵn sàng.';

  @override
  String get orderTakeawayPayNow => 'Thanh toán ngay';

  @override
  String get orderTakeawayOpenToConfirm => 'Mở đơn để xác nhận';

  @override
  String get orderTakeawayCreateAnother => 'Tạo đơn khác';

  @override
  String get orderTakeawayBackToBoard => 'Về danh sách mang đi';

  @override
  String get orderViewDetail => 'Xem chi tiết đơn';

  @override
  String get orderNoViewPermission => 'Bạn không có quyền xem đơn.';

  @override
  String get orderNoViewPermissionHint =>
      'Liên hệ chủ quán hoặc quản lý để được cấp quyền.';

  @override
  String get orderCreateTakeawayTooltip => 'Tạo đơn mang đi';

  @override
  String get orderNewOrder => 'Đơn mới';

  @override
  String get orderTakeawayEmptyBoard => 'Chưa có đơn mang đi nào đang xử lý.';

  @override
  String get orderTakeawayViewHistory => 'Xem lịch sử đơn mang đi';

  @override
  String orderTakeawayActiveCount(int count) {
    return '$count đơn đang xử lý';
  }

  @override
  String get orderTakeawayLoading => 'Đang tải đơn…';

  @override
  String orderTakeawayUpdatedAt(String time) {
    return 'Cập nhật $time';
  }

  @override
  String get orderMoreActions => 'Thao tác khác';

  @override
  String get orderTakeawayHistoryTitle => 'Lịch sử đơn mang đi';

  @override
  String get orderHistoryShort => 'Lịch sử';

  @override
  String get orderTakeawayReloadTooltip => 'Tải lại đơn mang đi';

  @override
  String orderTakeawayStageEmpty(String stage) {
    return 'Không có đơn $stage.';
  }

  @override
  String orderTakeawayStageElsewhere(String stage, int count) {
    return '$stage có $count đơn · Xem';
  }

  @override
  String get orderOccupancyAll => 'Tất cả';

  @override
  String get orderOccupancyInUse => 'Sử dụng';

  @override
  String get orderOccupancyAvailable => 'Còn trống';

  @override
  String orderQrRequestsCount(int count) {
    return 'Yêu cầu QR ($count)';
  }

  @override
  String get orderQrNotSynced => 'QR chưa đồng bộ';

  @override
  String orderQrNewArrivals(int count) {
    return 'Có $count yêu cầu QR mới';
  }

  @override
  String get orderAllAreas => 'Tất cả khu vực';

  @override
  String get orderReloadBills => 'Tải lại tiền đơn';

  @override
  String get orderTableInUseNoOrder => 'Đang sử dụng · Chưa có đơn';

  @override
  String get orderTableInconsistent => 'Cần đồng bộ phiên/đơn';

  @override
  String get orderTableUnconfirmed => 'Chưa xác nhận';

  @override
  String get orderTableInUse => 'Đang sử dụng';

  @override
  String get orderCardTotalLabel => 'Tổng';

  @override
  String orderTotalPrefix(String amount) {
    return 'Tổng: $amount';
  }

  @override
  String get orderLoadingBill => 'Đang tải tiền đơn…';

  @override
  String get orderBillUnavailable => 'Chưa tải được tiền đơn';

  @override
  String get orderNoPermissionViewOrder => 'Không có quyền xem đơn';

  @override
  String orderAreaInactiveSuffix(String subtitle) {
    return '$subtitle\nKhu vực ngừng hoạt động';
  }

  @override
  String get orderNoMatchingTables => 'Không có bàn phù hợp.';

  @override
  String get orderTakeawayNoneWaiting => 'Chưa có đơn đang chờ';

  @override
  String orderTakeawayWaitingCount(int count) {
    return '$count đơn đang chờ';
  }

  @override
  String get orderTakeawayQuantityPrefix => 'SL:';

  @override
  String get orderTakeawayOrderUnit => 'Đơn';

  @override
  String get orderTakeawayStatusWaiting => 'Đang chờ';

  @override
  String get orderTakeawayStatusInProgress => 'Đang xử lý';

  @override
  String get orderTakeawayStatusEmpty => 'Chưa có đơn';

  @override
  String orderGuestsCount(int count) {
    return '$count khách';
  }

  @override
  String orderSeatedDuration(String duration) {
    return 'ngồi $duration';
  }

  @override
  String orderQrNewCountBadge(int count) {
    return 'QR · $count yêu cầu mới';
  }

  @override
  String orderSeatedGuestsAndTime(int guests, String duration) {
    return '$guests khách · $duration';
  }

  @override
  String get orderInvalidTableSessionRef =>
      'Thông tin bàn/phiên không hợp lệ. Chỉ dùng một tham chiếu.';

  @override
  String get orderReselectTable => 'Chọn lại bàn';

  @override
  String get orderGuestCountIntegerError => 'Số khách phải là số nguyên.';

  @override
  String get orderTableHasServingTitle => 'Bàn đã có đơn đang phục vụ';

  @override
  String orderTableHasServingBody(String code, String total) {
    return '$code\nTổng: $total\nGiỏ đang nhập được giữ nguyên, không chuyển thành gọi thêm.';
  }

  @override
  String get orderKeepCartBack => 'Giữ giỏ, quay lại';

  @override
  String get orderUseNewTableStateTitle => 'Dùng trạng thái bàn mới?';

  @override
  String get orderUseNewTableStateBody =>
      'Hiện chưa có đơn đang phục vụ. Giữ giỏ và chủ động gửi một yêu cầu mới?';

  @override
  String get orderTakeawayNameHint => 'Tên khách (để gọi khi lấy món)';

  @override
  String get orderHidePhoneAndNote => 'Ẩn SĐT và ghi chú';

  @override
  String get orderAddPhoneAndNote => 'Thêm SĐT, ghi chú';

  @override
  String get orderRemoveItem => 'Bỏ món';

  @override
  String orderCartStepMinusTooltip(String name) {
    return 'Bớt 1 $name trong giỏ';
  }

  @override
  String orderCartStepPlusTooltip(String name) {
    return 'Thêm 1 $name trong giỏ';
  }

  @override
  String get orderQuantitySlashNote => 'Số lượng / ghi chú';

  @override
  String get orderCustomerInfoTitle => 'Thông tin khách';

  @override
  String get orderOptionalLabel => 'Không bắt buộc';

  @override
  String get orderNotEntered => 'Chưa nhập';

  @override
  String get orderCustomerNameOptional => 'Tên khách (không bắt buộc)';

  @override
  String get orderPhoneOptional => 'Số điện thoại (không bắt buộc)';

  @override
  String get orderGuestCountOptional => 'Số khách (không bắt buộc)';

  @override
  String orderItemsCount(int count) {
    return '$count món';
  }

  @override
  String get orderSubtotalSuffix => ' · Tạm tính';

  @override
  String get orderSendingOrder => 'Đang gửi…';

  @override
  String get orderSendOrder => 'Gửi đơn';

  @override
  String get orderNoSubmitTableDraftHint =>
      'Bạn chưa có quyền gửi đơn hoặc mở bàn, nhưng vẫn có thể lưu nháp.';

  @override
  String get orderNoSubmitDraftHint =>
      'Bạn chưa có quyền gửi đơn, nhưng vẫn có thể lưu nháp.';

  @override
  String get orderCreateDraft => 'Tạo nháp';

  @override
  String get orderViewCart => 'Xem đơn';

  @override
  String get orderStatusServing => 'Đang phục vụ';

  @override
  String get orderStatusNotSent => 'Chưa gửi đơn';

  @override
  String get orderCartEmpty => 'Chưa chọn món nào.';

  @override
  String get orderCartEmptyWideHint => 'Chạm + ở món bên trái để thêm.';

  @override
  String get orderPickItems => 'Chọn món';

  @override
  String get orderSelectedItemsHeader => 'MÓN ĐÃ CHỌN';

  @override
  String get orderSaveDraftMenu => 'Lưu nháp (chưa gửi bếp)';

  @override
  String get orderCheckTableMenu => 'Kiểm tra bàn';

  @override
  String get orderRefreshMenu => 'Làm mới menu';

  @override
  String get orderCartTab => 'Giỏ';

  @override
  String get orderSessionHistoryTab => 'Lịch sử trong phiên';

  @override
  String get orderRecheckSubmission => 'Kiểm tra lại lần gửi này';

  @override
  String get orderCheckTableOrders => 'Kiểm tra đơn của bàn';

  @override
  String get orderKeyConflictNotice =>
      'Lần gửi này trùng với một lần gửi trước nhưng nội dung khác. Đừng gửi lại, hãy nhờ người quản lý kiểm tra đơn.';

  @override
  String get orderCreateUncertainNotice =>
      'Chưa xác định đơn đã được tạo hay chưa. Giỏ đã khóa; thử lại giữ nguyên yêu cầu và key.';

  @override
  String get orderAppendDiscardTitle => 'Bỏ giỏ gọi thêm?';

  @override
  String get orderAppendDiscardBody =>
      'Các món đang chọn chưa được gửi và sẽ bị bỏ.';

  @override
  String get orderAppendTitle => 'Gọi thêm món';

  @override
  String get orderAppendEmpty => 'Chưa chọn món gọi thêm nào.';

  @override
  String orderAppendPreviewTotal(String amount) {
    return 'Tổng phần mới dự kiến: $amount';
  }

  @override
  String get orderAppendBackendPriceNote =>
      'Giá và tổng chính thức lấy từ backend. Các món đã lưu không đổi.';

  @override
  String orderAppendCartCount(int count) {
    return 'Giỏ gọi thêm ($count)';
  }

  @override
  String get orderRecheckAppend => 'Kiểm tra lại lần gọi thêm';

  @override
  String get orderAppendUncertainNotice =>
      'Chưa xác định kết quả. Giỏ đã khóa; kiểm tra lại đúng yêu cầu ban đầu.';

  @override
  String get orderLoadCurrentState => 'Tải hiện trạng đơn';

  @override
  String get orderAppendReviewRequiredSnack =>
      'Cần dữ liệu mới và đơn còn cho phép gọi thêm.';

  @override
  String get orderReconciledUseLatest => 'Đã đối chiếu, dùng dữ liệu mới';

  @override
  String orderSubtotalPrefix(String amount) {
    return 'Tạm tính: $amount';
  }

  @override
  String get orderViewAppendItems => 'Xem món gọi thêm';

  @override
  String get orderSendAppendItems => 'Gửi món gọi thêm';

  @override
  String get orderProvisionalBillTitle => 'Phiếu tạm tính';

  @override
  String orderCodeAndStatus(String code, String status) {
    return 'Mã đơn: $code · $status';
  }

  @override
  String orderTimePrefix(String time) {
    return 'Thời gian: $time';
  }

  @override
  String get orderTotalPaymentLabel => 'Tổng thanh toán:';

  @override
  String get orderProvisionalBillDisclaimer =>
      'Bản xem tạm tính không thay đổi trạng thái và không tạo hóa đơn chính thức.';

  @override
  String get orderNoData => 'Chưa có dữ liệu đơn.';

  @override
  String get orderEditInfo => 'Sửa thông tin';

  @override
  String get orderTransferPending => 'Xử lý chuyển bàn đang chờ';

  @override
  String get orderTransferTable => 'Chuyển bàn';

  @override
  String get orderAppendUncertainBanner =>
      'Lần gọi thêm chưa rõ kết quả. Không gửi một yêu cầu mới.';

  @override
  String get orderTransferUncertainBanner =>
      'Lần chuyển bàn chưa rõ kết quả. Không tạo yêu cầu mới.';

  @override
  String get orderReopenTransfer => 'Mở lại yêu cầu chuyển bàn';

  @override
  String orderServiceTypePrefix(String type) {
    return 'Loại: $type';
  }

  @override
  String orderGuestCountPrefix(int count) {
    return 'Số khách: $count';
  }

  @override
  String orderCreatedPrefix(String time) {
    return 'Tạo: $time';
  }

  @override
  String orderPhonePrefix(String phone) {
    return 'SĐT: $phone';
  }

  @override
  String orderSessionPrefix(String id) {
    return 'Phiên: $id';
  }

  @override
  String orderCancelReasonPrefix(String reason) {
    return 'Lý do hủy: $reason';
  }

  @override
  String orderItemsListTitle(int count) {
    return 'Danh sách món ($count)';
  }

  @override
  String orderSubtotalLine(String amount) {
    return 'Tiền hàng: $amount';
  }

  @override
  String orderDiscountLine(String amount) {
    return 'Giảm giá: $amount';
  }

  @override
  String orderTaxLine(String amount) {
    return 'Thuế: $amount';
  }

  @override
  String orderServiceChargeLine(String amount) {
    return 'Phí phục vụ: $amount';
  }

  @override
  String orderPaidLine(String amount) {
    return 'Đã trả: $amount';
  }

  @override
  String orderRemainingLine(String amount) {
    return 'Còn lại: $amount';
  }

  @override
  String get orderSubtotalLabel => 'Tiền hàng';

  @override
  String get orderDiscountLabel => 'Giảm giá';

  @override
  String get orderTaxLabel => 'Thuế';

  @override
  String get orderServiceChargeLabel => 'Phí phục vụ';

  @override
  String get orderPaidLabel => 'Đã trả';

  @override
  String get orderRemainingLabel => 'Còn lại';

  @override
  String orderLineDiscountNote(String amount) {
    return 'Giảm $amount';
  }

  @override
  String get orderOpenAppendCart => 'Mở giỏ gọi thêm';

  @override
  String get orderCreateNewOrder => 'Tạo đơn mới';

  @override
  String get orderProvisionalBillBtn => 'Tạm tính';

  @override
  String get orderListSearchHint => 'Tìm theo mã đơn (ví dụ: OD-001)...';

  @override
  String get orderListFilterTitle => 'Bộ lọc đơn hàng';

  @override
  String get orderListStatusFilter => 'Trạng thái đơn';

  @override
  String get orderListStatusAll => 'Mọi trạng thái';

  @override
  String get orderListTypeFilter => 'Loại đơn';

  @override
  String get orderListTypeAll => 'Mọi loại đơn';

  @override
  String get orderListSortBy => 'Sắp xếp theo';

  @override
  String get orderListSortCreated => 'Thời gian tạo';

  @override
  String get orderListSortUpdated => 'Cập nhật';

  @override
  String get orderListSortCode => 'Mã đơn';

  @override
  String get orderListSortTotal => 'Tổng tiền';

  @override
  String get orderListDirection => 'Thứ tự';

  @override
  String get orderListDirDesc => 'Mới/lớn trước';

  @override
  String get orderListDirAsc => 'Cũ/nhỏ trước';

  @override
  String get orderListSessionBanner =>
      'Lịch sử đơn trong phiên. Gọi món tại bàn từ màn hình Gọi món.';

  @override
  String get orderListEmpty => 'Chưa có đơn phù hợp.';

  @override
  String orderListShowingAll(int count) {
    return 'Đã hiển thị tất cả $count đơn';
  }

  @override
  String get overviewTodayRevenue => 'Doanh thu hôm nay';

  @override
  String get overviewViewDetail => 'Xem chi tiết';

  @override
  String get overviewLiveNow => 'Đang diễn ra';

  @override
  String get overviewTodayPrefix => 'Hôm nay, ';

  @override
  String overviewUpdatedAt(String time) {
    return ' · Cập nhật $time';
  }

  @override
  String get overviewCollectedAmount => 'Tiền đã thu';

  @override
  String overviewSuccessfulPayments(int count) {
    return '$count giao dịch thành công';
  }

  @override
  String get overviewCompletedOrders => 'Đơn hoàn tất';

  @override
  String get overviewOrderUnit => 'đơn';

  @override
  String overviewCreatedOrders(int count) {
    return 'Đã tạo $count đơn';
  }

  @override
  String get overviewAvgOrderValue => 'Giá trị TB / đơn';

  @override
  String get overviewCancelledOrders => 'Đơn đã hủy';

  @override
  String overviewRevenueLoadFailed(String message) {
    return 'Chưa tải được doanh thu. $message';
  }

  @override
  String get overviewLoadingValue => 'đang tải';

  @override
  String get overviewServingTables => 'Bàn đang phục vụ';

  @override
  String get overviewNoPermission => 'Không có quyền';

  @override
  String get overviewOpenOrderMap => 'Mở sơ đồ gọi món';

  @override
  String get overviewTakeawayWaiting => 'Đơn mang đi đang chờ';

  @override
  String get overviewOpenTakeawayBoard => 'Mở bảng đơn mang đi';

  @override
  String get overviewQrPending => 'Yêu cầu QR chờ duyệt';

  @override
  String get overviewNotSynced => 'Chưa đồng bộ được';

  @override
  String get overviewApproveInOrder => 'Duyệt tại Gọi món';

  @override
  String get overviewLowStockIngredients => 'Nguyên liệu sắp hết';

  @override
  String get overviewOpenLowStockList => 'Mở danh sách tồn kho thấp';

  @override
  String get qrErrRejectReasonLength =>
      'Nhập lý do từ chối từ 1 đến 1000 ký tự.';

  @override
  String get qrErrInvalidResponse =>
      'Chưa xác minh được kết quả xử lý QR. Hãy tải lại yêu cầu trước khi tiếp tục.';

  @override
  String qrSelectItemsTitle(int accepted, int total) {
    return 'Chọn món nhận · $accepted/$total món';
  }

  @override
  String get qrSelectItemsHint =>
      'Bỏ tick món nhà hàng không làm được. Khách sẽ thấy lý do bạn ghi.';

  @override
  String get qrAcceptAllAvailable => 'Nhận tất cả món còn bán';

  @override
  String get qrAcceptedSubtotal => 'Tạm tính món nhận';

  @override
  String get qrGuestSubmittedPrice => 'Giá lúc khách gửi';

  @override
  String qrExcludedSummary(int count) {
    return 'Bỏ $count món · khách sẽ nhận lý do';
  }

  @override
  String get qrAcceptDish => 'Nhận món';

  @override
  String get qrRejectDish => 'Không nhận món';

  @override
  String qrRejectDishReasonLabel(String name) {
    return 'Lý do không nhận $name';
  }

  @override
  String get qrGuestWillSeeReason => 'Khách sẽ thấy lý do này';

  @override
  String qrGuestPrefix(String id) {
    return 'Khách · $id';
  }

  @override
  String qrTablePrefix(String id) {
    return 'Bàn $id';
  }

  @override
  String get qrInboxAllTitle => 'Yêu cầu QR';

  @override
  String get qrInboxTakeawayTitle => 'Yêu cầu QR mang đi';

  @override
  String get qrInboxTableTitle => 'Yêu cầu QR tại bàn';

  @override
  String qrInboxFilterWithCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String qrInboxTableNamedTitle(String name) {
    return 'Yêu cầu QR · $name';
  }

  @override
  String get qrInboxCloseTooltip => 'Đóng yêu cầu QR';

  @override
  String get qrInboxTakeawayDesc =>
      'Khách đang chờ nhà hàng duyệt. Món chưa gửi bếp.';

  @override
  String get qrInboxTableDesc =>
      'Khách đang chờ nhà hàng duyệt. Món chưa được tính vào hóa đơn hoặc gửi bếp.';

  @override
  String qrInboxPendingCount(int count) {
    return '$count yêu cầu chờ duyệt';
  }

  @override
  String get qrInboxReload => 'Tải lại yêu cầu';

  @override
  String get qrInboxOpenTable => 'Vào bàn / Xem đơn';

  @override
  String get qrInboxStaleNotice =>
      'Danh sách đang giữ dữ liệu lần tải trước. Hãy tải lại trước khi đối chiếu.';

  @override
  String get qrInboxEmpty => 'Không có yêu cầu QR chờ duyệt.';

  @override
  String get qrStatusPending => 'Chờ duyệt';

  @override
  String get qrStatusApproved => 'Đã duyệt';

  @override
  String get qrStatusRejected => 'Đã từ chối';

  @override
  String get qrStatusCancelled => 'Đã hủy';

  @override
  String qrSentAt(String time) {
    return 'Gửi lúc $time';
  }

  @override
  String qrTakeawayPhone(String phone) {
    return 'Mang đi · SĐT $phone';
  }

  @override
  String qrEstimatedSubtotal(String amount) {
    return 'Tạm tính yêu cầu: $amount';
  }

  @override
  String get qrViewAndApprove => 'Xem và duyệt';

  @override
  String qrTakeawayBannerCount(int count) {
    return '$count yêu cầu QR chờ duyệt';
  }

  @override
  String get qrBadgeNew => 'Mới';

  @override
  String get qrTakeawayWaitingConfirm => 'Khách đang chờ nhà hàng xác nhận';

  @override
  String get qrTakeawayLoadFailed => 'Chưa tải được yêu cầu QR mang đi.';

  @override
  String get qrViewAction => 'Xem';

  @override
  String get qrTakeawayReloadTooltip => 'Tải lại yêu cầu QR mang đi';

  @override
  String get qrReviewTakeawayTitle => 'QR mang đi';

  @override
  String qrReviewTakeawayNamedTitle(String name) {
    return 'QR mang đi · $name';
  }

  @override
  String qrReviewTableTitle(String table) {
    return 'QR · $table';
  }

  @override
  String get qrReviewCloseTooltip => 'Đóng chi tiết QR';

  @override
  String get qrReviewInfoTitle => 'Thông tin yêu cầu';

  @override
  String get qrReviewCodeLabel => 'Mã';

  @override
  String get qrReviewSentAtLabel => 'Gửi lúc';

  @override
  String get qrReviewExpiresLabel => 'Hạn duyệt';

  @override
  String get qrReviewPickupNameLabel => 'Tên nhận';

  @override
  String get qrReviewGuestLabel => 'Khách';

  @override
  String get qrReviewPhoneLabel => 'SĐT';

  @override
  String get qrReviewNoteLabel => 'Ghi chú';

  @override
  String get qrReviewPriceChanged =>
      'Giá đã thay đổi so với lúc khách gửi. Hãy đối chiếu với khách trước khi duyệt.';

  @override
  String qrReviewRequestedItemsTitle(int count) {
    return 'Món khách yêu cầu ($count)';
  }

  @override
  String get qrReviewSubmittedPriceLabel => 'Giá lúc gửi';

  @override
  String get qrReviewApprovedAmountLabel => 'Đã duyệt';

  @override
  String get qrReviewActionSectionTitle => 'Thao tác khi duyệt';

  @override
  String get qrReviewActionLabel => 'Hành động';

  @override
  String get qrReviewActionNewTakeaway => 'Tạo đơn mang đi mới và gửi bếp';

  @override
  String get qrReviewActionOpenSession => 'Mở phiên bàn mới và tạo đơn';

  @override
  String get qrReviewActionNewOrder => 'Tạo đơn cho phiên bàn hiện tại';

  @override
  String get qrReviewActionAppendOrder =>
      'Thêm món vào đơn hiện tại (giữ món cũ)';

  @override
  String get qrReviewSessionLabel => 'Phiên bàn';

  @override
  String get qrReviewCurrentOrderLabel => 'Đơn hiện tại';

  @override
  String get qrReviewNoPriorSessionWarn =>
      'Khi khách gửi chưa có phiên bàn. Cần xác nhận yêu cầu này thuộc đúng lượt khách hiện tại.';

  @override
  String get qrReviewExpiredWarn => 'Yêu cầu đã hết hạn, không thể duyệt.';

  @override
  String get qrReviewLocalBlockedWarn =>
      'Đơn hoặc phiên bàn đang có thao tác khác cần xử lý. Hãy kiểm tra lại sau.';

  @override
  String get qrReviewNoPermissionWarn =>
      'Bạn chưa có đủ quyền hoặc tính năng để duyệt yêu cầu này.';

  @override
  String get qrReviewConfirmPartialTakeaway =>
      'Đã kiểm tra món nhận, giá và tên khách nhận';

  @override
  String get qrReviewConfirmFullTakeaway =>
      'Đã kiểm tra món, giá và tên khách nhận';

  @override
  String get qrReviewConfirmPartialOpenSession =>
      'Đã kiểm tra món nhận, giá và đúng khách; đồng ý mở phiên';

  @override
  String get qrReviewConfirmFullOpenSession =>
      'Đã kiểm tra món, giá và đúng khách; đồng ý mở phiên';

  @override
  String get qrReviewConfirmPartialSession =>
      'Đã kiểm tra món nhận, giá và đúng phiên bàn';

  @override
  String get qrReviewConfirmFullSession =>
      'Đã kiểm tra món, giá và đúng phiên bàn';

  @override
  String get qrReviewRejectReasonLabel => 'Lý do từ chối';

  @override
  String get qrReviewRejectReasonHint =>
      'Ví dụ: Nhà hàng tạm hết món, xin lỗi bạn';

  @override
  String qrReviewRejectReasonPrefix(String reason) {
    return 'Lý do từ chối: $reason';
  }

  @override
  String get qrReviewUncertainWarn =>
      'Chưa xác định kết quả. Tải lại đúng yêu cầu này để kiểm tra; không gửi lại hoặc tạo đơn thay thế.';

  @override
  String get qrReviewNeedsReloadWarn =>
      'Hãy tải lại yêu cầu, kiểm tra thay đổi rồi xác nhận lại trước khi gửi.';

  @override
  String get qrReviewReloadBtn => 'Tải lại yêu cầu QR';

  @override
  String get qrReviewConfirmRejectBtn => 'Xác nhận từ chối';

  @override
  String get qrReviewRejectBtn => 'Từ chối yêu cầu';

  @override
  String get qrReviewApprovedPartialSnack =>
      'Đã duyệt một phần yêu cầu QR; khách sẽ thấy lý do món không nhận.';

  @override
  String get qrReviewApprovedTakeawaySnack => 'Đã duyệt và tạo đơn mang đi.';

  @override
  String get qrReviewApprovedTableSnack =>
      'Đã duyệt yêu cầu QR và cập nhật đơn.';

  @override
  String qrReviewApprovePartialBtn(int accepted, int total) {
    return 'Duyệt $accepted/$total món';
  }

  @override
  String get qrReviewApproveBtn => 'Duyệt yêu cầu';

  @override
  String qrReviewExcludedPrefix(String reason) {
    return 'Không nhận: $reason';
  }

  @override
  String get qrMsgDraftNotSubmitted =>
      'Đơn tại bàn chưa xác nhận. Hãy xác nhận đơn bằng luồng nhân viên rồi tải lại yêu cầu QR.';

  @override
  String get qrMsgExpired => 'Yêu cầu QR đã hết hạn.';

  @override
  String get qrMsgSessionChanged =>
      'Phiên bàn đã thay đổi. Không gắn yêu cầu cũ vào lượt khách mới.';

  @override
  String get qrMsgCheckoutInProgress =>
      'Bàn đang thanh toán; không nhận thêm món.';

  @override
  String get qrMsgUnavailable =>
      'QR của bàn hoặc quyền lợi gọi món hiện không còn hợp lệ.';

  @override
  String get qrMsgContextChanged =>
      'Giá, món còn bán hoặc ngữ cảnh bàn đã thay đổi. Hãy tải lại và xác nhận lại.';

  @override
  String get qrMsgLineUnavailable =>
      'Có món vừa hết. Đã tải lại; hãy kiểm tra các món được bỏ rồi duyệt lại.';

  @override
  String get qrMsgApprovalEmpty =>
      'Đã bỏ hết món. Hãy từ chối yêu cầu thay vì duyệt.';

  @override
  String get qrMsgExcludedInvalid =>
      'Danh sách món bỏ không khớp yêu cầu. Hãy tải lại rồi chọn lại.';

  @override
  String get qrMsgConcurrentUpdate =>
      'Yêu cầu QR đã được cập nhật. Hãy tải lại để kiểm tra.';

  @override
  String get qrMsgNotFound =>
      'Không tìm thấy yêu cầu QR hoặc bạn không có quyền xem.';

  @override
  String get qrMsgInvalidTransition =>
      'Yêu cầu QR đã được xử lý hoặc không còn ở trạng thái chờ duyệt. Hãy tải lại để kiểm tra.';

  @override
  String get qrMsgForbidden => 'Bạn chưa có đủ quyền để duyệt yêu cầu này.';

  @override
  String get qrMsgOrderingDisabled => 'Nhà hàng đã tắt gọi món qua QR.';

  @override
  String get qrMsgFinancialObligations =>
      'Bàn đang thanh toán hoặc đã có nghĩa vụ thanh toán; không nhận thêm món.';

  @override
  String get qrMsgAllUnavailable =>
      'Tất cả món đều đã hết hoặc ngừng bán, chỉ có thể từ chối.';

  @override
  String get qrMsgNotEligible => 'Yêu cầu hiện chưa đủ điều kiện duyệt.';

  @override
  String qrMsgUnhandledCode(String code) {
    return 'Chưa thể xử lý yêu cầu ($code).';
  }

  @override
  String get qrUnavailNotInMenu => 'Không còn trong thực đơn';

  @override
  String get qrUnavailNotForSale => 'Không còn bán';

  @override
  String get staffErrNoCreatePermission =>
      'Không có quyền tạo nhân viên với vai trò này.';

  @override
  String get staffErrInvalidInfo => 'Thông tin nhân viên không hợp lệ.';

  @override
  String get staffErrSessionChanged => 'Phiên làm việc đã thay đổi.';

  @override
  String get staffErrUnknown => 'Lỗi không xác định';

  @override
  String get staffErrNoUpdatePermission => 'Không có quyền sửa nhân viên này.';

  @override
  String get staffErrInvalidRole => 'Vai trò không hợp lệ.';

  @override
  String get staffErrNoChanges => 'Chưa có thay đổi để lưu.';

  @override
  String get staffErrNoStatusPermission =>
      'Không có quyền đổi trạng thái nhân viên này.';

  @override
  String get staffErrReasonRequired => 'Lý do bắt buộc, tối đa 500 ký tự.';

  @override
  String get staffErrDeleteNotReady => 'Chức năng xóa nhân viên chưa sẵn sàng.';

  @override
  String get staffErrNoDeletePermission => 'Không có quyền xóa nhân viên này.';

  @override
  String get staffErrReasonMax => 'Lý do tối đa 500 ký tự.';

  @override
  String get staffErrNoPermManage => 'Không có quyền phân quyền nhân viên.';

  @override
  String get staffErrInvalidPermTarget =>
      'Dữ liệu hoặc đối tượng phân quyền không hợp lệ.';

  @override
  String get staffErrPermNotReady =>
      'Chưa tải xong cấu hình đúng nhân viên hoặc không còn quyền lưu.';

  @override
  String get staffErrPermMismatch => 'Dữ liệu phản hồi không đúng nhân viên.';

  @override
  String get staffPermSaveSuccess => 'Cập nhật phân quyền thành công!';

  @override
  String get staffSaveSuccess => 'Đã lưu thay đổi nhân viên.';

  @override
  String staffDeleteSuccess(String name) {
    return 'Đã xóa vĩnh viễn nhân viên \"$name\".';
  }

  @override
  String get staffProtectedSelf =>
      'Tài khoản của bạn: không tự đổi vai trò, trạng thái hay quyền.';

  @override
  String get staffProtectedOwner => 'Chủ nhà hàng: tài khoản được bảo vệ.';

  @override
  String get staffProtectedSuperAdmin =>
      'Quản trị hệ thống: tài khoản được bảo vệ.';

  @override
  String get staffProtectedManager =>
      'Chỉ chủ nhà hàng mới quản lý được tài khoản quản lý.';

  @override
  String get staffProtectedNoRight =>
      'Bạn chưa được cấp quyền thao tác với tài khoản này.';

  @override
  String get staffProtectedCustomRole =>
      'Vai trò tùy chỉnh: không chỉnh sửa tại đây.';

  @override
  String get staffErrLoadDetail => 'Không thể tải chi tiết nhân viên.';

  @override
  String get staffNoAccess => 'Bạn không có quyền truy cập quản lý nhân viên.';

  @override
  String get staffNoAccessHint =>
      'Chỉ chủ quán hoặc người được cấp quyền mới xem được màn này.';

  @override
  String get staffAdd => 'Thêm nhân viên';

  @override
  String get staffSearchHint => 'Tìm tên, email hoặc số điện thoại';

  @override
  String get staffLimitUnlimited => 'Không giới hạn';

  @override
  String staffActiveLimitNotice(String limit) {
    return 'Giới hạn nhân viên hoạt động: $limit (không tính chủ nhà hàng).';
  }

  @override
  String get staffReloadRoles => 'Tải lại vai trò';

  @override
  String get staffListTitle => 'Danh sách nhân viên';

  @override
  String staffResultsCount(int count) {
    return '$count kết quả';
  }

  @override
  String get staffEmptyFilter => 'Không có nhân viên phù hợp bộ lọc.';

  @override
  String staffEmptySearch(String query) {
    return 'Không có nhân viên khớp “$query”.';
  }

  @override
  String get staffEmptyFilterHint => 'Thử từ khóa khác, hoặc xóa bộ lọc.';

  @override
  String get staffClearSearchAndFilter => 'Xóa tìm kiếm và bộ lọc';

  @override
  String get staffEmptyList => 'Chưa có nhân viên nào.';

  @override
  String get staffEmptyListHint =>
      'Thêm nhân viên để họ đăng nhập và làm việc theo vai trò.';

  @override
  String staffShowingAll(int count) {
    return 'Đã hiển thị tất cả $count nhân viên';
  }

  @override
  String staffActionsTooltip(String name) {
    return 'Thao tác cho $name';
  }

  @override
  String get staffActionDetail => 'Chi tiết';

  @override
  String get staffWaitingRoles => 'Đang chờ tải vai trò';

  @override
  String get staffActionPermissions => 'Phân quyền';

  @override
  String get staffActionDisable => 'Vô hiệu hóa';

  @override
  String get staffActionEnable => 'Kích hoạt lại';

  @override
  String get staffActionDeletePermanent => 'Xóa vĩnh viễn';

  @override
  String get staffActionDeleteSubtitle =>
      'Xóa hẳn thông tin cá nhân, không thể khôi phục';

  @override
  String get staffInfoSubtitle => 'Thông tin nhân viên';

  @override
  String get staffNoPhone => 'Chưa có số điện thoại';

  @override
  String get staffLastLoginLabel => 'Đăng nhập cuối';

  @override
  String get staffCreatedAtLabel => 'Ngày tạo';

  @override
  String get staffUpdatedAtLabel => 'Cập nhật';

  @override
  String get staffNeverLoggedIn => 'Chưa đăng nhập';

  @override
  String get staffStatusActive => 'Hoạt động';

  @override
  String get staffStatusDisabled => 'Đã vô hiệu hóa';

  @override
  String staffLastLoginPrefix(String date) {
    return 'Đăng nhập cuối $date';
  }

  @override
  String get staffFilterTitle => 'Bộ lọc và sắp xếp';

  @override
  String get staffRoleLabel => 'Vai trò';

  @override
  String get staffAllRoles => 'Tất cả vai trò';

  @override
  String get staffStatusLabel => 'Trạng thái';

  @override
  String get staffAllStatuses => 'Tất cả trạng thái';

  @override
  String get staffSortName => 'Tên';

  @override
  String get staffCreateTitle => 'Thêm nhân viên mới';

  @override
  String get staffSelectRoleError => 'Vui lòng chọn vai trò';

  @override
  String get staffFullNameRequiredLabel => 'Họ và tên *';

  @override
  String get staffFullNameHint => 'Nhập tên nhân viên';

  @override
  String get staffFullNameEmptyError => 'Họ và tên không được để trống';

  @override
  String get staffEmailRequiredLabel => 'Email *';

  @override
  String get staffEmailEmptyError => 'Email không được để trống';

  @override
  String get staffEmailInvalidError => 'Email không hợp lệ';

  @override
  String get staffPhoneHintOptional => '0900000000 (Tùy chọn)';

  @override
  String get staffRoleRequiredLabel => 'Vai trò *';

  @override
  String get staffRoleHelper =>
      'Quyền mặc định lấy theo vai trò; có thể chỉnh riêng trong Phân quyền.';

  @override
  String get staffInitPasswordRequiredLabel => 'Mật khẩu khởi tạo *';

  @override
  String get staffInitPasswordHint => 'Nhập mật khẩu (8-100 ký tự)';

  @override
  String get staffPasswordEmptyError => 'Mật khẩu không được để trống';

  @override
  String get staffPasswordLengthError => 'Mật khẩu phải từ 8 đến 100 ký tự';

  @override
  String get staffCreateSubmitBtn => 'Tạo nhân viên';

  @override
  String get staffEditTitle => 'Cập nhật nhân viên';

  @override
  String get staffPhoneClearHint => 'Xóa để bỏ số điện thoại';

  @override
  String get staffRoleChangeWarning =>
      'Đổi vai trò sẽ xóa các quyền đã chỉnh riêng cho nhân viên này.';

  @override
  String get staffSessionLogoutWarning =>
      'Đổi email hoặc vai trò sẽ đăng xuất nhân viên khỏi các thiết bị.';

  @override
  String get staffSaveChangesBtn => 'Lưu thay đổi';

  @override
  String get staffToggleDisableTitle => 'Vô hiệu hóa nhân viên';

  @override
  String get staffToggleEnableTitle => 'Kích hoạt lại nhân viên';

  @override
  String staffToggleDisableConfirm(String name) {
    return 'Bạn có chắc chắn muốn vô hiệu hóa tài khoản của \"$name\"?';
  }

  @override
  String staffToggleEnableConfirm(String name) {
    return 'Kích hoạt lại tài khoản cho \"$name\" để cho phép truy cập lại hệ thống.';
  }

  @override
  String get staffDisableReasonLabel => 'Lý do vô hiệu hóa *';

  @override
  String get staffDisableReasonHint =>
      'Nhập lý do (ví dụ: Nhân viên đã nghỉ việc)';

  @override
  String get staffDisableReasonEmptyError => 'Vui lòng nhập lý do vô hiệu hóa';

  @override
  String get staffDisableReasonMaxError => 'Lý do không quá 500 ký tự';

  @override
  String get staffDeleteTitle => 'Xóa vĩnh viễn nhân viên';

  @override
  String get staffDeleteWarningMain =>
      'Hành động này xóa vĩnh viễn thông tin cá nhân và quyền truy cập của nhân viên, không thể khôi phục. Lịch sử đơn hàng và thu chi vẫn được giữ lại.';

  @override
  String get staffDeleteWarningSub =>
      'Email và 1 suất nhân viên sẽ được giải phóng ngay. Nếu chỉ muốn tạm ngưng để mở lại sau, hãy chọn Vô hiệu hóa.';

  @override
  String get staffDeleteReasonLabel => 'Lý do xóa (không bắt buộc)';

  @override
  String get staffDeleteReasonHint => 'Ví dụ: Nhân viên đã nghỉ việc';

  @override
  String get staffDeleting => 'Đang xóa…';

  @override
  String get staffPermDiscardTitle => 'Bỏ thay đổi chưa lưu?';

  @override
  String get staffPermDiscardBody =>
      'Các quyền vừa bật hoặc tắt sẽ không được áp dụng.';

  @override
  String get staffPermKeepEditing => 'Tiếp tục sửa';

  @override
  String staffPermHeaderCount(String role, int enabled, int total) {
    return '$role · Đang có $enabled/$total quyền';
  }

  @override
  String get staffPermLoadError => 'Chưa tải được danh sách quyền.';

  @override
  String staffPermDefaultNotice(String role) {
    return 'Quyền mặc định lấy theo vai trò $role. Bật hoặc tắt bên dưới để điều chỉnh riêng cho nhân viên này.';
  }

  @override
  String get staffPermSearchHint => 'Tìm quyền, ví dụ: hủy đơn';

  @override
  String get staffPermSearchEmpty => 'Không tìm thấy quyền phù hợp.';

  @override
  String staffPermUnsavedCount(int count) {
    return '$count thay đổi chưa lưu';
  }

  @override
  String get staffPermResetToRole => 'Khôi phục theo vai trò';

  @override
  String get staffPermSaving => 'Đang lưu…';

  @override
  String staffPermSaveCount(int count) {
    return 'Lưu $count thay đổi';
  }

  @override
  String staffPermGroupAll(int total) {
    return 'Có tất cả $total quyền';
  }

  @override
  String staffPermGroupNone(int total) {
    return 'Chưa có quyền nào trong $total quyền';
  }

  @override
  String staffPermGroupSome(int enabled, int total) {
    return 'Có $enabled/$total quyền';
  }

  @override
  String get staffPermEnableGroup => 'Bật cả nhóm';

  @override
  String get staffPermDisableGroup => 'Tắt cả nhóm';

  @override
  String get staffPermCustomGrant => 'Thêm riêng cho nhân viên này';

  @override
  String get staffPermCustomDeny => 'Đã tắt riêng cho nhân viên này';

  @override
  String get staffPermUnsavedBadge => 'Chưa lưu';

  @override
  String get staffPermCannotGrant =>
      'Bạn chưa có quyền này nên không thể cấp cho người khác.';

  @override
  String get commonDiscardChanges => 'Bỏ thay đổi';

  @override
  String get authPhoneLabel => 'Số điện thoại';

  @override
  String get commonSortBy => 'Sắp xếp theo';

  @override
  String get commonOrder => 'Thứ tự';

  @override
  String get commonAscending => 'Tăng dần';

  @override
  String get commonDescending => 'Giảm dần';

  @override
  String get commonAll => 'Tất cả';

  @override
  String get commonReset => 'Đặt lại';

  @override
  String get commonApply => 'Áp dụng';

  @override
  String get reportGranularityDay => 'Theo ngày';

  @override
  String get reportGranularityMonth => 'Theo tháng';

  @override
  String get reportSourceCashier => 'Thu ngân';

  @override
  String get reportSourceWaiter => 'Nhân viên';

  @override
  String get reportSourceQrStatic => 'QR tĩnh';

  @override
  String get reportSourceQrTable => 'QR tại bàn';

  @override
  String get reportPresetToday => 'Hôm nay';

  @override
  String get reportPresetYesterday => 'Hôm qua';

  @override
  String get reportPresetLast7Days => '7 ngày qua';

  @override
  String get reportPresetLast30Days => '30 ngày qua';

  @override
  String get reportPresetThisMonth => 'Tháng này';

  @override
  String get reportQuickSelect => 'Chọn nhanh';

  @override
  String get marginErrLoadReport => 'Chưa tải được báo cáo. Vui lòng thử lại.';

  @override
  String get marginNoAccessTitle =>
      'Chưa có quyền xem giá vốn và lãi tham chiếu.';

  @override
  String get marginNoAccessHint =>
      'Tài khoản cần quyền xem đơn, xem báo cáo chi tiết và nhà hàng cần các tính năng tương ứng trong gói đang hiệu lực.';

  @override
  String get marginAccessDeniedDefault => 'Chưa thể truy cập báo cáo giá vốn.';

  @override
  String get marginRetryAccess => 'Kiểm tra lại quyền truy cập';

  @override
  String get marginTabOverview => 'Tổng quan';

  @override
  String get marginTabOrders => 'Đơn đối chiếu';

  @override
  String get marginDisclaimer =>
      'Lãi tham chiếu dựa trên giá đã chốt khi nhận món, chưa phản ánh đầy đủ hao hụt, hoàn tiền và chi phí vận hành. Đây không phải giá vốn thực tế hay lợi nhuận ròng.';

  @override
  String marginHeaderTimezone(String tz) {
    return 'Múi giờ: $tz';
  }

  @override
  String marginHeaderCurrency(String currency) {
    return 'Tiền tệ: $currency';
  }

  @override
  String marginHeaderGeneratedAt(String time) {
    return 'Tạo lúc: $time';
  }

  @override
  String get marginStaleNotice =>
      'Dữ liệu lần tải trước. Cần cập nhật để đối soát kết quả mới nhất.';

  @override
  String get marginLoading => 'Đang tải báo cáo…';

  @override
  String get marginUnknownAmount => 'Chưa xác định';

  @override
  String get marginNotApplicable => 'Không áp dụng';

  @override
  String get marginCoverageComplete => 'Đủ giá vốn';

  @override
  String get marginCoveragePartial => 'Một phần đủ giá vốn';

  @override
  String get marginCoverageUnavailable => 'Chưa đủ giá vốn';

  @override
  String get marginCoverageNoData => 'Chưa có đơn hoàn tất';

  @override
  String get marginFilterAllOrders => 'Tất cả đơn';

  @override
  String get marginFilterMissingCost => 'Thiếu giá vốn';

  @override
  String get marginSortCompletedAt => 'Thời điểm hoàn tất';

  @override
  String get marginSortNetSales => 'Doanh số thuần';

  @override
  String get marginSortRefCost => 'Giá vốn tham chiếu';

  @override
  String get marginSortRefMargin => 'Lãi tham chiếu';

  @override
  String get marginIssueIncomplete => 'Chưa cấu hình đủ giá vốn';

  @override
  String get marginIssueUnavailable => 'Chưa có nguồn giá vốn';

  @override
  String get marginIssueLegacy => 'Đơn cũ chưa có snapshot giá vốn';

  @override
  String get marginIssueNoEligible => 'Không có dòng món được xét';

  @override
  String marginIssueOther(String code) {
    return 'Dữ liệu giá vốn cần đối soát ($code)';
  }

  @override
  String get marginCoverageLevelTitle => 'Mức độ đủ giá vốn';

  @override
  String get marginCoveragePercentSemantics => 'Tỷ lệ đơn đủ giá vốn';

  @override
  String marginCoveragePercentLabel(String percent) {
    return 'Tỷ lệ đơn đủ giá vốn: $percent';
  }

  @override
  String marginCoverageCounts(int costed, int excluded) {
    return 'Đủ giá vốn: $costed · Bị loại: $excluded';
  }

  @override
  String get marginCoveragePartialNote =>
      'Đơn thiếu giá vốn vẫn thuộc tổng toàn bộ đơn, nhưng không được tính vào lãi tham chiếu.';

  @override
  String get marginCoverageNoDataNote =>
      'Chưa có đơn hoàn tất trong bộ lọc này. Các tổng bằng 0 và tỷ lệ không áp dụng.';

  @override
  String marginIssueChipText(String label, int orders, int items) {
    return '$label · $orders đơn · $items dòng';
  }

  @override
  String get marginMultipleIssuesNote =>
      'Một đơn có thể có nhiều nguyên nhân; không cộng số đơn ở các nguyên nhân với nhau.';

  @override
  String get marginViewMissingCostBtn => 'Xem đơn thiếu giá vốn';

  @override
  String get marginDateRangeHelp =>
      'Chọn khoảng ngày hoàn tất (tối đa 366 ngày)';

  @override
  String marginDateRangeDisplay(String from, String to, int days) {
    return '$from – $to ($days ngày)';
  }

  @override
  String get marginCurrencyLabel => 'Mã tiền tệ';

  @override
  String get marginCurrencyHint => 'Mặc định nhà hàng';

  @override
  String get marginServiceTypeLabel => 'Loại phục vụ';

  @override
  String get marginSourceChannelLabel => 'Kênh tạo đơn';

  @override
  String get marginMoreFilters => 'Bộ lọc khác';

  @override
  String marginMoreFiltersCount(int count) {
    return 'Bộ lọc khác ($count đang chọn)';
  }

  @override
  String get marginDirtyFilters => 'Có thay đổi chưa áp dụng';

  @override
  String get marginDirectionDescTooltip => 'Đang giảm dần · bấm để tăng dần';

  @override
  String get marginDirectionAscTooltip => 'Đang tăng dần · bấm để giảm dần';

  @override
  String marginOrdersCardTitle(String currency) {
    return 'Đơn đối chiếu ($currency)';
  }

  @override
  String marginOrdersCountRange(int count, String from, String to) {
    return '$count đơn · $from – $to';
  }

  @override
  String get marginOrdersEmpty => 'Không có đơn phù hợp với bộ lọc này.';

  @override
  String marginOrdersShowingAll(int count) {
    return 'Đã hiển thị tất cả $count đơn';
  }

  @override
  String get marginColOrderCompleted => 'Đơn / Hoàn tất';

  @override
  String get marginColServiceSource => 'Phục vụ / Nguồn';

  @override
  String get marginColCost => 'Giá vốn';

  @override
  String get marginColMarginRate => 'Tỷ lệ lãi';

  @override
  String get marginColCoverage => 'Độ đủ giá vốn';

  @override
  String get marginReconcileDetailBtn => 'Chi tiết đối chiếu';

  @override
  String marginDetailTitle(String code) {
    return 'Đối chiếu $code';
  }

  @override
  String marginDetailCompletedAt(String time) {
    return 'Hoàn tất: $time';
  }

  @override
  String marginDetailCostedLines(int costed, int eligible) {
    return 'Dòng đủ giá vốn: $costed/$eligible dòng được xét.';
  }

  @override
  String get marginDetailSalesStructure => 'Cơ cấu doanh số';

  @override
  String get marginDetailCostAndMargin => 'Giá vốn & lãi tham chiếu';

  @override
  String get marginDetailMinusRefCost => '− Giá vốn tham chiếu';

  @override
  String get marginDetailEqRefMargin => '= Lãi tham chiếu';

  @override
  String get marginDetailMissingCauses => 'Nguyên nhân thiếu giá vốn';

  @override
  String marginDetailIssueLines(String code, int items) {
    return '$code · $items dòng';
  }

  @override
  String get marginDetailSnapshotNote =>
      'Giá tham chiếu được chốt khi nhận món. Thay đổi giá hiện tại không bổ sung lại dữ liệu giá vốn cho đơn cũ.';

  @override
  String marginSeriesTitle(String currency) {
    return 'Xu hướng nhóm đủ giá vốn ($currency)';
  }

  @override
  String get marginSeriesViewChart => 'Xem biểu đồ';

  @override
  String get marginSeriesViewTable => 'Xem bảng';

  @override
  String get marginSeriesEmpty => 'Chưa có dữ liệu xu hướng trong kỳ này.';

  @override
  String get marginSeriesFooterNote =>
      'Tỷ lệ tổng nằm ở phần Tổng quan; không lấy trung bình tỷ lệ các kỳ.';

  @override
  String get marginSeriesChartSemantics =>
      'Biểu đồ giá vốn và lãi tham chiếu. Chọn Xem bảng để đọc từng kỳ.';

  @override
  String get marginSeriesTouchHint =>
      'Chạm hoặc rê chuột lên biểu đồ để xem từng kỳ.';

  @override
  String marginSeriesMonthLabel(String bucket) {
    return 'Tháng $bucket';
  }

  @override
  String marginSeriesDayLabel(String date) {
    return 'Ngày $date';
  }

  @override
  String marginSeriesDetailCounts(int completed, int costed) {
    return 'Hoàn tất: $completed đơn · Đủ giá vốn: $costed đơn';
  }

  @override
  String get marginSeriesPeriodRate => 'Tỷ lệ lãi của kỳ';

  @override
  String get marginSeriesColPeriod => 'Kỳ';

  @override
  String get marginSeriesColCostedCompleted => 'Đủ giá / hoàn tất';

  @override
  String get marginSummaryCoveredTitle => 'Các đơn đủ giá vốn';

  @override
  String get marginSummaryCoveredSubtitle =>
      'Chỉ tính những đơn có đủ giá vốn của mọi dòng món không hủy.';

  @override
  String get marginSummaryCoveredNetSales => 'Doanh số thuần đủ giá vốn';

  @override
  String marginSummaryCoveredOrderCount(int count) {
    return '$count đơn đủ giá vốn';
  }

  @override
  String get marginSummaryCoveredNetSalesTooltip =>
      'Tiền hàng trừ giảm giá của các đơn đủ giá vốn, chưa gồm thuế và phí phục vụ.';

  @override
  String get marginSummaryRefCostTooltip =>
      'Tổng giá vốn đã chốt khi nhận món, không tính lại theo giá hiện tại.';

  @override
  String get marginSummaryRefMarginTooltip =>
      'Doanh số thuần đủ giá vốn trừ giá vốn tham chiếu.';

  @override
  String get marginSummaryRefMarginRateTitle => 'Tỷ lệ lãi tham chiếu';

  @override
  String get marginSummaryRefMarginRateTooltip =>
      'Lãi chia doanh số thuần của cùng nhóm đơn đủ giá vốn, do máy chủ tính.';

  @override
  String get marginSummaryAllCompletedTitle => 'Toàn bộ đơn hoàn tất';

  @override
  String get marginSummaryAllCompletedSubtitle =>
      'Gồm cả đơn thiếu giá vốn; dùng để đối chiếu doanh số.';

  @override
  String get marginSummaryNetSalesTooltip =>
      'Tiền hàng trừ giảm giá, chưa gồm thuế và phí phục vụ.';

  @override
  String get marginSummaryGrossSalesTitle => 'Doanh số gồm thuế/phí';

  @override
  String get marginSummaryGrossSalesTooltip =>
      'Doanh số thuần cộng thuế và phí phục vụ.';

  @override
  String get marginSummarySalesBreakdownTile => 'Cơ cấu doanh số toàn bộ đơn';

  @override
  String get marginBreakdownSubtotal => 'Tiền hàng';

  @override
  String get marginBreakdownMinusDiscount => '− Giảm giá';

  @override
  String get marginBreakdownEqNetSales => '= Doanh số thuần';

  @override
  String get marginBreakdownPlusTax => '+ Thuế';

  @override
  String get marginBreakdownPlusServiceCharge => '+ Phí phục vụ';

  @override
  String get marginBreakdownEqGrossSales => '= Doanh số gồm thuế/phí';

  @override
  String get reportDailySubtitle =>
      'Theo dõi tình hình thu tiền và doanh số theo từng ngày lịch';

  @override
  String reportGeneratedAt(String time) {
    return 'Tạo lúc $time';
  }

  @override
  String get reportCollectedTooltipDaily =>
      'Tổng tiền các giao dịch thanh toán SUCCESS theo thời điểm thu (paidAt) trong ngày.';

  @override
  String get reportCollectedTooltipRange =>
      'Tổng tiền các giao dịch thanh toán SUCCESS theo thời điểm thu (paidAt) trong khoảng.';

  @override
  String get reportCompletedSalesTitle => 'Doanh số đơn hoàn tất';

  @override
  String get reportCompletedSalesTooltipDaily =>
      'Tổng giá trị các đơn COMPLETED theo thời điểm hoàn tất (completedAt) trong ngày.';

  @override
  String get reportCompletedSalesTooltipRange =>
      'Tổng giá trị các đơn COMPLETED theo thời điểm hoàn tất (completedAt) trong khoảng.';

  @override
  String reportCompletedCountText(int count) {
    return '$count đơn hoàn tất';
  }

  @override
  String get reportCompletedOrdersTooltip =>
      'Số lượng đơn COMPLETED theo completedAt.';

  @override
  String reportCreatedCancelledDaily(int created, int cancelled) {
    return 'Khởi tạo: $created | Đã hủy: $cancelled';
  }

  @override
  String reportCreatedCancelledRange(int created, int cancelled) {
    return 'Khởi tạo: $created · Đã hủy: $cancelled';
  }

  @override
  String get reportAvgCompletedOrderTitle => 'Giá trị TB / đơn hoàn tất';

  @override
  String get reportAvgCompletedOrderTooltip =>
      'Giá trị trung bình của mỗi đơn hoàn tất do backend tính toán.';

  @override
  String reportPaidOrdersCount(int count) {
    return '$count đơn có phát sinh thu tiền';
  }

  @override
  String get reportDailyLoadFailed => 'Không thể tải báo cáo doanh thu ngày';

  @override
  String get reportTabTopItems => 'Món bán chạy';

  @override
  String reportDaysCountDot(int days) {
    return ' · $days ngày';
  }

  @override
  String get reportAllServiceTypes => 'Tất cả loại phục vụ';

  @override
  String get reportAllChannels => 'Tất cả kênh';

  @override
  String get reportFilterBtn => 'Lọc';

  @override
  String get reportErrLoadSummary => 'Lỗi tải tổng quan doanh thu';

  @override
  String get reportErrLoadSeries => 'Lỗi tải biểu đồ xu hướng';

  @override
  String get reportErrLoadPayments => 'Lỗi tải phương thức thanh toán';

  @override
  String get reportErrLoadTopItems => 'Lỗi tải danh sách món bán chạy';

  @override
  String get reportErrLoadOrders => 'Lỗi tải danh sách đơn đối chiếu';

  @override
  String get reportBreakdownTitle => 'Cấu thành doanh số đơn hoàn tất';

  @override
  String get reportBreakdownDiscount => 'Giảm giá';

  @override
  String get reportBreakdownTax => 'Thuế';

  @override
  String get reportBreakdownServiceCharge => 'Phí dịch vụ';

  @override
  String get reportBreakdownAvgTitle => 'Giá trị trung bình / đơn hoàn tất';

  @override
  String reportBreakdownAvgFormula(int count) {
    return '= Doanh số đơn hoàn tất ÷ $count đơn';
  }

  @override
  String get reportPaymentsTitle => 'Tiền đã thu theo phương thức';

  @override
  String get reportPaymentsEmpty => 'Chưa có phát sinh thu tiền';

  @override
  String get reportPaymentCash => 'Tiền mặt';

  @override
  String get reportPaymentTransfer => 'Chuyển khoản';

  @override
  String get reportDailyDefaultToday => 'Hôm nay (mặc định)';

  @override
  String get reportServiceTypeAll => 'Loại phục vụ: Tất cả';

  @override
  String get reportServiceDineInFull => 'Ăn tại bàn';

  @override
  String get reportSourceChannelAll => 'Kênh tạo: Tất cả';

  @override
  String get reportSourceWaiterAlt => 'Phục vụ';

  @override
  String get reportSourceQrTableAlt => 'QR bàn';

  @override
  String get reportReloadTooltip => 'Tải lại';

  @override
  String get reportFilterTitle => 'Bộ lọc báo cáo';

  @override
  String get reportFilterCloseBarrier => 'Đóng bộ lọc';

  @override
  String get reportFilterDateRange => 'Khoảng thời gian';

  @override
  String reportFilterDateRangeValue(String from, String to, int days) {
    return '$from - $to ($days ngày)';
  }

  @override
  String get reportFilterChannelLabel => 'Kênh tạo';

  @override
  String get reportFilterMaxDaysError =>
      'Khoảng ngày không được vượt quá 366 ngày.';

  @override
  String get reportBasisCreated => 'Cơ sở: Ngày tạo đơn';

  @override
  String get reportBasisCompleted => 'Cơ sở: Ngày hoàn tất';

  @override
  String get reportBasisCancelled => 'Cơ sở: Ngày hủy đơn';

  @override
  String get reportBasisPaid => 'Cơ sở: Ngày thu tiền';

  @override
  String get reportOrderStatusAll => 'Trạng thái đơn: Tất cả';

  @override
  String get reportPaymentStatusAll => 'Thanh toán: Tất cả';

  @override
  String get reportPaymentUnpaid => 'Chưa thanh toán';

  @override
  String get reportPaymentPartial => 'Thanh toán 1 phần';

  @override
  String get reportPaymentPaidFull => 'Đã thanh toán đủ';

  @override
  String get reportPaymentPartialRefund => 'Hoàn tiền 1 phần';

  @override
  String get reportPaymentRefunded => 'Đã hoàn tiền';

  @override
  String get reportSortEventAt => 'Sắp: Mốc sự kiện';

  @override
  String get reportSortTotalAmount => 'Sắp: Tổng giá trị';

  @override
  String get reportSortDescTooltip => 'Mới nhất / Lớn nhất trước';

  @override
  String get reportSortAscTooltip => 'Cũ nhất / Nhỏ nhất trước';

  @override
  String get reportOrdersEmpty =>
      'Không có đơn đối chiếu nào thỏa mãn điều kiện lọc.';

  @override
  String get reportStatusOnlyCompleted => 'Trạng thái: Hoàn tất';

  @override
  String get reportStatusOnlyCancelled => 'Trạng thái: Đã hủy';

  @override
  String get reportStatusOpenFull => 'Mới tạo (Open)';

  @override
  String get reportStatusOpen => 'Mới tạo';

  @override
  String get reportStatusConfirmed => 'Đã xác nhận';

  @override
  String get reportStatusPreparing => 'Đang chế biến';

  @override
  String get reportStatusReady => 'Sẵn sàng';

  @override
  String get reportStatusServed => 'Đã phục vụ';

  @override
  String get reportStatusCompleted => 'Hoàn tất';

  @override
  String get reportStatusCancelled => 'Đã hủy';

  @override
  String get reportColOrderCode => 'Mã đơn';

  @override
  String get reportColType => 'Loại';

  @override
  String get reportColChannel => 'Kênh';

  @override
  String get reportColPayment => 'Thanh toán';

  @override
  String get reportColTotalAmount => 'Tổng giá trị';

  @override
  String get reportColCollectedInRange => 'Tiền thu trong kỳ';

  @override
  String get reportColActions => 'Thao tác';

  @override
  String get reportViewOrderDetailTooltip => 'Xem chi tiết đơn';

  @override
  String reportMobileTotalOrder(String amount) {
    return 'Tổng đơn: $amount';
  }

  @override
  String reportMobileCollectedInRange(String amount) {
    return 'Thu trong kỳ: $amount';
  }

  @override
  String get reportPayBadgePartial => 'Một phần';

  @override
  String get reportPayBadgePaid => 'Đã thanh toán';

  @override
  String get reportPayBadgePartialRefund => 'Hoàn một phần';

  @override
  String get reportEventCreated => 'Thời điểm tạo';

  @override
  String get reportEventCompleted => 'Thời điểm hoàn tất';

  @override
  String get reportEventCancelled => 'Thời điểm hủy';

  @override
  String get reportEventPaid => 'Thu tiền gần nhất';

  @override
  String reportSeriesTitle(String currency) {
    return 'Xu hướng doanh thu ($currency)';
  }

  @override
  String get reportSeriesViewTableTooltip => 'Xem dạng bảng';

  @override
  String get reportSeriesCompletedSales => 'Doanh số hoàn tất';

  @override
  String get reportSeriesEmpty =>
      'Không có dữ liệu trong khoảng thời gian này.';

  @override
  String get reportSeriesCollectedColon => 'Tiền đã thu: ';

  @override
  String get reportSeriesCompletedColon => 'Doanh số hoàn tất: ';

  @override
  String get reportSeriesColTime => 'Mốc thời gian';

  @override
  String get reportSeriesColPayments => 'Giao dịch';

  @override
  String reportTopItemsTitle(String currency) {
    return 'Món bán chạy ($currency)';
  }

  @override
  String get reportTopItemsSortSales => 'Sắp theo: Tiền bán món';

  @override
  String get reportTopItemsSortQty => 'Sắp theo: Số lượng';

  @override
  String get reportTopItemsDescTooltip => 'Giảm dần (Cao -> Thấp)';

  @override
  String get reportTopItemsAscTooltip => 'Tăng dần (Thấp -> Cao)';

  @override
  String get reportTopItemsEmpty =>
      'Không có món nào bán được trong khoảng này.';

  @override
  String reportTopItemsShowingAll(int count) {
    return 'Đã hiển thị tất cả $count món';
  }

  @override
  String get reportTopItemsDisclaimer =>
      'Chỉ tính món trong các đơn hoàn tất. Tiền bán món không phải lợi nhuận.';

  @override
  String get reportTopItemsColName => 'Tên món';

  @override
  String get reportTopItemsColUnit => 'Đơn vị';

  @override
  String get reportTopItemsColQty => 'Số lượng bán';

  @override
  String get reportTopItemsColSales => 'Tiền bán món';

  @override
  String get reportTopItemsColOrderCount => 'Số đơn có món';

  @override
  String reportTopItemsOrderCountVal(int count) {
    return '$count đơn';
  }

  @override
  String reportTopItemsMobileSold(String qty, String unit, int orders) {
    return 'Đã bán: $qty $unit ($orders đơn)';
  }

  @override
  String get cashbookErrLoad => 'Chưa tải được sổ thu chi. Vui lòng thử lại.';

  @override
  String get cashbookNoAccess =>
      'Chưa có quyền xem sổ thu chi. Tài khoản cần quyền xem sổ thu chi và gói đang hiệu lực có báo cáo chi tiết.';

  @override
  String get cashbookRecordExpenseTitle => 'Ghi nhận khoản chi';

  @override
  String cashbookTimezonePrefix(String tz) {
    return 'Giờ $tz';
  }

  @override
  String get cashbookEntryIncome => 'Thu';

  @override
  String get cashbookEntryExpense => 'Chi';

  @override
  String get cashbookStatusPosted => 'Hiệu lực';

  @override
  String get cashbookStatusVoided => 'Đã hủy';

  @override
  String get cashbookUnknownCurrencyBadge => 'Chưa rõ tiền tệ';

  @override
  String get cashbookPagerRowsHint => 'Số dòng';

  @override
  String cashbookPagerRowsItem(int size) {
    return '$size dòng';
  }

  @override
  String get cashbookPagerPrev => 'Trang trước';

  @override
  String get cashbookPagerNext => 'Trang sau';

  @override
  String get cashbookClearSearch => 'Xóa tìm kiếm';

  @override
  String get cashbookFilterTitle => 'Bộ lọc sổ thu chi';

  @override
  String get cashbookPresetLastMonth => 'Tháng trước';

  @override
  String cashbookRangeWithDays(String range, int days) {
    return '$range ($days ngày)';
  }

  @override
  String get cashbookDateRangeHelper =>
      'Theo ngày của nhà hàng, tối đa 366 ngày.';

  @override
  String get cashbookCurrencySection => 'Tiền tệ';

  @override
  String get cashbookCurrencyHelper =>
      'Để trống để dùng tiền tệ hiện tại của nhà hàng.';

  @override
  String get cashbookEntriesCardTitle => 'Giao dịch thu chi';

  @override
  String get cashbookEntriesCardSubtitle =>
      'Thu từ thanh toán thành công và phiếu chi còn hiệu lực';

  @override
  String cashbookEntriesShowingAll(int count) {
    return 'Đã hiển thị tất cả $count giao dịch';
  }

  @override
  String get cashbookSourceOrderFallback => 'Đơn hàng';

  @override
  String get cashbookSourceReceiptFallback => 'Phiếu nhập';

  @override
  String get cashbookCategoryLabel => 'Danh mục';

  @override
  String get cashbookAllCategories => 'Tất cả danh mục';

  @override
  String get cashbookMethodLabel => 'Phương thức';

  @override
  String get cashbookSearchHint => 'Tìm mã (OD, PG, PC), người nhận, ghi chú…';

  @override
  String get cashbookClearFilterBtn => 'Bỏ lọc';

  @override
  String get cashbookFilterEntriesTitle => 'Lọc giao dịch';

  @override
  String get cashbookDoneBtn => 'Xong';

  @override
  String get cashbookSearchEntriesTooltip => 'Tìm giao dịch';

  @override
  String get cashbookSummaryIncomeTitle => 'Tổng thu';

  @override
  String cashbookSummaryIncomeCaption(int count) {
    return '$count giao dịch thu';
  }

  @override
  String get cashbookSummarySaleIncome => 'Thu bán hàng';

  @override
  String get cashbookSummaryExpenseTitle => 'Tổng chi';

  @override
  String cashbookSummaryExpenseCaption(int count) {
    return '$count phiếu chi hiệu lực';
  }

  @override
  String get cashbookSummaryReceiptExpense => 'Chi nhập hàng (có phiếu nhập)';

  @override
  String get cashbookSummaryOtherExpense => 'Chi khác';

  @override
  String get cashbookSummaryNetTitle => 'Chênh lệch thu chi';

  @override
  String get cashbookSummaryNetCaption => 'Tổng thu trừ tổng chi trong kỳ';

  @override
  String get cashbookSummaryNetTooltip =>
      'Chỉ là dòng tiền vào trừ dòng tiền ra đã ghi sổ. Không phải lợi nhuận hay số dư quỹ.';

  @override
  String get cashbookGranularityDay => 'Ngày';

  @override
  String get cashbookGranularityMonth => 'Tháng';

  @override
  String get cashbookSeriesNetLabel => 'Chênh lệch';

  @override
  String get cashbookSeriesTitleByDay => 'Dòng tiền theo ngày';

  @override
  String get cashbookSeriesTitleByMonth => 'Dòng tiền theo tháng';

  @override
  String cashbookSeriesUnitPrefix(String currency) {
    return 'Đơn vị: $currency';
  }

  @override
  String get cashbookSeriesViewTableTooltip => 'Xem bảng số liệu';

  @override
  String get cashbookSeriesEmpty => 'Chưa có giao dịch thu chi trong kỳ này.';

  @override
  String get cashbookSeriesChartSemantics =>
      'Biểu đồ thu chi theo kỳ. Chọn Xem bảng số liệu để đọc số.';

  @override
  String get cashbookSeriesTouchHint =>
      'Chạm hoặc rê chuột lên cột để xem chi tiết kỳ.';

  @override
  String cashbookSeriesIncomeCount(int count) {
    return 'Thu ($count)';
  }

  @override
  String cashbookSeriesExpenseCount(int count) {
    return 'Chi ($count)';
  }

  @override
  String get cashbookSeriesColTxCount => 'Số giao dịch';

  @override
  String get cashbookEntriesEmpty =>
      'Không có giao dịch nào khớp bộ lọc trong kỳ này.';

  @override
  String get cashbookColTime => 'Thời điểm';

  @override
  String get cashbookColSource => 'Nguồn';

  @override
  String get cashbookColAmount => 'Số tiền';

  @override
  String cashbookVoidSuccess(String code) {
    return 'Đã hủy phiếu chi $code.';
  }

  @override
  String get cashbookExpenseTitleFallback => 'Phiếu chi';

  @override
  String get cashbookVoidAction => 'Hủy phiếu ghi nhầm';

  @override
  String get cashbookPersonYou => 'Bạn';

  @override
  String cashbookPersonStaff(String id) {
    return 'Nhân viên $id';
  }

  @override
  String get cashbookDetailPaidAt => 'Ngày thực chi';

  @override
  String get cashbookDetailPayee => 'Người nhận';

  @override
  String get cashbookDetailRefNo => 'Mã tham chiếu';

  @override
  String get cashbookDetailLinkedSource => 'Nguồn liên kết';

  @override
  String get cashbookDetailReceiptCurrency => 'Tiền tệ phiếu nhập';

  @override
  String get cashbookDetailUnknownShort => 'Chưa rõ';

  @override
  String get cashbookDetailOpenReceipt => 'Mở phiếu nhập';

  @override
  String get cashbookDetailBookkeeping => 'Ghi sổ';

  @override
  String get cashbookDetailRecordedBy => 'Người ghi';

  @override
  String get cashbookDetailRecordedAt => 'Thời điểm ghi sổ';

  @override
  String get cashbookDetailVoidedBy => 'Người hủy';

  @override
  String get cashbookDetailVoidedAt => 'Thời điểm hủy';

  @override
  String get cashbookDetailReason => 'Lý do';

  @override
  String get cashbookVoidWarning =>
      'Phiếu giữ nguyên lịch sử nhưng không còn tính vào tổng chi. Không hoàn tiền, không thay đổi tồn kho. Báo cáo các kỳ trước có thể thay đổi. Nếu ghi sai, hãy lập phiếu thay thế sau khi hủy.';

  @override
  String get cashbookVoidReasonLabel => 'Lý do hủy *';

  @override
  String get cashbookVoidReasonHint =>
      'Ví dụ: ghi nhầm số tiền, sẽ lập phiếu thay thế';

  @override
  String get cashbookVoidDismissBtn => 'Thôi';

  @override
  String get cashbookVoidConfirmBtn => 'Xác nhận hủy';

  @override
  String cashbookCreateReplayed(String code) {
    return 'Phiếu chi $code đã được ghi nhận trước đó, không tạo trùng.';
  }

  @override
  String cashbookCreateSuccess(String code) {
    return 'Đã ghi nhận phiếu chi $code.';
  }

  @override
  String cashbookCreateReplayedVoided(String code) {
    return 'Khoản chi này đã được ghi nhận trước đó ($code) và đã bị hủy. Không tạo phiếu mới; hãy đổi nội dung nếu cần ghi lại.';
  }

  @override
  String get cashbookPickDateHelp => 'Ngày đã chi tiền';

  @override
  String get cashbookPickTimeHelp => 'Giờ đã chi tiền';

  @override
  String get cashbookRecordExpenseSubtitle =>
      'Ghi sổ khoản tiền đã trả cho nhà cung cấp, lương, điện nước…';

  @override
  String get cashbookRecordSubmitBtn => 'Ghi nhận';

  @override
  String get cashbookRecordNotice =>
      'Chỉ ghi nhận sau khi đã trả tiền. Hệ thống không thực hiện chuyển khoản.';

  @override
  String cashbookNetworkRetrySuffix(String message) {
    return '$message Bấm Ghi nhận để thử lại; hệ thống sẽ không tạo trùng.';
  }

  @override
  String get cashbookCategoryRequiredLabel => 'Danh mục chi *';

  @override
  String get cashbookCategoryLoadError =>
      'Chưa tải được danh mục. Đóng và mở lại form.';

  @override
  String get cashbookAmountRequiredLabel => 'Số tiền đã chi *';

  @override
  String get cashbookAmountHint => 'Ví dụ 1.250.000';

  @override
  String get cashbookRestaurantCurrencySuffix => 'tiền tệ nhà hàng';

  @override
  String get cashbookBankTxLabel => 'Mã giao dịch ngân hàng';

  @override
  String get cashbookBankTxHelper => 'Nên nhập để đối soát sao kê.';

  @override
  String get cashbookRefNoHelper => 'Số hóa đơn, biên nhận… (không bắt buộc)';

  @override
  String get cashbookPayeeHint => 'Nhà cung cấp, nhân viên…';

  @override
  String get cashbookPaidAtRequiredLabel => 'Thời điểm đã chi *';

  @override
  String cashbookPaidAtHelper(String zone) {
    return 'Giờ $zone. Có thể chọn ngày trước nếu ghi sổ muộn.';
  }

  @override
  String get cashbookDeviceTimezone => 'thiết bị';

  @override
  String get cashbookLinkedReceiptLabel => 'Phiếu nhập liên kết';

  @override
  String get cashbookLinkedReceiptHelper =>
      'Không bắt buộc. Tổng các phiếu chi Đã ghi không vượt quá giá trị phiếu nhập; nếu nhập nhầm cần Hủy (VOID) phiếu chi cũ trước để giải phóng hạn mức.';

  @override
  String get cashbookPickReceiptBtn => 'Chọn phiếu nhập';

  @override
  String get cashbookUnlinkReceiptTooltip => 'Bỏ liên kết';

  @override
  String cashbookReceiptSummaryLine(String value, String recorded) {
    return 'Giá trị phiếu: $value · Đã ghi chi: $recorded';
  }

  @override
  String get cashbookLegacyReceiptCurrencyNote =>
      'Phiếu cũ chưa rõ tiền tệ; khoản chi dùng tiền tệ hiện tại của nhà hàng.';

  @override
  String get cashbookUseReceiptValueBtn => 'Dùng giá trị phiếu làm số tiền';

  @override
  String get cashbookUseRemainingValueBtn => 'Dùng số tiền còn được chi';

  @override
  String cashbookReceiptRemainingPrefix(String remaining) {
    return 'Còn được chi: $remaining';
  }

  @override
  String get cashbookReceiptZeroTotalNote =>
      'Phiếu nhập 0đ không thể tạo phiếu chi';

  @override
  String get cashbookReceiptLimitReachedNote =>
      'Đã chi đủ hạn mức — cần Hủy (VOID) phiếu chi cũ trước nếu muốn ghi lại';

  @override
  String get cashbookReceiptFullyPaidBadge => 'Đã chi đủ';

  @override
  String get cashbookPaymentStatusUnpaid => 'Chưa chi';

  @override
  String get cashbookPaymentStatusPartial => 'Chi một phần';

  @override
  String cashbookPaidOfTotal(String paid, String total) {
    return 'Đã chi $paid / $total';
  }

  @override
  String get cashbookReceiptPaymentsTitle => 'Thanh toán (Sổ quỹ)';

  @override
  String get cashbookReceiptPaymentsEmpty =>
      'Chưa có khoản chi nào được ghi cho phiếu nhập này.';

  @override
  String get cashbookRecordExpenseAction => 'Ghi khoản chi';

  @override
  String get cashbookReceiptTotalLabel => 'Tổng phiếu';

  @override
  String get cashbookReceiptPaidLabel => 'Đã chi';

  @override
  String get cashbookReceiptRemainingLabel => 'Còn lại';

  @override
  String cashbookReceiptHistoryLabel(int count) {
    return 'Lịch sử các lần chi ($count)';
  }

  @override
  String get cashbookCategoryLoading => 'Đang tải danh mục chi…';

  @override
  String get cashbookReceiptsEmpty =>
      'Không có phiếu nhập đã xác nhận nào trong kỳ này.';

  @override
  String cashbookReceiptConfirmedLine(String warehouse, String date) {
    return '$warehouse · Xác nhận $date';
  }

  @override
  String cashbookReceiptValuePrefix(String value) {
    return 'Giá trị phiếu: $value';
  }

  @override
  String cashbookReceiptRecordedPrefix(String recorded, int count) {
    return 'Đã ghi chi: $recorded ($count phiếu)';
  }

  @override
  String get cashbookPickerSubtitle =>
      'Phiếu nhập đã xác nhận, lọc theo ngày xác nhận';

  @override
  String get cashbookLookbackOneYear => '1 năm';

  @override
  String cashbookLookbackDays(int days) {
    return '$days ngày';
  }

  @override
  String get cashbookPickerSearchHint => 'Tìm mã phiếu nhập';

  @override
  String get menuIngredientScopeChanged =>
      'Phiên làm việc hoặc quyền truy cập nguyên liệu đã thay đổi.';

  @override
  String get menuScopeChanged =>
      'Phiên làm việc hoặc quyền truy cập thực đơn đã thay đổi.';

  @override
  String get menuEmptyUpdate => 'Chưa có thay đổi để lưu.';

  @override
  String get menuValidationError => 'Vui lòng kiểm tra thông tin đã nhập.';

  @override
  String get menuInvalidFilterQuery =>
      'Bộ lọc hoặc từ khóa không hợp lệ (tối đa 100 ký tự).';

  @override
  String get menuActionBusy => 'Thao tác đang được xử lý. Vui lòng chờ.';

  @override
  String get menuMutationOutcomeUnknown =>
      'Chưa xác định thao tác đã được lưu hay chưa. Hãy tải lại để kiểm tra trước khi gửi lại.';

  @override
  String get menuSelectActiveGroupOnly => 'Chỉ được chọn nhóm đang hoạt động.';

  @override
  String get menuEnableItemBeforeAvailability =>
      'Món đang ngừng bán. Hãy bật món trước khi đổi tình trạng có hàng.';

  @override
  String get menuCannotMoveToInactiveGroup =>
      'Không thể chuyển món vào nhóm đã ngừng hoạt động.';

  @override
  String get menuDeleteItemTitle => 'Xóa món?';

  @override
  String get menuDeleteItemLabel => 'Xóa món';

  @override
  String menuDeleteItemMessage(String name) {
    return 'Xóa \"$name\" khỏi danh mục thực đơn? SKU vẫn được giữ và không thể dùng lại cho món khác. Hiện chưa hỗ trợ khôi phục món đã xóa.';
  }

  @override
  String get menuEnableItemTitle => 'Bật kinh doanh món?';

  @override
  String get menuDisableItemTitle => 'Ngừng kinh doanh món?';

  @override
  String menuEnableItemMessage(String name) {
    return 'Bật kinh doanh \"$name\"? Tình trạng còn hàng / hết hàng sẽ được giữ nguyên.';
  }

  @override
  String menuDisableItemMessage(String name) {
    return 'Ngừng kinh doanh \"$name\"? Tình trạng còn hàng / hết hàng sẽ được giữ nguyên.';
  }

  @override
  String get menuChangeAvailabilityTitle => 'Đổi tình trạng có hàng?';

  @override
  String menuMarkAvailableMessage(String name) {
    return 'Đánh dấu thủ công \"$name\" thành còn hàng? Thao tác này không dựa trên số lượng tồn kho.';
  }

  @override
  String menuMarkOutOfStockMessage(String name) {
    return 'Đánh dấu thủ công \"$name\" thành hết hàng? Thao tác này không dựa trên số lượng tồn kho.';
  }

  @override
  String get menuDeleteGroupTitle => 'Xóa nhóm món?';

  @override
  String get menuDeleteGroupLabel => 'Xóa nhóm';

  @override
  String menuDeleteGroupMessage(String name) {
    return 'Xóa nhóm \"$name\"? Chỉ xóa được nhóm không còn món, kể cả món đang ngừng kinh doanh. Hãy chuyển hoặc xóa các món trong nhóm trước.';
  }

  @override
  String get menuEnableGroupTitle => 'Bật nhóm món?';

  @override
  String get menuDisableGroupTitle => 'Ngừng hoạt động nhóm?';

  @override
  String menuEnableGroupMessage(String name) {
    return 'Bật nhóm \"$name\"? Các món đủ điều kiện sẽ có thể bán trở lại.';
  }

  @override
  String menuDisableGroupMessage(String name) {
    return 'Ngừng hoạt động nhóm \"$name\"? Tất cả món thuộc nhóm sẽ không thể bán, dù món đang kinh doanh và còn hàng.';
  }

  @override
  String get menuDeleteIngredientTitle => 'Xóa nguyên liệu?';

  @override
  String get menuDeleteIngredientLabel => 'Xóa nguyên liệu';

  @override
  String menuDeleteIngredientMessage(String name) {
    return 'Xóa nguyên liệu \"$name\"? SKU vẫn được giữ chỗ sau xóa mềm. Hiện chưa hỗ trợ khôi phục nguyên liệu đã xóa.';
  }

  @override
  String get menuEnableIngredientTitle => 'Bật sử dụng nguyên liệu?';

  @override
  String get menuDisableIngredientTitle => 'Ngừng sử dụng nguyên liệu?';

  @override
  String menuEnableIngredientMessage(String name) {
    return 'Bật sử dụng \"$name\"?';
  }

  @override
  String menuDisableIngredientMessage(String name) {
    return 'Ngừng sử dụng \"$name\"?';
  }

  @override
  String get menuNoAccessMessage =>
      'Bạn chưa có quyền truy cập thực đơn hoặc nguyên liệu.';

  @override
  String get menuTabItems => 'Món bán';

  @override
  String get menuTabGroups => 'Nhóm món';

  @override
  String get menuTabIngredients => 'Nguyên liệu';

  @override
  String get menuSearchIngredientHint => 'Tìm tên nguyên liệu hoặc SKU';

  @override
  String get menuSearchGroupHint => 'Tìm tên nhóm';

  @override
  String get menuSearchItemHint => 'Tìm tên món hoặc SKU';

  @override
  String menuAllIngredientsShown(int count) {
    return 'Đã hiển thị tất cả $count nguyên liệu';
  }

  @override
  String menuAllGroupsShown(int count) {
    return 'Đã hiển thị tất cả $count nhóm';
  }

  @override
  String menuAllItemsShown(int count) {
    return 'Đã hiển thị tất cả $count món';
  }

  @override
  String get menuNoFilterResults => 'Không có kết quả phù hợp với bộ lọc.';

  @override
  String get menuNoGroups => 'Chưa có nhóm món.';

  @override
  String get menuNoItems => 'Chưa có món ăn.';

  @override
  String get menuNoIngredients => 'Chưa có nguyên liệu.';

  @override
  String get menuAddFabHint => 'Dùng nút + ở góc dưới bên phải để bắt đầu.';

  @override
  String get menuActionRecipe => 'Công thức';

  @override
  String get menuActionEditInfo => 'Sửa thông tin';

  @override
  String get menuStatusActive => 'Đang kinh doanh';

  @override
  String get menuStatusInactive => 'Ngừng kinh doanh';

  @override
  String get menuActionEnableItem => 'Bật kinh doanh';

  @override
  String get menuEnableToChangeAvailability => 'Bật món để đổi có hàng';

  @override
  String get menuActionMarkOutOfStock => 'Báo hết hàng';

  @override
  String get menuActionMarkAvailable => 'Báo còn hàng';

  @override
  String get menuActionMoveGroup => 'Chuyển nhóm';

  @override
  String menuDisplayOrderLabel(int order) {
    return 'Thứ tự hiển thị: $order';
  }

  @override
  String get menuGroupActive => 'Đang hoạt động';

  @override
  String get menuGroupInactive => 'Ngừng hoạt động';

  @override
  String get menuActionEnableGroup => 'Bật nhóm';

  @override
  String get menuActionTooltip => 'Thao tác';

  @override
  String menuIngredientCostConfigured(String price, String unit) {
    return 'Giá vốn tham chiếu: $price / $unit · Đã cấu hình';
  }

  @override
  String menuIngredientRefCost(String price, String unit) {
    return 'Giá vốn tham chiếu: $price / $unit';
  }

  @override
  String get menuCostNotConfigured => 'Chưa cấu hình giá vốn';

  @override
  String get menuIngredientActive => 'Đang sử dụng';

  @override
  String get menuIngredientInactive => 'Ngừng sử dụng';

  @override
  String get menuTrackInventory => 'Theo dõi tồn kho';

  @override
  String get menuNoTrackInventory => 'Không theo dõi tồn kho';

  @override
  String menuSkuLine(String sku) {
    return 'SKU: $sku';
  }

  @override
  String get menuNotSet => 'Chưa có';

  @override
  String menuBaseUnitLine(String unit) {
    return 'Đơn vị cơ sở: $unit';
  }

  @override
  String get menuDescriptionLabel => 'Mô tả';

  @override
  String menuIngredientMetadata(
    int version,
    String createdAt,
    String updatedAt,
  ) {
    return 'Phiên bản: $version · Tạo: $createdAt · Cập nhật: $updatedAt';
  }

  @override
  String get menuReplaceDraftTitle => 'Thay thế bản đang sửa?';

  @override
  String get menuReplaceDraftMessage =>
      'Tải lại sẽ thay nội dung bạn đang sửa bằng dữ liệu mới nhất từ máy chủ.';

  @override
  String get menuKeepDraft => 'Giữ bản nháp';

  @override
  String get menuReplaceDraftConfirm => 'Thay thế bản nháp';

  @override
  String get menuSkuExistsHint =>
      'SKU có thể đang được món bán, nguyên liệu hoặc bản ghi đã xóa sử dụng.';

  @override
  String get menuAddIngredientTitle => 'Thêm nguyên liệu';

  @override
  String get menuEditIngredientTitle => 'Sửa thông tin nguyên liệu';

  @override
  String get menuCreateIngredientSubmit => 'Tạo nguyên liệu';

  @override
  String get menuSaveChanges => 'Lưu thay đổi';

  @override
  String get menuStatusPrefix => 'Trạng thái: ';

  @override
  String get menuStatusSeparateActionHint =>
      'Trạng thái được đổi bằng thao tác riêng.';

  @override
  String get menuSectionBasicInfo => 'Thông tin cơ bản';

  @override
  String get menuIngredientNameField => 'Tên nguyên liệu *';

  @override
  String get menuSkuLabel => 'SKU';

  @override
  String get menuSkuHelper => 'Tối đa 80 ký tự, tự động viết hoa.';

  @override
  String get menuBaseUnitField => 'Đơn vị cơ sở *';

  @override
  String get menuIngredientBaseUnitHelper => 'Ví dụ: g, kg, ml, lít, cái.';

  @override
  String get menuSectionCostAndTracking => 'Giá vốn và theo dõi';

  @override
  String get menuIngredientTrackInventorySubtitle =>
      'Đánh dấu nguyên liệu cần theo dõi tồn kho';

  @override
  String get menuDescriptionOptionalHelper => 'Tùy chọn, tối đa 10.000 ký tự.';

  @override
  String get menuIngredientActionsTooltip => 'Thao tác nguyên liệu';

  @override
  String get menuActionDetails => 'Chi tiết';

  @override
  String get menuActionEnableIngredient => 'Bật sử dụng';

  @override
  String get menuColIngredientName => 'Tên nguyên liệu';

  @override
  String get menuColBaseUnit => 'Đơn vị cơ sở';

  @override
  String get menuColCostPerUnit => 'Giá vốn / đơn vị';

  @override
  String get menuStatusLabel => 'Trạng thái';

  @override
  String get menuYes => 'Có';

  @override
  String get menuNo => 'Không';

  @override
  String get menuInventoryNoneFromRecipeHint =>
      'Tắt sử dụng vẫn giữ công thức và các phiên bản đã lưu.';

  @override
  String get menuInventoryNoneFromDirectHint =>
      'Chỉ đổi được khi món hết tồn, không còn giữ chỗ hoặc phiếu kho nháp.';

  @override
  String get menuInventoryNoneHint =>
      'Bán bình thường, không giữ hoặc trừ kho.';

  @override
  String get menuInventoryDirectFeatureRequired =>
      'Cần tính năng quản lý kho để bật.';

  @override
  String get menuInventoryDirectFromRecipeHint =>
      'Công thức được giữ lại nhưng không áp dụng. Nhập tồn qua phiếu nhập kho.';

  @override
  String get menuInventoryDirectHint =>
      'Nhập tồn qua phiếu nhập kho; gửi món sẽ giữ rồi trừ tồn của chính món. Khả năng bán không tự đổi theo tồn.';

  @override
  String get menuInventoryRecipeCreateHint =>
      'Lưu món xong sẽ chuyển sang chọn nguyên liệu cho công thức.';

  @override
  String get menuInventoryRecipeCreatePermissionRequired =>
      'Cần quyền tạo công thức và tính năng quản lý công thức.';

  @override
  String get menuInventoryRecipeFeatureRequired =>
      'Cần tính năng quản lý công thức để bật sử dụng.';

  @override
  String get menuInventoryRecipeFromDirectHint =>
      'Cần công thức hiện hành hợp lệ. Món phải hết tồn, không còn giữ chỗ hoặc phiếu kho nháp.';

  @override
  String get menuInventoryRecipeHint =>
      'Sẽ dùng công thức cho các lần gửi món tiếp theo.';

  @override
  String get menuInventoryModeNone => 'Không theo dõi';

  @override
  String get menuInventoryModeDirect => 'Trừ tồn trực tiếp';

  @override
  String get menuInventoryModeRecipe => 'Sử dụng công thức';

  @override
  String get menuUpdatePermissionRequired =>
      'Cần quyền cập nhật món để thay đổi lựa chọn này.';

  @override
  String get menuMoveGroupTitle => 'Chuyển nhóm món';

  @override
  String get menuMoveGroupHint =>
      'Chọn nhóm đang hoạt động hoặc “Chưa phân nhóm”. Việc chuyển nhóm có thể thay đổi khả năng bán của món.';

  @override
  String get menuAddItemTitle => 'Thêm món';

  @override
  String get menuAddGroupTitle => 'Thêm nhóm món';

  @override
  String get menuAvailabilityAvailable => 'Còn hàng';

  @override
  String get menuAvailabilityOutOfStock => 'Hết hàng';

  @override
  String get menuSellableYes => 'Có thể bán';

  @override
  String get menuSellableNo => 'Chưa thể bán';

  @override
  String get menuItemDetailTitle => 'Chi tiết món';

  @override
  String get menuSalePriceLabel => 'Giá bán';

  @override
  String get menuCostPriceLabel => 'Giá vốn';

  @override
  String get menuManualCostLabel => 'Giá vốn thủ công';

  @override
  String get menuDirectStockNote =>
      'Tồn của món xem tại mục Kho. Xác nhận phiếu nhập kho sẽ tính lại giá vốn.';

  @override
  String get menuSectionInfo => 'Thông tin';

  @override
  String get menuGroupLabel => 'Nhóm';

  @override
  String get menuUngrouped => 'Chưa phân nhóm';

  @override
  String menuGroupInactiveSuffix(String name) {
    return '$name (ngừng hoạt động)';
  }

  @override
  String get menuUnitLabel => 'Đơn vị tính';

  @override
  String get menuSortCreatedAt => 'Ngày tạo';

  @override
  String get menuSortUpdatedAt => 'Ngày cập nhật';

  @override
  String get menuUpdatedLabel => 'Cập nhật';

  @override
  String get menuDisplayOrder => 'Thứ tự hiển thị';

  @override
  String menuGroupTimestamps(String createdAt, String updatedAt) {
    return 'Tạo: $createdAt\nCập nhật: $updatedAt';
  }

  @override
  String get menuSaving => 'Đang lưu…';

  @override
  String get menuReloadData => 'Tải lại dữ liệu';

  @override
  String get menuFilterGroupsTitle => 'Bộ lọc nhóm món';

  @override
  String get menuFilterItemsTitle => 'Bộ lọc món bán';

  @override
  String get menuFilterAllStatus => 'Tất cả trạng thái';

  @override
  String get menuFilterAvailability => 'Có hàng';

  @override
  String get menuFilterAllAvailability => 'Tất cả tình trạng';

  @override
  String get menuFilterSellable => 'Khả năng bán';

  @override
  String get menuSortSection => 'Sắp xếp';

  @override
  String get menuSortName => 'Tên';

  @override
  String get menuSortDirection => 'Chiều sắp xếp';

  @override
  String get menuFilterIngredientsTitle => 'Bộ lọc nguyên liệu';

  @override
  String get menuFilterTrackYes => 'Có theo dõi';

  @override
  String get menuFilterDone => 'Xong';

  @override
  String get menuEditGroupTitle => 'Sửa nhóm món';

  @override
  String get menuCreateGroupSubmit => 'Tạo nhóm';

  @override
  String get menuGroupNameField => 'Tên nhóm *';

  @override
  String get menuDisplayOrderField => 'Thứ tự hiển thị *';

  @override
  String get menuDisplayOrderHelper => 'Số nguyên từ 0 trở lên.';

  @override
  String get menuGroupActiveSwitch => 'Nhóm đang hoạt động';

  @override
  String get menuAllGroups => 'Tất cả nhóm';

  @override
  String get menuGroupInactiveWarning => 'Nhóm đang ngừng hoạt động';

  @override
  String get menuSelectGroupTitle => 'Chọn nhóm món';

  @override
  String menuCurrentGroupLine(String name) {
    return 'Nhóm hiện tại: $name';
  }

  @override
  String menuCurrentGroupInactiveLine(String name) {
    return 'Nhóm hiện tại: $name (ngừng hoạt động)';
  }

  @override
  String get menuSearchGroupLabel => 'Tìm nhóm';

  @override
  String get menuNoMatchingGroup => 'Không tìm thấy nhóm phù hợp.';

  @override
  String menuPageSummary(int page, int total) {
    return 'Trang $page/$total';
  }

  @override
  String get menuGroupPrevPage => 'Nhóm: trang trước';

  @override
  String get menuGroupNextPage => 'Nhóm: trang sau';

  @override
  String get menuCloseGroupPicker => 'Đóng lựa chọn nhóm';

  @override
  String get menuCameraPermissionDenied =>
      'Cần cho phép dùng máy ảnh để chụp ảnh món.';

  @override
  String get menuCameraPermissionTitle => 'Cần quyền máy ảnh';

  @override
  String get menuCameraPermissionBlockedMessage =>
      'Ứng dụng đang bị chặn dùng máy ảnh. Hãy bật lại trong Cài đặt để chụp ảnh món.';

  @override
  String get menuLater => 'Để sau';

  @override
  String get menuOpenSettings => 'Mở Cài đặt';

  @override
  String get menuCameraOpenError => 'Không mở được máy ảnh. Vui lòng thử lại.';

  @override
  String get menuGalleryOpenError =>
      'Không mở được thư viện ảnh. Hãy cấp quyền cho ứng dụng trong Cài đặt.';

  @override
  String get menuItemImageLabel => 'Ảnh món';

  @override
  String get menuPickImage => 'Chọn ảnh';

  @override
  String get menuTakePhoto => 'Chụp ảnh';

  @override
  String get menuRemoveImage => 'Xóa ảnh';

  @override
  String get menuImagePendingUpload => 'Ảnh sẽ được tải lên khi lưu món.';

  @override
  String get menuImageFormatHelper => 'JPG, PNG hoặc WebP, tối đa 5 MB.';

  @override
  String get menuGroupInactiveShort => 'Nhóm ngừng';

  @override
  String get menuTrackInventoryShort => 'Trừ tồn';

  @override
  String get menuStoppedSelling => 'Ngừng bán';

  @override
  String get menuCreatingItem => 'Đang thêm món…';

  @override
  String get menuSavingChanges => 'Đang lưu thay đổi…';

  @override
  String get menuUploadingImage => 'Đang tải ảnh lên…';

  @override
  String get menuReloading => 'Đang tải lại…';

  @override
  String get menuEditItemTitle => 'Sửa thông tin món';

  @override
  String get menuSaveAndAddRecipe => 'Lưu & thêm công thức';

  @override
  String get menuCreateItemSubmit => 'Tạo món';

  @override
  String menuEditItemGroupHint(String group) {
    return 'Nhóm hiện tại: $group. Trạng thái và nhóm được thay đổi bằng thao tác riêng.';
  }

  @override
  String get menuItemNameField => 'Tên món *';

  @override
  String get menuItemUnitField => 'Đơn vị *';

  @override
  String get menuItemUnitDirectHelper =>
      'Đơn vị nhập và trừ kho, ví dụ: lon, chai. Không quy đổi thùng/lon.';

  @override
  String get menuItemUnitHelper => 'Ví dụ: ly, phần, đĩa.';

  @override
  String get menuSalePriceField => 'Giá bán *';

  @override
  String get menuSalePriceHelper =>
      'Dùng dấu chấm, ví dụ 35000.50. Tối đa 2 chữ số thập phân.';

  @override
  String get menuNewItemAvailableHint =>
      'Món mới được khởi tạo ở trạng thái có hàng.';

  @override
  String get menuRefCostWillClear => 'Sẽ xóa cấu hình khi lưu.';

  @override
  String get menuRefCostWillConfirmZero => 'Sẽ xác nhận giá 0 khi lưu.';

  @override
  String get menuRefCostWillConfirmInput =>
      'Giá nhập sẽ được xác nhận khi lưu.';

  @override
  String get menuRefCostConfigured => 'Đã cấu hình giá vốn';

  @override
  String get menuManualRefCostLabel => 'Giá vốn tham chiếu thủ công / dự phòng';

  @override
  String get menuRefCostPerUnitLabel => 'Giá vốn tham chiếu / đơn vị';

  @override
  String get menuRefCostHelperDefault =>
      'Giá cho 1 đơn vị cơ sở. Có thể bỏ trống khi tạo; nhập rõ 0 để xác nhận giá 0.';

  @override
  String menuRefCostHelperWithUnit(String unit) {
    return 'Giá cho 1 $unit. Có thể bỏ trống khi tạo; nhập rõ 0 để xác nhận giá 0.';
  }

  @override
  String get menuRefCostEnterOrClearError =>
      'Nhập giá hoặc chọn “Xóa cấu hình giá vốn”.';

  @override
  String get menuRefCostManualNote =>
      'Giá thủ công này được lưu riêng với giá vốn ước tính từ công thức.';

  @override
  String get menuRefCostReceiptNote =>
      'Xác nhận phiếu nhập kho sẽ tính lại giá vốn này theo bình quân.';

  @override
  String get menuRefCostConfirmZeroAction => 'Xác nhận giá 0';

  @override
  String get menuRefCostClearAction => 'Xóa cấu hình giá vốn';

  @override
  String get menuRefCostClearTitle => 'Xóa cấu hình giá vốn?';

  @override
  String get menuRefCostClearMessage =>
      'Khi lưu, giá vốn tham chiếu sẽ về 0 và được đánh dấu chưa cấu hình. Công thức và lịch sử đơn vẫn được giữ.';

  @override
  String get menuRefCostKeepAction => 'Giữ giá vốn';

  @override
  String get menuRefCostClearConfirm => 'Xóa cấu hình';

  @override
  String get recipeMenuUpdateScopeChanged =>
      'Phiên làm việc hoặc quyền cập nhật món đã thay đổi.';

  @override
  String get recipeMenuBusy =>
      'Thao tác với món đang được xử lý. Vui lòng chờ.';

  @override
  String get recipeMenuConfigVerifyFailed =>
      'Chưa xác minh được cấu hình món. Hãy tải lại để kiểm tra.';

  @override
  String get recipeDirectStockConflict =>
      'Món đang trừ tồn trực tiếp. Hãy đổi cách theo dõi tồn kho trong “Sửa thông tin” trước khi bật công thức.';

  @override
  String recipeSavedNotEnabled(String message) {
    return 'Đã lưu công thức, chưa bật sử dụng. $message';
  }

  @override
  String recipeDisabledArchiveFailed(String message) {
    return 'Đã tắt sử dụng công thức; chưa lưu trữ được phiên bản. $message';
  }

  @override
  String get recipeScopeChanged =>
      'Phiên làm việc hoặc quyền truy cập công thức đã thay đổi.';

  @override
  String get recipeUnchanged => 'Công thức chưa có thay đổi thực tế.';

  @override
  String get recipeBaselineChanged =>
      'Phiên bản hiện hành đã thay đổi. Hãy tải lại để kiểm tra trước khi lưu; bản nháp vẫn được giữ.';

  @override
  String get recipeValidationError => 'Vui lòng kiểm tra thông tin công thức.';

  @override
  String get recipeInvalidHistoryFilter => 'Bộ lọc lịch sử không hợp lệ.';

  @override
  String get recipeActiveAlreadyExists =>
      'Món đã có phiên bản hiện hành. Hãy tải lại để kiểm tra.';

  @override
  String get recipeActionBusy =>
      'Thao tác công thức đang được xử lý. Vui lòng chờ.';

  @override
  String get recipeMutationOutcomeUnknown =>
      'Chưa xác định công thức đã được lưu hay chưa. Hãy kiểm tra phiên bản hiện hành và lịch sử trước khi gửi lại.';

  @override
  String get recipeCostLoadFailed => 'Không thể tải dữ liệu. Vui lòng thử lại.';

  @override
  String get recipeIngredientAccessRequired =>
      'Cần quyền xem danh mục nguyên liệu để tìm, thêm hoặc xác minh nguyên liệu cho công thức.';

  @override
  String get recipeIngredientSearchMaxLength =>
      'Từ khóa tìm nguyên liệu có tối đa 100 ký tự.';

  @override
  String get recipeSearchKeywordMaxLength => 'Từ khóa có tối đa 100 ký tự.';

  @override
  String get recipeNoAccessMessage =>
      'Bạn không có quyền xem công thức hoặc tính năng công thức chưa khả dụng.';

  @override
  String get recipeLoadActiveFailed => 'Chưa tải được phiên bản hiện hành.';

  @override
  String get recipeNoCreatePermission =>
      'Bạn không có quyền thiết lập công thức theo trạng thái hiện hành hiện tại.';

  @override
  String get recipeNoUpdatePermission =>
      'Bạn không có quyền tạo phiên bản mới theo trạng thái hiện hành hiện tại.';

  @override
  String get recipeActiveChangedBeforeArchive =>
      'Phiên bản hiện hành đã thay đổi. Hãy kiểm tra lại trước khi lưu trữ.';

  @override
  String get recipeMenuConfigUnverified => 'Chưa xác minh được cấu hình món.';

  @override
  String get recipeNeedDisableBeforeArchive =>
      'Món đang sử dụng công thức. Cần người có quyền cập nhật món tắt sử dụng trước khi lưu trữ phiên bản.';

  @override
  String get recipeDisableAndArchiveTitle =>
      'Tắt sử dụng và lưu trữ công thức?';

  @override
  String get recipeArchiveTitle => 'Lưu trữ công thức?';

  @override
  String recipeDisableAndArchiveMessage(int version) {
    return 'Tắt sử dụng công thức cho các lượt gửi món tiếp theo, sau đó lưu trữ phiên bản $version. Dòng món đã chốt và lịch sử vẫn giữ nguyên.';
  }

  @override
  String recipeArchiveMessage(int version) {
    return 'Lưu trữ phiên bản $version? Công thức và lịch sử vẫn được giữ. Nếu món đang bật sử dụng, cần tắt bằng quyền cập nhật món trước.';
  }

  @override
  String get recipeDisableAndArchiveConfirm => 'Tắt và lưu trữ';

  @override
  String get recipeArchiveConfirm => 'Lưu trữ';

  @override
  String recipeArchivedSuccess(int version) {
    return 'Đã lưu trữ phiên bản $version.';
  }

  @override
  String recipeArchivedVerifyFailed(int version, String error) {
    return 'Đã lưu trữ phiên bản $version. Chưa xác minh được phiên bản hiện hành: $error';
  }

  @override
  String get recipeSavedNoRecipeNotice =>
      'Món đã lưu nhưng chưa có công thức, kho sẽ chưa được trừ.';

  @override
  String get recipeNoActiveTitle => 'Món chưa có phiên bản hiện hành';

  @override
  String get recipeNoActiveSubtitle =>
      'Thiết lập sản lượng và nguyên liệu cho cả công thức. Bạn vẫn có thể xem các phiên bản trong Lịch sử.';

  @override
  String get recipeSetupAction => 'Thiết lập công thức';

  @override
  String get recipeCreateVersionAction => 'Tạo phiên bản mới';

  @override
  String get recipeActionsTooltip => 'Thao tác công thức';

  @override
  String get recipeArchiveAction => 'Lưu trữ công thức';

  @override
  String get recipeSortVersion => 'Phiên bản';

  @override
  String get recipeNoHistory => 'Chưa có lịch sử công thức.';

  @override
  String recipeVersionLabel(int version) {
    return 'Phiên bản $version';
  }

  @override
  String get recipeActiveStatus => 'Phiên bản hiện hành';

  @override
  String get recipeArchivedStatus => 'Đã lưu trữ';

  @override
  String recipeYieldLine(String quantity, String unit) {
    return 'Sản lượng: $quantity $unit';
  }

  @override
  String recipeIngredientCount(int count) {
    return '$count nguyên liệu';
  }

  @override
  String recipeUpdatedLine(String date) {
    return 'Cập nhật: $date';
  }

  @override
  String get recipeViewDetails => 'Xem chi tiết';

  @override
  String get recipeHistoryPrevPage => 'Trang lịch sử trước';

  @override
  String recipeHistoryPageSummary(int page, int total, int count) {
    return 'Trang $page/$total • $count công thức';
  }

  @override
  String get recipeHistoryNextPage => 'Trang lịch sử sau';

  @override
  String get recipeRefreshTooltip => 'Làm mới công thức';

  @override
  String recipeMenuItemUnitLine(String unit) {
    return 'Đơn vị món: $unit';
  }

  @override
  String recipeMenuLoadFailed(String error) {
    return 'Chưa tải được thông tin danh mục món: $error';
  }

  @override
  String get recipeHistoryTab => 'Lịch sử';

  @override
  String get recipeDetailTitle => 'Chi tiết công thức';

  @override
  String get recipeReuseForNewVersion => 'Dùng nội dung này tạo phiên bản mới';

  @override
  String get recipeApplicationOnLine => 'Sử dụng công thức: Đang bật';

  @override
  String get recipeApplicationOffLine => 'Sử dụng công thức: Đang tắt';

  @override
  String get recipeApplicationDirectNotice =>
      'Món đang trừ tồn trực tiếp nên chưa dùng công thức. Hãy đổi cách theo dõi tồn kho trong “Sửa thông tin”.';

  @override
  String get recipeMenuConfigNotLoaded => 'Chưa tải được cấu hình món.';

  @override
  String get recipeApplicationEnabledSubtitle =>
      'Đang dùng công thức cho những lượt gửi món tiếp theo.';

  @override
  String get recipeApplicationDisabledSubtitle =>
      'Đang tắt. Các phiên bản công thức vẫn được giữ.';

  @override
  String get recipeApplicationFeatureRequired =>
      'Cần tính năng quản lý công thức để bật. Bạn vẫn có thể tắt nếu món đang sử dụng công thức.';

  @override
  String get recipeReloadMenuConfig => 'Tải lại cấu hình món';

  @override
  String get recipeCostPanelTitle => 'Giá bán & giá vốn';

  @override
  String get recipeCostRefreshAction => 'Cập nhật ước tính';

  @override
  String get recipeCostConfigureIngredient => 'Cấu hình giá nguyên liệu';

  @override
  String get recipeCostRetryCost => 'Thử lại giá vốn';

  @override
  String recipeCostSaleLoadFailed(String error) {
    return 'Chưa tải được giá bán: $error';
  }

  @override
  String get recipeCostRetrySale => 'Thử lại giá bán';

  @override
  String get recipeCostStaleNotice =>
      'Kết quả lần tải trước. Cần cập nhật để đối chiếu giá mới nhất.';

  @override
  String get recipeCostSaleStaleNotice =>
      'Thông tin món hoặc giá tham chiếu đã thay đổi. Hãy cập nhật trước khi so sánh.';

  @override
  String get recipeCostCurrentSaleLabel => 'Giá bán hiện tại';

  @override
  String recipeCostCurrentSaleUnitLabel(String unit) {
    return 'Giá bán hiện tại / $unit';
  }

  @override
  String get recipeCostLoading => 'Đang tải…';

  @override
  String get recipeCostNoData => 'Chưa có dữ liệu';

  @override
  String get recipeCostNoMenuPermission => 'Bạn chưa có quyền xem thực đơn.';

  @override
  String get recipeCostCurrencyPending =>
      'Chưa xác định tiền tệ; chờ kết quả ước tính.';

  @override
  String get recipeCostManualNote =>
      'Lưu riêng trên món; không thay thế ước tính công thức.';

  @override
  String get recipeCostEstimatedLabel => 'Giá vốn ước tính';

  @override
  String recipeCostEstimatedUnitLabel(String unit) {
    return 'Giá vốn ước tính / $unit';
  }

  @override
  String get recipeCostMarginLabel => 'Chênh lệch trước chi phí khác';

  @override
  String get recipeCostNotComparable => 'Chưa thể so sánh';

  @override
  String get recipeCostRatioLabel => 'Tỷ lệ giá vốn / giá bán';

  @override
  String get recipeCostCannotCompute => 'Chưa thể tính';

  @override
  String get recipeCostNotApplicable => 'Không áp dụng';

  @override
  String get recipeCostRatioFormula => 'Giá vốn ÷ giá bán × 100%';

  @override
  String get recipeCostCompareNoSalePrice =>
      'Chưa có giá bán hiện tại để đối chiếu.';

  @override
  String get recipeCostCompareCurrencyMismatch =>
      'Chưa xác định được hai giá cùng loại tiền.';

  @override
  String get recipeCostCompareUnitMismatch =>
      'Đơn vị bán khác đơn vị sản lượng; không quy đổi tự động.';

  @override
  String get recipeCostHigherThanSaleWarning =>
      'Giá vốn ước tính cao hơn giá bán.';

  @override
  String get recipeCostExcludesOtherCosts =>
      'Chưa bao gồm nhân công, vận hành, thuế, phí và các chi phí khác.';

  @override
  String recipeCostTotalBatch(String amount) {
    return 'Tổng giá vốn cả mẻ: $amount';
  }

  @override
  String recipeCostVersionStatus(int version, String status) {
    return 'Phiên bản $version · $status';
  }

  @override
  String get recipeCostBasisNote =>
      'Ước tính theo giá vốn tham chiếu hiện tại của nguyên liệu.';

  @override
  String get recipeCostHistoricalNote =>
      'Định lượng thuộc phiên bản đã chọn; giá nguyên liệu là giá hiện tại, không phải giá vốn lịch sử.';

  @override
  String recipeCostEstimatedAt(String date) {
    return 'Thời điểm ước tính: $date';
  }

  @override
  String recipeCostWarningsHeader(String details) {
    return 'Cảnh báo giá tham chiếu:\n$details';
  }

  @override
  String recipeCostBreakdownTitle(int count) {
    return 'Chi phí theo nguyên liệu ($count)';
  }

  @override
  String get recipeCostColIngredientSku => 'Nguyên liệu / SKU';

  @override
  String get recipeCostColUnit => 'Đơn vị';

  @override
  String get recipeCostColQuantity => 'Lượng dùng';

  @override
  String get recipeCostColWaste => 'Hao hụt';

  @override
  String get recipeCostColGrossQuantity => 'Lượng tính giá';

  @override
  String get recipeCostColUnitCost => 'Giá tham chiếu / đơn vị';

  @override
  String get recipeCostColLineCost => 'Thành tiền';

  @override
  String get recipeCostCheckRefPrice => '⚠ Giá tham chiếu cần kiểm tra';

  @override
  String recipeQuantityLine(String quantity, String unit) {
    return 'Lượng dùng: $quantity $unit';
  }

  @override
  String recipeWasteLine(String percent) {
    return 'Hao hụt: $percent%';
  }

  @override
  String recipeCostGrossQuantityLine(String quantity, String unit) {
    return 'Lượng tính giá: $quantity $unit';
  }

  @override
  String recipeCostUnitPriceLine(String price, String unit) {
    return 'Giá tham chiếu: $price/$unit';
  }

  @override
  String recipeCostLineTotal(String amount) {
    return 'Thành tiền: $amount';
  }

  @override
  String recipeYieldHeading(String quantity, String unit) {
    return 'Định lượng bên dưới dùng để tạo ra $quantity $unit';
  }

  @override
  String get recipeReconcilePermissionRequired =>
      'Cần quyền xem món và xem nguyên liệu để đối chiếu đơn vị, tình trạng hiện tại trước khi dùng lại lịch sử. Nội dung lịch sử vẫn được giữ để xem.';

  @override
  String recipeVerifyMenuUnitFailed(String error) {
    return 'Chưa xác minh được đơn vị món: $error';
  }

  @override
  String recipeMenuUnitChangedHistory(String unit) {
    return 'Đơn vị món đã đổi. Hãy nhập lại sản lượng theo đơn vị $unit; số lượng cũ không được quy đổi.';
  }

  @override
  String get recipeIngredientInactiveBlocked =>
      'Nguyên liệu không còn hoạt động. Hãy thay hoặc bỏ dòng này.';

  @override
  String recipeIngredientUnitChanged(String oldUnit, String newUnit) {
    return 'Đơn vị đã đổi từ $oldUnit sang $newUnit. Hãy nhập lại lượng dùng; không tự quy đổi.';
  }

  @override
  String get recipeIngredientDeletedBlocked =>
      'Nguyên liệu đã bị xóa hoặc không còn truy cập được. Hãy thay hoặc bỏ dòng này.';

  @override
  String recipeIngredientVerifyFailed(String error) {
    return 'Chưa xác minh được nguyên liệu: $error Hãy thay hoặc bỏ dòng này.';
  }

  @override
  String get recipeDiscardTitle => 'Bỏ thay đổi công thức?';

  @override
  String get recipeDiscardMessage =>
      'Bản nháp chưa lưu sẽ bị bỏ. Phiên bản hiện hành không thay đổi.';

  @override
  String get recipeDiscardConfirm => 'Bỏ bản nháp';

  @override
  String get recipeEnterReplacementQuantity =>
      'Hãy nhập lượng dùng cho nguyên liệu thay thế.';

  @override
  String get recipeIngredientCountRangeError =>
      'Công thức cần từ 1 đến 100 nguyên liệu.';

  @override
  String get recipeDuplicateIngredientError =>
      'Nguyên liệu đã có trong công thức.';

  @override
  String get recipeVerifyUnitPermissionRequired =>
      'Cần quyền xem món để xác minh đơn vị sản lượng trước khi thiết lập công thức.';

  @override
  String recipeMenuUnitChangedSave(String unit) {
    return 'Đơn vị món đã đổi. Hãy nhập lại sản lượng theo đơn vị $unit; không tự quy đổi.';
  }

  @override
  String get recipeVerifyIngredientsPermissionRequired =>
      'Cần quyền xem nguyên liệu để xác minh các nguyên liệu mới chọn.';

  @override
  String get recipeCheckedNoActive =>
      'Đã kiểm tra dữ liệu mới nhất. Món chưa có phiên bản hiện hành. Bản nháp của bạn được giữ nguyên. Hãy xem lại dữ liệu trước khi quyết định lưu hoặc tải lại bản nháp.';

  @override
  String recipeCheckedWithActive(int version) {
    return 'Đã kiểm tra dữ liệu mới nhất. Phiên bản hiện hành phiên bản $version. Bản nháp của bạn được giữ nguyên. Hãy xem lại dữ liệu trước khi quyết định lưu hoặc tải lại bản nháp.';
  }

  @override
  String get recipeReloadDraftTitle =>
      'Tải lại bản nháp từ phiên bản hiện hành?';

  @override
  String get recipeReloadDraftMessage =>
      'Bản nháp hiện tại sẽ bị thay bằng dữ liệu mới nhất. Bạn cần xem lại trước khi lưu.';

  @override
  String get recipeReloadDraftConfirm => 'Thay bản nháp';

  @override
  String get recipeNoSavePermissionLatest =>
      'Bạn không có quyền lưu công thức theo trạng thái mới nhất.';

  @override
  String get recipeVerifyUnitNeedMenuPermission =>
      'Chưa xác minh được đơn vị món hiện tại. Cần quyền xem món.';

  @override
  String recipeVerifyUnitWithError(String error) {
    return 'Chưa xác minh được đơn vị món hiện tại. $error';
  }

  @override
  String get recipeIngredientQuantityField => 'Lượng dùng cho cả công thức';

  @override
  String recipeUnitHelper(String unit) {
    return 'Đơn vị: $unit';
  }

  @override
  String get recipeWastePercentField => 'Hao hụt (%)';

  @override
  String get recipeWastePercentHelper => 'Từ 0 đến 100';

  @override
  String get recipeReplaceIngredient => 'Thay nguyên liệu';

  @override
  String get recipeRemoveIngredient => 'Bỏ khỏi công thức';

  @override
  String get recipeCheckActiveAndHistory => 'Kiểm tra hiện hành và lịch sử';

  @override
  String get recipeReloadDraft => 'Tải lại bản nháp';

  @override
  String get recipeSavedEnableOnlyNotice =>
      'Công thức đã được lưu. Chỉ cần kiểm tra và bật sử dụng; không lưu lại công thức.';

  @override
  String get recipeCheckAndEnable => 'Kiểm tra và bật sử dụng';

  @override
  String get recipeNeedMenuUnitToSetup =>
      'Cần quyền xem món và dữ liệu đơn vị món hiện tại để thiết lập công thức.';

  @override
  String get recipeVerifyingHistoryNotice =>
      'Đang đối chiếu món và nguyên liệu hiện tại. Bản lịch sử không được kích hoạt trực tiếp.';

  @override
  String get recipeYieldSectionTitle => 'Sản lượng công thức';

  @override
  String get recipeYieldField => 'Sản lượng của cả công thức';

  @override
  String get recipeYieldUnitUnavailableHelper =>
      'Đơn vị theo món; chưa có dữ liệu danh mục được phép đọc.';

  @override
  String recipeYieldUnitReadOnlyHelper(String unit) {
    return 'Đơn vị: $unit (chỉ đọc)';
  }

  @override
  String get recipeYieldExample =>
      'Ví dụ: công thức tạo ra 10 tô thì lượng nguyên liệu bên dưới là lượng dùng cho cả 10 tô.';

  @override
  String recipeIngredientsSectionTitle(int count) {
    return 'Danh sách nguyên liệu ($count/100)';
  }

  @override
  String get recipeNoIngredientViewNotice =>
      'Cần quyền xem nguyên liệu để thêm hoặc thay nguyên liệu. Bạn vẫn có thể chỉnh định lượng các dòng snapshot đang có.';

  @override
  String get recipeMaxIngredientsReached => 'Đã đạt giới hạn 100 nguyên liệu.';

  @override
  String get recipeSaveDoesNotEnableNote =>
      'Lưu công thức không tự bật sử dụng. Phiên bản hiện hành và lựa chọn sử dụng được quản lý riêng.';

  @override
  String get recipeProcessing => 'Đang xử lý…';

  @override
  String get recipeSaveAction => 'Lưu công thức';

  @override
  String get recipeSaveAndEnableAction => 'Lưu & sử dụng công thức';

  @override
  String get recipePickerTitle => 'Chọn nguyên liệu';

  @override
  String get recipePickerPermissionRequired =>
      'Cần quyền xem nguyên liệu để tìm hoặc thay nguyên liệu.';

  @override
  String get recipePickerSearchHint => 'Tìm tên hoặc SKU';

  @override
  String recipePickerSelectedCount(int selected, int max) {
    return 'Đã chọn thêm $selected/$max nguyên liệu';
  }

  @override
  String get recipePickerEmpty => 'Không có nguyên liệu phù hợp.';

  @override
  String get recipePickerAlreadyInRecipe => 'Đã có trong công thức';

  @override
  String get recipePickerPrevPage => 'Trang trước';

  @override
  String get recipePickerNextPage => 'Trang sau';

  @override
  String recipePickerAddCount(int count) {
    return 'Thêm $count nguyên liệu';
  }

  @override
  String get invAlertStatusOpen => 'Chưa xem';

  @override
  String get invAlertStatusAcknowledged => 'Đã xem';

  @override
  String get invAlertStatusResolved => 'Đã kết thúc';

  @override
  String get invAlertResStockRecovered => 'Tồn đã vượt ngưỡng';

  @override
  String get invAlertResThresholdDisabled => 'Đã tắt ngưỡng cảnh báo';

  @override
  String get invAlertResWarehouseInactive => 'Kho ngừng hoạt động';

  @override
  String get invAlertResWarehouseDeleted => 'Kho đã xóa';

  @override
  String get invAlertResIngredientUntracked => 'Hàng hóa ngừng theo dõi tồn';

  @override
  String get invAlertResIngredientDeleted => 'Hàng hóa đã xóa';

  @override
  String get invAlertResUnitChanged => 'Đơn vị hàng hóa đã thay đổi';

  @override
  String get invAuditStatusDraft => 'Nháp';

  @override
  String get invAuditStatusCounting => 'Đang kiểm kê';

  @override
  String get invAuditStatusConfirmed => 'Đã chốt kiểm kê';

  @override
  String get invAuditStatusCancelled => 'Đã hủy';

  @override
  String get invDocTypeReceipt => 'Nhập kho';

  @override
  String get invDocTypeIssue => 'Xuất kho';

  @override
  String get invDocTypeAdjustment => 'Điều chỉnh';

  @override
  String get invDocStatusDraft => 'Nháp';

  @override
  String get invDocStatusConfirmed => 'Đã xác nhận';

  @override
  String get invDocStatusCancelled => 'Đã hủy';

  @override
  String get invAdjIncrease => 'Tăng';

  @override
  String get invAdjDecrease => 'Giảm';

  @override
  String get invTxTypeRecipeUse => 'Tiêu thụ theo món';

  @override
  String get invTxTypeDirectUse => 'Trừ kho trực tiếp';

  @override
  String get invTxTypeReceipt => 'Nhập kho';

  @override
  String get invTxTypeIssue => 'Xuất kho';

  @override
  String get invTxTypeAdjIncrease => 'Điều chỉnh tăng';

  @override
  String get invTxTypeAdjDecrease => 'Điều chỉnh giảm';

  @override
  String get invTxSourceDocument => 'Chứng từ kho';

  @override
  String get invTxSourceOrderItem => 'Dòng món';

  @override
  String get invItemTypeMenuItem => 'Món bán';

  @override
  String get invItemTypeIngredient => 'Nguyên liệu';

  @override
  String get invErrScopeChanged =>
      'Phiên làm việc hoặc quyền quản lý kho đã thay đổi.';

  @override
  String get invErrBusy => 'Thao tác trên dữ liệu này đang được xử lý.';

  @override
  String get invErrInvalidResponse =>
      'Chưa xác minh được dữ liệu kho. Hãy tải lại để kiểm tra.';

  @override
  String get invErrValidation => 'Vui lòng kiểm tra thông tin đã nhập.';

  @override
  String get invErrAlertFilterInvalid =>
      'Bộ lọc chưa hợp lệ. Từ khóa tối đa 100 ký tự; thời gian bắt đầu phải trước kết thúc.';

  @override
  String get invErrAlertPollInvalid =>
      'Chưa tải được cập nhật cảnh báo. Hệ thống sẽ thử lại.';

  @override
  String get invAlertNoticeMany => 'Có nhiều cảnh báo tồn thấp mới.';

  @override
  String get invAlertNoticeSingle => 'Có cảnh báo tồn thấp mới.';

  @override
  String invAlertNoticeCount(int count) {
    return 'Có $count cảnh báo tồn thấp mới.';
  }

  @override
  String get invErrFilterKeywordMax =>
      'Bộ lọc không hợp lệ; từ khóa tối đa 100 ký tự.';

  @override
  String get invErrKeywordMax => 'Từ khóa tối đa 100 ký tự.';

  @override
  String get invErrConcurrentBalance =>
      'Tồn hoặc lượng giữ chỗ vừa thay đổi. Hãy tải lại để đối chiếu trước khi sửa ngưỡng.';

  @override
  String get invErrBalanceChanged =>
      'Dữ liệu tồn đã thay đổi. Hãy tải lại để kiểm tra.';

  @override
  String get invErrFilterDateRangeInvalid =>
      'Bộ lọc hoặc khoảng thời gian không hợp lệ.';

  @override
  String get invErrFilterDaysInvalid => 'Bộ lọc hoặc khoảng ngày không hợp lệ.';

  @override
  String get invErrWarehouseInactiveOrInvalid =>
      'Kho đã ngừng hoạt động hoặc không còn hợp lệ.';

  @override
  String get invErrAuditCountRequired =>
      'Nhập số đếm; ô trống không xóa số đã lưu.';

  @override
  String get invErrAuditCountFormat =>
      'Số không âm, tối đa 11 chữ số nguyên và 3 số lẻ.';

  @override
  String get invErrLineNoteMax => 'Ghi chú dòng tối đa 1000 ký tự.';

  @override
  String get invErrAuditConcurrent =>
      'Phiên đã thay đổi trên máy chủ. Bản nhập được giữ; hãy đối chiếu trước khi lưu.';

  @override
  String get invErrAuditItemFilterInvalid =>
      'Bộ lọc dòng kiểm kê không hợp lệ.';

  @override
  String get invErrAuditNoteInvalid =>
      'Chưa thể sửa hoặc ghi chú vượt 2000 ký tự.';

  @override
  String invAuditPartialSaved(int saved, int remaining) {
    return 'Đã lưu $saved dòng; còn $remaining dòng chưa được xác nhận lưu.';
  }

  @override
  String invAuditSavedCounts(int count) {
    return 'Đã lưu $count dòng số đếm.';
  }

  @override
  String get invAuditVerifyConfirmed =>
      'Đã đối chiếu và xác nhận kết quả trên máy chủ.';

  @override
  String get invAuditVerifyLoaded =>
      'Đã tải dữ liệu mới. Hãy đối chiếu bản nhập trước khi tiếp tục.';

  @override
  String get invAuditVerifyUnconfirmed =>
      'Chưa xác nhận yêu cầu đã được áp dụng. Bản nhập và yêu cầu ban đầu được giữ để đối chiếu.';

  @override
  String get invErrItemMismatch => 'Hàng hóa không phù hợp phiếu/kho hiện tại.';

  @override
  String get invErrLineNotFound => 'Dòng không còn tồn tại.';

  @override
  String get invErrItemAlreadyInDoc => 'Hàng hóa đã có trong phiếu.';

  @override
  String get invErrCreateMaxLines => 'Tạo mới tối đa 100 dòng.';

  @override
  String get invErrDocManagedByAudit =>
      'Chứng từ do kiểm kê quản lý, chỉ có thể xem.';

  @override
  String get invErrDocChanged => 'Phiếu đã thay đổi. Hãy tải lại để đối chiếu.';

  @override
  String get invErrNoteMax => 'Ghi chú tối đa 2000 ký tự.';

  @override
  String get invErrCannotChangeLineItem =>
      'Không thể đổi hàng hóa của dòng đã lưu.';

  @override
  String get invErrDocNeedsLineToConfirm =>
      'Phiếu cần ít nhất một dòng để xác nhận.';

  @override
  String get invErrWarehouseInactiveConfirm =>
      'Kho đã ngừng hoạt động, chưa thể xác nhận. Bạn vẫn có thể sửa/hủy nháp.';

  @override
  String get invErrEditDataChanged => 'Dữ liệu đang sửa đã thay đổi.';

  @override
  String get invErrWarehouseActionInvalid =>
      'Thao tác không khả dụng với trạng thái kho hiện tại.';

  @override
  String get invErrTxFilterInvalid => 'Bộ lọc giao dịch không hợp lệ.';

  @override
  String get invReload => 'Tải lại';

  @override
  String get invReloadToReconcile => 'Tải lại để đối chiếu';

  @override
  String invResultsCount(int count) {
    return '$count kết quả';
  }

  @override
  String get invPrevPage => 'Trang trước';

  @override
  String get invNextPage => 'Trang sau';

  @override
  String invPageOf(int current, int total) {
    return 'Trang $current/$total';
  }

  @override
  String get invSearchWarehouse => 'Tìm kho';

  @override
  String get invSearchItem => 'Tìm hàng hóa';

  @override
  String get invSearchWarehouseHint => 'Mã hoặc tên kho';

  @override
  String get invSearchItemHint => 'Tên hoặc SKU';

  @override
  String get invFilterWarehouse => 'Bộ lọc kho';

  @override
  String get invFilterStock => 'Bộ lọc tồn kho';

  @override
  String get invStatus => 'Trạng thái';

  @override
  String get invStatusEnabled => 'Đang bật';

  @override
  String get invStatusDisabled => 'Đã tắt';

  @override
  String get invSort => 'Sắp xếp';

  @override
  String get invDraftReloadTitle => 'Thay thế bản đang sửa?';

  @override
  String get invDraftReloadMessage =>
      'Nội dung đang nhập sẽ được thay bằng dữ liệu mới nhất. Hãy kiểm tra lại trước khi lưu.';

  @override
  String get invKeepDraft => 'Giữ bản nháp';

  @override
  String get invLoadLatest => 'Tải dữ liệu mới';

  @override
  String get invNoAccessInventory =>
      'Bạn cần quyền xem kho và tính năng quản lý tồn kho để mở màn hình này.';

  @override
  String get invNoAccessSection =>
      'Bạn chưa có quyền hoặc tính năng cho mục kho này.';

  @override
  String get invNoAccessFeature => 'Bạn chưa có quyền mở chức năng này.';

  @override
  String get invSectionBalancesDesc =>
      'Theo dõi số lượng hàng hóa tại từng kho.';

  @override
  String get invSectionWarehousesDesc => 'Quản lý kho hàng và kho mặc định.';

  @override
  String get invSectionDocumentsDesc =>
      'Theo dõi phiếu nhập, xuất và điều chỉnh tồn kho.';

  @override
  String get invSectionTransactionsDesc =>
      'Xem lại mọi lần nhập, xuất, điều chỉnh và tiêu thụ hàng hóa.';

  @override
  String get invSectionAlertsDesc =>
      'Theo dõi và xử lý các đợt cảnh báo tồn kho.';

  @override
  String get invSectionAuditsDesc =>
      'Đối chiếu tồn thực tế và chốt kết quả kiểm kê.';

  @override
  String get invReloadInventoryTooltip => 'Tải lại kho';

  @override
  String get invLowStockOnlyChip => 'Chỉ tồn thấp';

  @override
  String get invAllWarehouses => 'Tất cả kho';

  @override
  String get invLowStockUnavailable =>
      'Tính năng cảnh báo tồn thấp chưa khả dụng.';

  @override
  String get invLoadingWarehouses => 'Đang tải danh sách kho…';

  @override
  String get invNoWarehousesGuide =>
      'Chưa có kho nào. Bấm nút “Quản lý kho” ở trên để tạo kho đầu tiên.';

  @override
  String get invSelectWarehousePrompt => 'Bấm “Chọn kho” để xem tồn.';

  @override
  String get invAddWarehouse => 'Thêm kho';

  @override
  String get invWarehouseCreated => 'Đã tạo kho.';

  @override
  String get invMoreActions => 'Thao tác khác';

  @override
  String get invStockMovements => 'Biến động kho';

  @override
  String get invManageWarehouses => 'Quản lý kho';

  @override
  String get invSelectWarehouse => 'Chọn kho';

  @override
  String invViewingWarehouseSemantics(String name) {
    return 'Kho đang xem: $name. Đổi kho';
  }

  @override
  String get invDefaultBadge => 'Mặc định';

  @override
  String get invWarehouseNotFound => 'Không tìm thấy kho phù hợp.';

  @override
  String invWarehouseCodePrefix(String code) {
    return 'Mã $code';
  }

  @override
  String get invInactiveBadge => 'Ngừng hoạt động';

  @override
  String get invActiveBadge => 'Đang hoạt động';

  @override
  String get invWarehouseEnable => 'Bật kho';

  @override
  String get invWarehouseDisable => 'Tắt kho';

  @override
  String get invWarehouseMakeDefault => 'Đặt mặc định';

  @override
  String get invWarehouseDelete => 'Xóa kho';

  @override
  String get invWarehouseDetailTitle => 'Chi tiết kho';

  @override
  String invConfirmAction(String action) {
    return 'Xác nhận $action';
  }

  @override
  String invWarehouseCodeLabel(String code) {
    return 'Mã kho: $code';
  }

  @override
  String invCreatedDateLabel(String date) {
    return 'Ngày tạo: $date';
  }

  @override
  String invUpdatedDateLabel(String date) {
    return 'Cập nhật: $date';
  }

  @override
  String get invWarehouseDeletePrompt =>
      'Xóa mềm kho này? Mã kho vẫn được giữ và không thể dùng để tạo kho khác.';

  @override
  String get invWarehouseDisablePrompt =>
      'Ngừng sử dụng kho này? Kho chỉ được tắt khi không còn số lượng tồn khác 0.';

  @override
  String get invWarehouseEnablePrompt => 'Cho phép kho này hoạt động trở lại?';

  @override
  String get invWarehouseMakeDefaultPrompt =>
      'Đặt kho này làm mặc định? Kho mặc định hiện tại sẽ được thay thế.';

  @override
  String get invReloadBeforeCloseOrRetry =>
      'Cần tải lại để xác định kết quả trước khi đóng hoặc gửi tiếp.';

  @override
  String get invEditWarehouse => 'Sửa kho';

  @override
  String get invCreateWarehouse => 'Tạo kho';

  @override
  String get invSaveChanges => 'Lưu thay đổi';

  @override
  String get invWarehouseCodeField => 'Mã kho';

  @override
  String get invWarehouseCodeHint => 'Ví dụ: KHO-CHINH';

  @override
  String get invWarehouseNameField => 'Tên kho';

  @override
  String get invWarehouseNameHint => 'Ví dụ: Kho chính';

  @override
  String get invFirstWarehouseDefaultHint =>
      'Kho đầu tiên sẽ được hệ thống đặt làm kho mặc định.';

  @override
  String get invWarehouseCreateUncertain =>
      'Chưa rõ kho đã được lưu hay chưa. Hãy tải lại danh sách kho trước khi gửi lại.';

  @override
  String get invCheckWarehouseByCode => 'Kiểm tra kho theo mã';

  @override
  String get invWarehouseCodeNotFoundOnServer =>
      'Chưa tìm thấy kho có đúng mã này. Hãy kiểm tra lại trước khi gửi mới.';

  @override
  String get invWarehouseCodeExistsOnServer =>
      'Máy chủ đã có kho cùng mã. Hãy đối chiếu, không tạo thêm kho trùng.';

  @override
  String get invDataReconciled => 'Đã đối chiếu dữ liệu';

  @override
  String get invWarehouseUpdated => 'Đã cập nhật kho.';

  @override
  String invWarehouseActionsTooltip(String name) {
    return 'Thao tác kho $name';
  }

  @override
  String get invViewDetails => 'Xem chi tiết';

  @override
  String get invEditInfo => 'Sửa thông tin';

  @override
  String get invSortCreatedAt => 'Ngày tạo';

  @override
  String get invSortUpdatedAt => 'Cập nhật';

  @override
  String get invKeepingPreviousDataReconcile =>
      'Đang giữ dữ liệu lần tải trước. Tải lại để đối chiếu.';

  @override
  String get invNoMatchingWarehouses =>
      'Chưa có kho phù hợp. Bạn có thể đổi bộ lọc hoặc thêm kho mới nếu được cấp quyền.';

  @override
  String get invActionsCol => 'Thao tác';

  @override
  String invEndWarehouses(int count) {
    return 'Đã hiển thị tất cả $count kho';
  }

  @override
  String get invThresholdUpdated => 'Đã cập nhật ngưỡng tồn.';

  @override
  String get invBadgeLowStock => 'Tồn thấp';

  @override
  String get invBadgeAlertDisabled => 'Đã tắt cảnh báo';

  @override
  String get invBadgeInThreshold => 'Trong ngưỡng';

  @override
  String get invBadgeNotConfigured => 'Chưa cấu hình';

  @override
  String get invBadgeItemInactive => 'Hàng hóa ngừng hoạt động';

  @override
  String get invDetail => 'Chi tiết';

  @override
  String get invEditThreshold => 'Sửa ngưỡng';

  @override
  String get invWarehouseInactiveReadOnly =>
      'Kho đã ngừng hoạt động. Bạn vẫn có thể xem số dư tồn.';

  @override
  String get invSortItemName => 'Tên hàng hóa';

  @override
  String get invSku => 'SKU';

  @override
  String get invQuantity => 'Số lượng';

  @override
  String get invThreshold => 'Ngưỡng';

  @override
  String get invKeepingPreviousBalance =>
      'Đang giữ dữ liệu lần tải trước. Tải lại để kiểm tra số dư mới nhất.';

  @override
  String get invEmptyLowStock => 'Không có dòng tồn thấp phù hợp.';

  @override
  String get invEmptyBalances =>
      'Chưa có hàng hóa phù hợp đang theo dõi tồn trong kho này.';

  @override
  String get invItemCol => 'Hàng hóa';

  @override
  String get invWarehouseCol => 'Kho';

  @override
  String get invInStockCol => 'Trong kho';

  @override
  String get invReservedCol => 'Đang giữ';

  @override
  String get invAvailableCol => 'Có thể dùng';

  @override
  String invEndItems(int count) {
    return 'Đã hiển thị tất cả $count hàng hóa';
  }

  @override
  String invWarehousePrefix(String name) {
    return 'Kho: $name';
  }

  @override
  String invBalanceSummaryWithThreshold(
    String inStock,
    String reserved,
    String threshold,
  ) {
    return 'Trong kho $inStock · Đang giữ $reserved · Cảnh báo khi dưới $threshold';
  }

  @override
  String invBalanceSummaryNoThreshold(String inStock, String reserved) {
    return 'Trong kho $inStock · Đang giữ $reserved · Chưa đặt ngưỡng cảnh báo';
  }

  @override
  String get invThresholdDialogEditTitle => 'Cập nhật ngưỡng tồn';

  @override
  String get invThresholdDialogViewTitle => 'Chi tiết tồn kho';

  @override
  String get invViewMovements => 'Xem biến động';

  @override
  String get invSaveThreshold => 'Lưu ngưỡng';

  @override
  String get invCurrentThreshold => 'Ngưỡng hiện tại';

  @override
  String get invWarehouseInactiveBalanceOnly =>
      'Kho ngừng hoạt động, chỉ có thể xem số dư.';

  @override
  String get invMinThresholdLabel => 'Ngưỡng tối thiểu';

  @override
  String get invMinThresholdHint => 'Ví dụ: 10.5';

  @override
  String get invMinThresholdHelper =>
      'Nhập 0 để tắt cảnh báo. Cảnh báo xuất hiện khi tồn nhỏ hơn hoặc bằng ngưỡng. Dùng dấu chấm cho phần thập phân, tối đa 3 chữ số.';

  @override
  String get invKeepDraftReloadReconcile =>
      'Giữ nguyên bản đang nhập. Hãy tải lại và đối chiếu dữ liệu trước khi lưu tiếp.';

  @override
  String get invDateRangeCreated => 'Khoảng ngày tạo';

  @override
  String invDateTo(String date) {
    return 'Đến $date';
  }

  @override
  String invDateFrom(String date) {
    return 'Từ $date';
  }

  @override
  String get invPickCreatedDateRange => 'Chọn khoảng ngày tạo';

  @override
  String get invClearDateFilter => 'Bỏ lọc ngày';

  @override
  String get invNoViewInventoryPerm => 'Bạn chưa có quyền xem kho.';

  @override
  String get invDocSavedTitle => 'Phiếu đã được lưu';

  @override
  String get invOpenDocDetail => 'Mở chi tiết chứng từ';

  @override
  String get invCreateDocTitle => 'Tạo chứng từ';

  @override
  String get invNeedDocCreatePerm =>
      'Bạn cần quyền nhập, xuất hoặc điều chỉnh kho để tạo phiếu.';

  @override
  String get invDocSavedSnackbar => 'Đã lưu chứng từ.';

  @override
  String get invDocUncertainNotice =>
      'Chưa rõ phiếu đã được lưu hay chưa. Nội dung được giữ nguyên; bấm thử lại sẽ không tạo trùng phiếu.';

  @override
  String get invReconcileDocList => 'Đối chiếu danh sách chứng từ';

  @override
  String get invDocConflictTitle => 'Đã đối chiếu phiếu?';

  @override
  String get invDocConflictMessage =>
      'Chỉ bắt đầu yêu cầu khác sau khi đã kiểm tra danh sách và xác định đúng chứng từ. Không dùng thao tác này để thử lại một yêu cầu timeout.';

  @override
  String get invCheckedServerData => 'Đã kiểm tra dữ liệu máy chủ';

  @override
  String get invDocTypeLabel => 'Loại chứng từ';

  @override
  String get invChangeDocTypeTitle => 'Đổi loại chứng từ?';

  @override
  String get invChangeDocTypeMessage =>
      'Các dòng đang nhập sẽ được bỏ để chọn lại đúng loại phiếu.';

  @override
  String get invChangeDocTypeConfirm => 'Đổi loại';

  @override
  String get invWarehouseInactiveNoCreate =>
      'Kho ngừng hoạt động, không thể tạo phiếu mới.';

  @override
  String get invChangeWarehouseTitle => 'Đổi kho của phiếu?';

  @override
  String get invChangeWarehouseMessage =>
      'Các dòng đang nhập sẽ được bỏ. Hãy chọn lại hàng hóa và số dư của kho mới.';

  @override
  String get invChangeWarehouseConfirm => 'Đổi kho';

  @override
  String get invDocNoteField => 'Ghi chú chứng từ';

  @override
  String invItemLinesCount(int count) {
    return '$count dòng hàng hóa';
  }

  @override
  String get invAddItem => 'Thêm hàng hóa';

  @override
  String get invDraftNoStockChangeHint =>
      'Lưu nháp chưa làm thay đổi tồn kho. Bạn sẽ kiểm tra và xác nhận riêng ở chi tiết phiếu.';

  @override
  String get invEmptyDraftLinesHint =>
      'Chưa có dòng hàng hóa. Có thể lưu nháp rỗng và bổ sung sau.';

  @override
  String get invSavingDraft => 'Đang lưu nháp…';

  @override
  String get invRetryOriginalRequest => 'Thử lại yêu cầu ban đầu';

  @override
  String get invSaveDraft => 'Lưu nháp';

  @override
  String invLinesCount(int count) {
    return '$count dòng';
  }

  @override
  String invLinesCountProvisional(int count) {
    return '$count dòng · tạm tính';
  }

  @override
  String invEditOrRemoveLineTooltip(String name) {
    return 'Sửa hoặc xóa dòng $name';
  }

  @override
  String get invEditLine => 'Sửa dòng';

  @override
  String get invRemoveLine => 'Bỏ dòng';

  @override
  String get invCloseDocDetailBarrier => 'Đóng chi tiết chứng từ';

  @override
  String get invDocDetailTitle => 'Chi tiết chứng từ';

  @override
  String get invNoViewDocPerm => 'Bạn chưa có quyền xem chứng từ.';

  @override
  String get invReloadDetailTooltip => 'Tải lại chi tiết';

  @override
  String get invNoteSavedSnackbar => 'Đã lưu ghi chú.';

  @override
  String get invLineSavedSnackbar => 'Đã lưu dòng hàng hóa.';

  @override
  String get invDeleteLineTitle => 'Xóa dòng hàng hóa?';

  @override
  String invDeleteLineMessage(String name, String code) {
    return 'Xóa $name khỏi phiếu $code? Phiếu vẫn là nháp và chưa thay đổi tồn.';
  }

  @override
  String get invDeleteLine => 'Xóa dòng';

  @override
  String get invLineDeletedNeedReload =>
      'Đã xóa dòng. Cần tải lại để kiểm tra version.';

  @override
  String get invLineDeleted => 'Đã xóa dòng.';

  @override
  String get invConfirmDocTitle => 'Xác nhận chứng từ?';

  @override
  String get invCancelDraftTitle => 'Hủy phiếu nháp?';

  @override
  String get invEffectAdjustment => 'tăng/giảm theo từng dòng';

  @override
  String get invEffectReceipt => 'tăng tồn';

  @override
  String get invEffectIssue => 'giảm tồn';

  @override
  String invConfirmDocMessage(
    String code,
    String type,
    String warehouseName,
    String warehouseCode,
    int lineCount,
    String totalCost,
    String effect,
  ) {
    return '$code\n$type · $warehouseName ($warehouseCode)\n$lineCount dòng · Giá trị: $totalCost\n\nXác nhận sẽ ghi nhận $effect. Một dòng không hợp lệ sẽ hủy toàn bộ lần ghi nhận. Phiếu đã xác nhận không còn sửa hoặc hủy được.';
  }

  @override
  String invCancelDraftMessage(String code, String warehouseName) {
    return 'Hủy phiếu $code tại $warehouseName? Phiếu nháp bị hủy không làm thay đổi tồn kho.';
  }

  @override
  String get invConfirmPostStock => 'Xác nhận ghi nhận tồn';

  @override
  String get invCancelDocAction => 'Hủy phiếu';

  @override
  String get invDocConfirmedSnackbar => 'Đã xác nhận chứng từ.';

  @override
  String get invDraftCancelledSnackbar => 'Đã hủy phiếu nháp.';

  @override
  String get invDocRequiresReviewNotice =>
      'Chưa tải được dữ liệu mới nhất của phiếu. Hãy tải lại trước khi sửa hoặc xác nhận.';

  @override
  String get invGeneratedByAuditBadge => 'Sinh từ kiểm kê — chỉ đọc';

  @override
  String get invViewAuditSession => 'Xem phiên kiểm kê';

  @override
  String get invEditNote => 'Sửa ghi chú';

  @override
  String get invConfirmDoc => 'Xác nhận chứng từ';

  @override
  String get invCancelDraft => 'Hủy phiếu nháp';

  @override
  String invItemsHeaderCount(int count) {
    return 'Hàng hóa ($count)';
  }

  @override
  String get invEmptyDocItemsHint =>
      'Phiếu chưa có hàng hóa. Bổ sung ít nhất một dòng trước khi xác nhận.';

  @override
  String get invQtyUnitCol => 'Số lượng / Đơn vị';

  @override
  String get invDirectionCol => 'Hướng';

  @override
  String get invUnitCostCol => 'Đơn giá';

  @override
  String get invLineTotalCol => 'Thành tiền';

  @override
  String get invNoteCol => 'Ghi chú';

  @override
  String get invByYouSuffix => ' · bởi bạn';

  @override
  String get invCreatedAtLabel => 'Tạo lúc';

  @override
  String get invConfirmedAtLabel => 'Xác nhận lúc';

  @override
  String get invCancelledAtLabel => 'Hủy lúc';

  @override
  String get invUpdatedAtLabel => 'Cập nhật lúc';

  @override
  String get invTotalValue => 'Tổng giá trị';

  @override
  String get invLineDeletedKeepDraft =>
      'Dòng đã bị xóa. Bản đang nhập được giữ để đối chiếu.';

  @override
  String get invAddLineTitle => 'Thêm dòng hàng hóa';

  @override
  String get invEditLineTitle => 'Sửa dòng hàng hóa';

  @override
  String get invSaveLine => 'Lưu dòng';

  @override
  String invUnitPrefix(String unit) {
    return 'Đơn vị: $unit';
  }

  @override
  String get invUnitCostField => 'Đơn giá vốn';

  @override
  String get invReceiptUnitCostRequiredField => 'Đơn giá nhập *';

  @override
  String get invUnitCostAutoHint => 'Tự lấy theo giá vốn hiện tại';

  @override
  String get invAllowZeroCostConfirmLabel =>
      'Xác nhận nhập giá 0đ — thao tác này sẽ kéo giảm giá vốn bình quân gia quyền';

  @override
  String get invDocMaxLinesTooltip => 'Phiếu kho thủ công tối đa 100 dòng';

  @override
  String get invPromptRecordExpenseTitle => 'Ghi nhận khoản chi vào Sổ quỹ?';

  @override
  String invPromptRecordExpenseMessage(String code, String amount) {
    return 'Phiếu nhập $code ($amount) đã vào kho. Bạn có muốn ghi nhận khoản chi vào Sổ quỹ luôn không?';
  }

  @override
  String get invPromptRecordExpenseLater => 'Để sau';

  @override
  String get invPromptRecordExpenseNow => 'Ghi chi ngay';

  @override
  String invProvisionalTotal(String amount) {
    return 'Thành tiền tạm tính: $amount';
  }

  @override
  String invUnitConversionHint(String unit) {
    return 'Nhập theo đơn vị $unit. Hệ thống không tự quy đổi đơn vị, ví dụ thùng sang lon.';
  }

  @override
  String get invDecimalInputHint =>
      'Dùng dấu chấm thập phân. Số lượng tối đa 3 chữ số lẻ, đơn giá tối đa 2 chữ số lẻ.';

  @override
  String get invAdjDirectionLabel => 'Hướng điều chỉnh';

  @override
  String get invLineNoteField => 'Ghi chú dòng';

  @override
  String get invDraftKeptReconcileHint =>
      'Bản đang nhập được giữ. Tải lại và đối chiếu trước khi lưu tiếp.';

  @override
  String get invEditDocNoteTitle => 'Sửa ghi chú chứng từ';

  @override
  String get invSaveNote => 'Lưu ghi chú';

  @override
  String get invFilterDocuments => 'Bộ lọc chứng từ';

  @override
  String get invSearchCodeOrNote => 'Tìm mã hoặc ghi chú';

  @override
  String get invDocTypeFilter => 'Loại phiếu';

  @override
  String get invAllTypes => 'Tất cả loại';

  @override
  String get invDocStatusFilter => 'Trạng thái phiếu';

  @override
  String get invAllStatuses => 'Tất cả trạng thái';

  @override
  String get invSortDocCode => 'Mã phiếu';

  @override
  String get invSortNewestLargest => 'Mới/lớn trước';

  @override
  String get invSortOldestSmallest => 'Cũ/nhỏ trước';

  @override
  String get invClearWarehouseFilter => 'Bỏ lọc kho';

  @override
  String get invKeepingPreviousResults => 'Đang giữ kết quả lần tải trước.';

  @override
  String get invShowingPreviousResults =>
      'Đang hiển thị kết quả lần tải trước.';

  @override
  String get invEmptyDocuments => 'Chưa có chứng từ phù hợp.';

  @override
  String get invDocCol => 'Chứng từ';

  @override
  String get invLineCountCol => 'Số dòng';

  @override
  String invEndDocuments(int count) {
    return 'Đã hiển thị tất cả $count chứng từ';
  }

  @override
  String get invRecoverUnverifiedRequest => 'Khôi phục yêu cầu chưa xác minh';

  @override
  String invCreateDocTypeOption(String type) {
    return 'Tạo phiếu $type';
  }

  @override
  String get invStartOtherDocTitle => 'Bắt đầu phiếu khác?';

  @override
  String get invStartOtherDocMessage =>
      'Bản đang soạn chưa lưu sẽ được bỏ. Có thể quay lại để tiếp tục phiếu hiện tại.';

  @override
  String get invStartOtherDocConfirm => 'Tạo phiếu khác';

  @override
  String get invContinueDraftDoc => 'Tiếp tục phiếu đang soạn';

  @override
  String invDocRowSummary(String warehouse, int count, String date) {
    return '$warehouse · $count dòng · Tạo $date';
  }

  @override
  String invNotePrefix(String note) {
    return 'Ghi chú: $note';
  }

  @override
  String get invPickItemTitle => 'Chọn hàng hóa';

  @override
  String get invSearchNameOrSku => 'Tìm tên hoặc SKU';

  @override
  String get invAvailableFormulaHint =>
      'Khả dụng = Tồn kho − Đang giữ cho đơn. Số liệu để tham khảo, hệ thống kiểm tra lại khi xác nhận phiếu.';

  @override
  String get invNoMatchingItems => 'Không có hàng hóa phù hợp.';

  @override
  String get invStockLabel => 'Tồn kho';

  @override
  String get invAvailableShort => 'Khả dụng';

  @override
  String get invAlreadyInDocBadge => 'Đã có trong phiếu';

  @override
  String get invRunningLowBadge => 'Sắp hết';

  @override
  String get invTxInvalidRoute =>
      'Bộ lọc giao dịch không hợp lệ. Hãy mở lại lịch sử kho.';

  @override
  String get invTxHistoryTitle => 'Lịch sử biến động kho';

  @override
  String get invUnpriced => 'Chưa định giá';

  @override
  String invOrderOrigin(String order, String item) {
    return 'Đơn: $order\nDòng món: $item';
  }

  @override
  String get invViewOrder => 'Xem đơn';

  @override
  String get invFilterTransactions => 'Bộ lọc biến động';

  @override
  String get invSelectedFallback => 'đã chọn';

  @override
  String get invSelectWarehouseFirstTooltip =>
      'Chọn kho trước để lọc theo hàng hóa';

  @override
  String get invAllItems => 'Tất cả hàng hóa';

  @override
  String invItemPrefix(String name) {
    return 'Hàng hóa: $name';
  }

  @override
  String get invTxSourceLabel => 'Nguồn giao dịch';

  @override
  String get invAllSources => 'Tất cả nguồn';

  @override
  String get invTxTypeLabel => 'Loại biến động';

  @override
  String get invAllTxTypes => 'Tất cả biến động';

  @override
  String get invSortNewestFirstShort => 'Mới trước';

  @override
  String get invSortOldestFirstShort => 'Cũ trước';

  @override
  String get invReloadTransactionsTooltip => 'Tải lại biến động';

  @override
  String invDocPrefix(String name) {
    return 'Phiếu: $name';
  }

  @override
  String invOrderPrefix(String id) {
    return 'Đơn: $id';
  }

  @override
  String invOrderItemPrefix(String id) {
    return 'Dòng món: $id';
  }

  @override
  String get invEmptyTxFiltered =>
      'Không có biến động nào khớp bộ lọc. Thử bỏ bớt bộ lọc hoặc đổi khoảng ngày.';

  @override
  String get invEmptyTxAll =>
      'Chưa có biến động kho. Lịch sử sẽ xuất hiện sau khi xác nhận phiếu nhập/xuất hoặc khi món được chế biến.';

  @override
  String get invTimeWarehouseCol => 'Thời gian / Kho';

  @override
  String get invTypeCol => 'Loại';

  @override
  String get invDiffCol => 'Chênh lệch';

  @override
  String get invBeforeAfterCol => 'Tồn trước → sau';

  @override
  String invTxDetailLine(String warehouse, String cost, String source) {
    return 'Kho: $warehouse · Đơn giá: $cost · Nguồn: $source';
  }

  @override
  String invRecordedBy(String actor) {
    return 'Người ghi nhận: $actor';
  }

  @override
  String invEndTransactions(int count) {
    return 'Đã hiển thị tất cả $count biến động';
  }

  @override
  String get invCollapse => 'Thu gọn';

  @override
  String get invNoAlertAccessScreen =>
      'Bạn cần quyền xem kho và tính năng cảnh báo tồn thấp để mở màn hình này.';

  @override
  String get invNoAlertAccess =>
      'Bạn cần quyền xem kho và tính năng cảnh báo tồn thấp.';

  @override
  String get invReloadAlertTooltip => 'Tải lại cảnh báo';

  @override
  String get invAlertRequiresReview =>
      'Kết quả cần được đối chiếu. Tải lại cảnh báo trước khi xác nhận tiếp.';

  @override
  String get invAlertEpisodeHint =>
      'Đây là một đợt cảnh báo đã lưu. Xác nhận đã xem không làm thay đổi số dư hoặc chứng từ kho.';

  @override
  String get invAlertAcknowledgedSnackbar => 'Đã xác nhận đã xem cảnh báo.';

  @override
  String get invAcknowledgeAlert => 'Xác nhận đã xem';

  @override
  String get invAtTriggerTime => 'Tại thời điểm phát cảnh báo';

  @override
  String invTriggeredSnapshotHint(String time) {
    return 'Phát lúc $time. Tên, SKU, đơn vị và ngưỡng bên dưới được giữ theo lịch sử.';
  }

  @override
  String get invPhysicalAtTrigger => 'Tồn vật lý lúc phát';

  @override
  String get invThresholdAtTrigger => 'Ngưỡng lúc phát';

  @override
  String get invCurrentBalanceTitle => 'Số dư hiện tại';

  @override
  String get invCurrentBalanceHint =>
      'Số tồn ở lần tải gần nhất. Cảnh báo dựa trên tồn thực tế; hàng đang giữ cho đơn làm giảm số khả dụng.';

  @override
  String get invNoComparisonData => 'Không còn dữ liệu so sánh';

  @override
  String get invPhysicalStock => 'Tồn vật lý';

  @override
  String get invAlertHistoryTitle => 'Lịch sử đợt cảnh báo';

  @override
  String invTriggeredLabel(String time) {
    return 'Phát: $time';
  }

  @override
  String invAcknowledgedLabel(String time) {
    return 'Đã xem: $time';
  }

  @override
  String invAcknowledgedBy(String actor) {
    return 'Người xác nhận: $actor';
  }

  @override
  String invResolvedLabel(String time) {
    return 'Kết thúc: $time';
  }

  @override
  String invResolutionReason(String reason) {
    return 'Lý do: $reason';
  }

  @override
  String get invNotAcknowledgedYet => 'Chưa có xác nhận đã xem.';

  @override
  String get invTransactionHistory => 'Lịch sử giao dịch';

  @override
  String get invAlertListSubtitle =>
      'Mỗi dòng là một lần hàng hóa chạm ngưỡng tồn thấp. “Đã xem” không bổ sung hàng.';

  @override
  String get invFilterAlerts => 'Bộ lọc cảnh báo';

  @override
  String get invSearchAlerts => 'Tìm cảnh báo';

  @override
  String get invSearchAlertsHint => 'Tên hoặc SKU tại thời điểm cảnh báo';

  @override
  String get invAlertStatusFilter => 'Trạng thái cảnh báo';

  @override
  String get invSortTriggeredAt => 'Thời điểm phát';

  @override
  String get invSortLastUpdated => 'Cập nhật gần nhất';

  @override
  String get invSortNewestFirst => 'Mới nhất trước';

  @override
  String get invSortOldestFirst => 'Cũ nhất trước';

  @override
  String get invEmptyAlertsAll => 'Không có đợt cảnh báo phù hợp với bộ lọc.';

  @override
  String invEmptyAlertsStatus(String status) {
    return 'Không có cảnh báo $status.';
  }

  @override
  String get invViewAll => 'Xem tất cả';

  @override
  String get invItemSkuCol => 'Hàng hóa / SKU';

  @override
  String get invAtTriggerThresholdCol => 'Lúc phát / Ngưỡng';

  @override
  String invAlertThresholdCell(String qty, String threshold) {
    return '$qty\nNgưỡng $threshold';
  }

  @override
  String invAlertCardSummary(String qty, String threshold, String time) {
    return 'Còn $qty · ngưỡng $threshold · $time';
  }

  @override
  String invEndAlerts(int count) {
    return 'Đã hiển thị tất cả $count cảnh báo';
  }

  @override
  String get invView => 'Xem';

  @override
  String get invSyncLoadingPref => 'Đang tải lựa chọn...';

  @override
  String get invSyncDisabled =>
      'Đang tắt. Bạn có thể tải lại cảnh báo khi cần.';

  @override
  String invSyncPollingActive(int seconds) {
    return 'Đang kiểm tra cảnh báo mỗi $seconds giây.';
  }

  @override
  String get invSyncPollingError =>
      'Chưa kiểm tra được cảnh báo. Bạn vẫn có thể tải lại thủ công.';

  @override
  String get invSyncLoadingAlerts => 'Đang tải cảnh báo...';

  @override
  String get invSyncRealtimeActive => 'Đang tự động cập nhật cảnh báo.';

  @override
  String get invSyncRealtimeDisconnected =>
      'Chưa kết nối cập nhật tự động. Bạn vẫn có thể tải lại cảnh báo.';

  @override
  String get invAlertDateRange => 'Ngày phát cảnh báo';

  @override
  String get invPickAlertDateRange => 'Chọn ngày phát cảnh báo';

  @override
  String get invClearAlertDateFilter => 'Bỏ lọc ngày phát';

  @override
  String get invNoAuditManagePerm => 'Bạn chưa có quyền quản lý kiểm kê kho.';

  @override
  String get invNoAuditViewPerm =>
      'Bạn chưa có quyền hoặc tính năng xem kiểm kê kho.';

  @override
  String get invNoAuditAccess =>
      'Bạn chưa có quyền hoặc tính năng kiểm kê kho.';

  @override
  String get invAuditCreatedTitle => 'Phiên kiểm kê đã tạo';

  @override
  String get invOpenAuditSession => 'Mở phiên kiểm kê';

  @override
  String get invCreateAuditTitle => 'Tạo kiểm kê';

  @override
  String get invCreateDraftSession => 'Tạo phiên nháp';

  @override
  String get invAuditCreateHint =>
      'Tạo phiên nháp chưa chốt dữ liệu và chưa thay đổi tồn kho. Kho được chọn sẽ không đổi sau khi tạo. Nên bắt đầu kiểm kê lúc ít giao dịch.';

  @override
  String get invAuditCreateUncertain =>
      'Chưa rõ phiên kiểm kê đã được tạo hay chưa. Nội dung được giữ nguyên; bấm thử lại sẽ không tạo trùng phiên.';

  @override
  String get invReconcileAuditList => 'Đối chiếu danh sách kiểm kê';

  @override
  String get invAuditConflictTitle => 'Đã đối chiếu yêu cầu tạo?';

  @override
  String get invAuditConflictMessage =>
      'Chỉ mở yêu cầu mới sau khi đã kiểm tra đúng phiên trong danh sách. Không dùng thao tác này để thay thế yêu cầu timeout chưa xác minh.';

  @override
  String get invReconciledConfirm => 'Đã đối chiếu';

  @override
  String get invReconciledKeyConflict => 'Đã đối chiếu xung đột mã';

  @override
  String get invSelectActiveWarehouseSnackbar => 'Hãy chọn kho đang hoạt động.';

  @override
  String get invSelectActiveWarehouse => 'Chọn kho đang hoạt động';

  @override
  String get invAuditNoteField => 'Ghi chú kiểm kê';

  @override
  String get invStartAuditTitle => 'Bắt đầu kiểm kê?';

  @override
  String invStartAuditMessage(String code, String warehouse) {
    return '$code · $warehouse\n\nHệ thống chốt toàn bộ hàng hóa được theo dõi, gồm cả hàng hóa ngừng hoạt động. Kho vẫn có thể phát sinh giao dịch; nhập, xuất hoặc chế biến có thể khiến bạn phải hủy phiên và đếm lại. Nên kiểm kê lúc ít giao dịch.';
  }

  @override
  String get invStartAuditAction => 'Bắt đầu kiểm kê';

  @override
  String get invConfirmAuditTitle => 'Chốt kiểm kê?';

  @override
  String invConfirmAuditMessage(
    String code,
    String warehouseName,
    String warehouseCode,
    int counted,
    int total,
    int changed,
  ) {
    return '$code\n$warehouseName · $warehouseCode\nĐã đếm $counted/$total · $changed dòng chênh lệch\n\nThao tác có thể điều chỉnh tồn vật lý bằng chứng từ tự động. Máy chủ sẽ kiểm tra tồn đang giữ và biến động kể từ lúc bắt đầu. Phiên đã chốt chỉ đọc.';
  }

  @override
  String get invConfirmAuditAction => 'Chốt kiểm kê';

  @override
  String get invAuditDetailTitle => 'Chi tiết kiểm kê';

  @override
  String get invReloadAuditKeepDraftTooltip => 'Tải lại kiểm kê, giữ bản nhập';

  @override
  String get invAuditSessionActionsTooltip => 'Thao tác phiên';

  @override
  String get invCancelAuditSession => 'Hủy phiên';

  @override
  String get invCancelAuditSubtitle =>
      'Không thay đổi tồn, vẫn giữ bảng số đếm đã lưu';

  @override
  String invChangedLinesBadge(int count) {
    return '$count dòng chênh lệch';
  }

  @override
  String get invAuditEventCreated => 'Tạo';

  @override
  String get invAuditEventStarted => 'Bắt đầu';

  @override
  String get invAuditEventConfirmed => 'Chốt';

  @override
  String get invAuditEventCancelled => 'Hủy';

  @override
  String invViewAdjustmentDoc(String code) {
    return 'Xem chứng từ điều chỉnh $code';
  }

  @override
  String get invAuditNoAdjustmentNeeded =>
      'Số đếm khớp hệ thống, không phát sinh điều chỉnh.';

  @override
  String get invAuditDraftNoSheetHint =>
      'Phiên nháp chưa có bảng số đếm. Nhấn “Bắt đầu kiểm kê” để chốt phạm vi và dữ liệu hệ thống.';

  @override
  String get invAuditStockMovedHint =>
      'Trong lúc đếm có đơn hàng hoặc phiếu kho mới. Bạn cứ đếm tiếp; hệ thống sẽ tự kiểm tra lại khi chốt.';

  @override
  String invCountedProgress(int counted, int total) {
    return 'Đã đếm $counted/$total';
  }

  @override
  String invCountedProgressSemantics(int counted, int total) {
    return 'Đã đếm $counted trên $total dòng';
  }

  @override
  String get invAuditSessionCancelled => 'Phiên đã hủy';

  @override
  String get invAuditSessionConfirmed => 'Phiên đã chốt';

  @override
  String invAtTimeSuffix(String time) {
    return ' lúc $time';
  }

  @override
  String get invAuditCancelledReadOnly =>
      'Không thay đổi tồn. Chỉ xem, không sửa được.';

  @override
  String get invAuditConfirmedReadOnly => 'Chỉ xem, không sửa được.';

  @override
  String get invAuditSaveDraftsBeforeConfirm =>
      'Lưu hết bản nhập trước khi chốt kiểm kê.';

  @override
  String get invAuditUncountedRemaining =>
      'Còn dòng chưa đếm trên toàn phiên. Dùng bộ lọc “Chưa đếm” để tìm.';

  @override
  String get invAuditCannotConfirmBusy =>
      'Chưa thể chốt khi đang tải, xử lý hoặc cần đối chiếu dữ liệu.';

  @override
  String invUnsavedLinesCount(int count) {
    return '$count dòng chưa lưu';
  }

  @override
  String get invUnsavedNoteSuffix => ' · Có ghi chú chưa lưu';

  @override
  String get invSaveDrafts => 'Lưu bản nhập';

  @override
  String get invAuditReviewTitle => 'Cần đối chiếu dữ liệu';

  @override
  String get invAuditReviewMessage =>
      'Số bạn đã nhập vẫn được giữ. Hãy tải lại để xem dữ liệu mới nhất trước khi tiếp tục.';

  @override
  String get invLoadAndReconcile => 'Tải và đối chiếu';

  @override
  String get invReconciledContinue => 'Đã đối chiếu, tiếp tục';

  @override
  String get invRetryExactOriginal => 'Thử lại đúng yêu cầu ban đầu';

  @override
  String get invReconcileDraftTitle => 'Đã đối chiếu bản nhập?';

  @override
  String get invReconcileDraftMessage =>
      'Chưa xác nhận được lần lưu vừa rồi đã áp dụng hay chưa. Chỉ tiếp tục sau khi đã đối chiếu các dòng và ghi chú với dữ liệu máy chủ. Thao tác này giữ bản nhập và không tự gửi lại.';

  @override
  String get invReconciledKeepDraft => 'Đã đối chiếu, giữ bản nhập';

  @override
  String get invContinueEditingAfterReconcile => 'Tiếp tục sửa sau đối chiếu';

  @override
  String get invCancelAuditDialogTitle => 'Hủy phiên kiểm kê?';

  @override
  String get invEditAuditNoteTitle => 'Sửa ghi chú kiểm kê';

  @override
  String get invDoNotCancel => 'Không hủy';

  @override
  String get invConfirmCancelAudit => 'Xác nhận hủy phiên';

  @override
  String invCancelAuditDialogBody(String dirtyPart) {
    return 'Hủy phiên không thay đổi tồn và vẫn giữ bảng số đếm đã lưu.$dirtyPart Để trống ghi chú sẽ giữ ghi chú cũ.';
  }

  @override
  String invCancelAuditDirtyPart(int count) {
    return ' $count dòng đang nhập chưa lưu sẽ được bỏ sau khi hủy thành công.';
  }

  @override
  String get invCancelReasonOptionalField => 'Lý do / ghi chú (tùy chọn)';

  @override
  String get invNoteBlankToClearField => 'Ghi chú (để trống để xóa)';

  @override
  String get invCloseDialogToReconcileNote =>
      'Đóng cửa sổ để đối chiếu dữ liệu. Ghi chú đang soạn được giữ để bạn mở lại và tiếp tục.';

  @override
  String get invCountSheetTitle => 'Bảng số đếm';

  @override
  String get invCountSheetSubtitle =>
      'Nhập đúng số lượng đếm được trên kệ, gồm cả hàng đang giữ cho đơn. Tên, đơn vị, tồn hệ thống và giá được lấy tại lúc bắt đầu kiểm kê.';

  @override
  String get invFilterAuditItems => 'Bộ lọc dòng kiểm kê';

  @override
  String get invSearchAuditItems => 'Tìm hàng hóa hoặc SKU trong phiên';

  @override
  String get invCountFilterLabel => 'Số đếm';

  @override
  String get invCounted => 'Đã đếm';

  @override
  String get invUncounted => 'Chưa đếm';

  @override
  String get invAllLines => 'Tất cả dòng';

  @override
  String get invOnlyDifferences => 'Chỉ có chênh lệch';

  @override
  String get invHasDifferences => 'Có chênh lệch';

  @override
  String get invSystemQtyAtStart => 'Tồn lúc bắt đầu';

  @override
  String get invSavedCount => 'Số đếm đã lưu';

  @override
  String get invSavedDifference => 'Chênh lệch đã lưu';

  @override
  String get invPerPage => 'Mỗi trang';

  @override
  String invUnsavedAcrossPages(int count) {
    return '$count dòng chưa lưu · trên mọi trang';
  }

  @override
  String get invAuditNoItems => 'Phiên này không có dòng hàng hóa';

  @override
  String get invAuditEmptySheetHint => 'Bảng số đếm trống (0 dòng).';

  @override
  String get invAuditNoMatchingItems => 'Không có hàng hóa nào khớp bộ lọc.';

  @override
  String get invItemUnitCol => 'Hàng hóa / Đơn vị';

  @override
  String get invActualCountCol => 'Số đếm thực tế';

  @override
  String get invRefCostAtStartCol => 'Giá tham chiếu\nlúc bắt đầu';

  @override
  String get invUnsavedDraftInSession =>
      'Còn bản nhập chưa lưu trong phiên làm việc.';

  @override
  String get invEnterNumberHint => 'Nhập số';

  @override
  String get invEnteredUnsaved => 'Đã nhập · chưa lưu';

  @override
  String get invSaved => 'Đã lưu';

  @override
  String invSavedOnServer(String value) {
    return 'Đã lưu trên máy chủ: $value';
  }

  @override
  String get invRestoreSavedCount => 'Khôi phục số đã lưu';

  @override
  String get invNoNote => 'Không có ghi chú';

  @override
  String get invMatchesSystem => 'Khớp hệ thống';

  @override
  String invShortage(String amount, String unit) {
    return 'Thiếu $amount $unit';
  }

  @override
  String invSurplus(String amount, String unit) {
    return 'Thừa +$amount $unit';
  }

  @override
  String get invProjectedDifference => 'Chênh lệch dự kiến · chưa lưu';

  @override
  String invAuditRowMeta(String systemQty, String refCost, String unit) {
    return 'Tồn lúc bắt đầu $systemQty · Giá tham chiếu $refCost / $unit';
  }

  @override
  String get invExitUncertainTitle => 'Yêu cầu đang chờ đối chiếu';

  @override
  String get invExitUnsavedTitle => 'Còn bản nhập chưa lưu';

  @override
  String get invLeaveAndKeepDraft => 'Rời và giữ bản nhập';

  @override
  String get invSaveAndLeave => 'Lưu và rời';

  @override
  String get invDiscardAndLeave => 'Bỏ bản nhập và rời';

  @override
  String get invExitUncertainBody =>
      'Kết quả thao tác chưa được xác minh. Nếu rời màn hình, yêu cầu ban đầu và bản nhập vẫn được giữ trong phiên làm việc này để tiếp tục đối chiếu.';

  @override
  String get invExitUnsavedBody =>
      'Bản nhập được giữ khi chuyển trang hoặc quay lại trong cùng phiên làm việc. Đăng xuất hoặc đổi tài khoản/quyền sẽ xóa bản nhập chưa lưu.';

  @override
  String get invAuditListInfoBanner =>
      'Kiểm kê toàn bộ hàng hóa được theo dõi tại thời điểm bắt đầu. Nên thực hiện cuối ca hoặc lúc ít giao dịch.';

  @override
  String get invFilterAudits => 'Bộ lọc kiểm kê';

  @override
  String get invSearchAuditCodeOrNote => 'Tìm mã hoặc ghi chú kiểm kê';

  @override
  String get invAuditStatusFilter => 'Trạng thái kiểm kê';

  @override
  String get invAuditCode => 'Mã kiểm kê';

  @override
  String get invEmptyAudits => 'Chưa có phiên kiểm kê phù hợp.';

  @override
  String get invAuditSessionCol => 'Phiên kiểm kê';

  @override
  String get invProgressCol => 'Tiến độ';

  @override
  String invAuditProgressCell(int counted, int total, int changed) {
    return '$counted/$total đã đếm\n$changed dòng chênh lệch';
  }

  @override
  String invEndAudits(int count) {
    return 'Đã hiển thị tất cả $count phiếu kiểm kê';
  }

  @override
  String invAuditCardMeta(String warehouse, int changed, String date) {
    return '$warehouse · $changed dòng chênh lệch · Tạo $date';
  }

  @override
  String get invReconcileCreateTooltip => 'Đối chiếu yêu cầu tạo';

  @override
  String get invContinueDraftAuditTooltip => 'Tiếp tục phiên đang soạn';

  @override
  String get invStaleDialogTitle => 'Chưa chốt được kiểm kê';

  @override
  String get invStaleDialogBody =>
      'Trong lúc đếm, kho đã có nhập, xuất hoặc bếp đã dùng nguyên liệu. Số đã đếm không còn khớp với tồn lúc bắt đầu nên hệ thống không chốt, tránh làm lệch kho.';

  @override
  String get invStaleFactStockUnchanged => 'Tồn kho chưa bị thay đổi.';

  @override
  String get invStaleFactCountsKept => 'Số đã đếm vẫn được giữ để xem lại.';

  @override
  String get invStaleCanCancelHint =>
      'Hãy hủy phiên này và đếm lại ở phiên mới, nên làm lúc ít đơn.';

  @override
  String get invStaleManagerCancelHint =>
      'Người quản lý kiểm kê cần hủy phiên này để đếm lại ở phiên mới.';

  @override
  String get invLater => 'Để sau';

  @override
  String get invCancelAndRecount => 'Hủy phiên, đếm lại';

  @override
  String get invGotIt => 'Đã hiểu';

  @override
  String get invStaleNoticeText =>
      'Phiên này không chốt được vì tồn kho đã thay đổi trong lúc đếm.';

  @override
  String get invResolveAction => 'Xử lý';

  @override
  String get invAutoUpdateTitle => 'Cập nhật tự động';

  @override
  String invSkuPrefix(String sku) {
    return 'SKU: $sku';
  }

  @override
  String invSkuSpacePrefix(String sku) {
    return 'SKU $sku';
  }

  @override
  String get errPasswordConfirmationMismatch => 'Mật khẩu xác nhận không khớp.';

  @override
  String get errPasswordUnchanged =>
      'Mật khẩu mới phải khác mật khẩu hiện tại.';

  @override
  String get settingsAccountChangePasswordSubtitle =>
      'Cập nhật mật khẩu đăng nhập cho tài khoản này';

  @override
  String get authChangePasswordTitle => 'Đổi mật khẩu';

  @override
  String get authChangePasswordNotice =>
      'Sau khi đổi mật khẩu, tài khoản của bạn sẽ được đăng xuất khỏi tất cả thiết bị và cần đăng nhập lại.';

  @override
  String get authChangePasswordCurrentLabel => 'Mật khẩu hiện tại';

  @override
  String get authChangePasswordCurrentHint => 'Nhập mật khẩu hiện tại';

  @override
  String get authChangePasswordCurrentRequired =>
      'Vui lòng nhập mật khẩu hiện tại.';

  @override
  String get authChangePasswordCurrentTooLong =>
      'Mật khẩu hiện tại không được vượt quá 200 ký tự.';

  @override
  String get authChangePasswordCurrentIncorrect =>
      'Mật khẩu hiện tại không đúng.';

  @override
  String get authChangePasswordNewLabel => 'Mật khẩu mới';

  @override
  String get authChangePasswordNewHint => 'Nhập mật khẩu mới (8–100 ký tự)';

  @override
  String get authChangePasswordNewHelper =>
      'Tối thiểu 8 ký tự, tối đa 100 ký tự và khác mật khẩu hiện tại.';

  @override
  String get authChangePasswordNewRequired => 'Vui lòng nhập mật khẩu mới.';

  @override
  String get authChangePasswordNewLength =>
      'Mật khẩu mới phải từ 8 đến 100 ký tự.';

  @override
  String get authChangePasswordConfirmLabel => 'Xác nhận mật khẩu mới';

  @override
  String get authChangePasswordConfirmHint => 'Nhập lại mật khẩu mới';

  @override
  String get authChangePasswordConfirmRequired =>
      'Vui lòng xác nhận mật khẩu mới.';

  @override
  String get authChangePasswordConfirmLength =>
      'Mật khẩu xác nhận phải từ 8 đến 100 ký tự.';

  @override
  String get authChangePasswordSubmit => 'Đổi mật khẩu';

  @override
  String get authChangePasswordSubmitting => 'Đang đổi mật khẩu…';

  @override
  String get authChangePasswordSuccess =>
      'Đổi mật khẩu thành công, vui lòng đăng nhập lại.';

  @override
  String get kitchenRejectItemAction => 'Báo hết / Từ chối';

  @override
  String get kitchenRejectDialogTitle => 'Từ chối / Báo hết món';

  @override
  String get kitchenRejectReasonOutOfIngredients => 'Hết nguyên liệu';

  @override
  String get kitchenRejectReasonOutOfDish => 'Hết món';

  @override
  String get kitchenRejectReasonCookingIssue => 'Sự cố chế biến';

  @override
  String get kitchenRejectReasonLabel => 'Lý do từ chối';

  @override
  String get kitchenRejectReasonHint => 'Nhập lý do từ chối món…';

  @override
  String get kitchenRejectReasonRequired =>
      'Vui lòng nhập lý do từ chối hợp lệ.';

  @override
  String get kitchenRejectReasonTooLong =>
      'Lý do từ chối không được vượt quá 1000 ký tự.';

  @override
  String get kitchenRejectMarkOutOfStock =>
      'Đánh dấu món tạm hết hàng trên thực đơn';

  @override
  String get kitchenRejectCookingWarning =>
      'Nếu món có theo dõi tồn kho, nguyên liệu đã xuất sẽ được ghi nhận là hao hụt (không hoàn lại kho).';

  @override
  String get kitchenRejectConfirmAction => 'Xác nhận từ chối';

  @override
  String kitchenToastItemRejected(String itemName) {
    return 'Đã từ chối món $itemName.';
  }

  @override
  String kitchenToastItemRejectedOutOfStock(String itemName) {
    return 'Đã từ chối món $itemName. Đã chuyển món sang Tạm hết hàng.';
  }

  @override
  String get kitchenErrRejectTrackedCookingForbidden =>
      'Món này đang chế biến và đã trừ nguyên liệu trong kho. Vui lòng báo Quản lý hoặc Chủ quán xác nhận hủy.';

  @override
  String get kitchenErrRejectNoMenuAvailabilityPermission =>
      'Bạn không có quyền thay đổi trạng thái còn/hết hàng trên thực đơn.';

  @override
  String get kitchenErrRejectFeatureNotEntitled =>
      'Gói dịch vụ hiện chưa bật Màn hình bếp hoặc Quản lý thực đơn.';

  @override
  String get kitchenErrRejectPaidOrder =>
      'Không thể từ chối món trên đơn đã thanh toán. Vui lòng liên hệ thu ngân hoặc quản lý.';

  @override
  String get kitchenErrRejectItemNotEditable =>
      'Món đã hoàn thành hoặc đã phục vụ nên không thể từ chối. Đang tải lại danh sách.';

  @override
  String get kitchenErrRejectInvalidTransition =>
      'Đơn chưa gửi bếp hoặc đã kết thúc. Đang tải lại danh sách.';

  @override
  String get orderCancelCookingWarning =>
      'Món đang chế biến — nếu có theo dõi tồn kho, nguyên liệu đã xuất sẽ được tính là hao hụt và không cộng lại kho.';

  @override
  String get orderLineCookingCancelNoPermission =>
      'Món đang chế biến cần quyền hủy đơn (Quản lý / Chủ quán) để hủy.';

  @override
  String realtimeOrderItemRejected(
    String itemName,
    String target,
    String reason,
  ) {
    return 'Bếp từ chối món $itemName — $target (Lý do: $reason)';
  }

  @override
  String realtimeOrderItemRejectedNoReason(String itemName, String target) {
    return 'Bếp từ chối món $itemName — $target';
  }

  @override
  String get realtimeOrderItemRejectedFallback =>
      'Bếp vừa từ chối một món trong đơn hàng. Nhấn Xem đơn để kiểm tra.';

  @override
  String get realtimeOrderViewAction => 'Xem đơn';

  @override
  String get errItemOutOfStock =>
      'Món đã tạm hết hàng. Đang cập nhật lại thực đơn.';

  @override
  String get routePaymentGroupNew => 'Thanh toán gộp';

  @override
  String get paymentGroupActionButton => 'Thanh toán gộp';

  @override
  String get paymentGroupHistoryButton => 'Bill gộp';

  @override
  String get paymentGroupHistoryTitle => 'Lịch sử thanh toán gộp';

  @override
  String get paymentGroupHistoryEmpty => 'Chưa có hóa đơn thanh toán gộp nào.';

  @override
  String get paymentGroupSelectTitle => 'Chọn đơn cần thanh toán gộp';

  @override
  String get paymentGroupSelectHint =>
      'Chọn từ 2 đến 20 đơn chưa thanh toán (đã xác nhận trở lên, cùng loại tiền tệ).';

  @override
  String paymentGroupSelectedCount(int count) {
    return 'Đã chọn $count/20 đơn';
  }

  @override
  String get paymentGroupNoCandidates =>
      'Không có đơn chưa thanh toán đủ điều kiện gộp.';

  @override
  String get paymentGroupPreviewButton => 'Xem trước bill gộp';

  @override
  String get paymentGroupBackToSelection => 'Chọn lại đơn';

  @override
  String paymentGroupOrdersCount(int count) {
    return '$count đơn';
  }

  @override
  String get paymentGroupSubtotalLabel => 'Tạm tính';

  @override
  String get paymentGroupDiscountLabel => 'Giảm giá';

  @override
  String get paymentGroupTaxLabel => 'Thuế';

  @override
  String get paymentGroupServiceChargeLabel => 'Phí dịch vụ';

  @override
  String get paymentGroupTotalLabel => 'Tổng cộng';

  @override
  String get paymentGroupMethodLabel => 'Phương thức thanh toán';

  @override
  String get paymentGroupReferenceLabel => 'Mã giao dịch ngân hàng *';

  @override
  String get paymentGroupReferenceHint =>
      'Nhập mã tham chiếu hoặc giữ nội dung chuyển khoản';

  @override
  String get paymentGroupNoteLabel => 'Ghi chú (tùy chọn)';

  @override
  String get paymentGroupConfirmButton => 'Xác nhận đã thu tiền';

  @override
  String get paymentGroupRetryButton => 'Thử lại xác nhận cũ';

  @override
  String get paymentGroupRefreshPreviewButton => 'Cập nhật xem trước';

  @override
  String get paymentGroupRefreshPreviewHint =>
      'Đơn hàng hoặc số tiền vừa thay đổi. Hãy cập nhật xem trước trước khi thu tiền.';

  @override
  String get paymentGroupUncertainNotice =>
      'Kết quả thu tiền chưa xác minh được do lỗi kết nối. Bấm Thử lại để dùng đúng yêu cầu cũ, tránh thu trùng.';

  @override
  String get paymentGroupPaidBanner => 'Đã thu tiền gộp thành công';

  @override
  String get paymentGroupPaidReplayedNote =>
      'Yêu cầu trước đó đã được ghi nhận thành công.';

  @override
  String get paymentGroupCompleteOrdersButton =>
      'Hoàn tất tất cả đơn & đóng bàn';

  @override
  String paymentGroupCompletedBanner(int count) {
    return 'Đã hoàn tất $count đơn và đóng toàn bộ bàn liên quan.';
  }

  @override
  String get paymentGroupCompletePartialHint =>
      'Chỉ hoàn tất được khi mọi món của tất cả đơn đã được phục vụ xong.';

  @override
  String get paymentGroupDetailTitle => 'Hóa đơn thanh toán gộp';

  @override
  String get paymentGroupBadge => 'Thanh toán gộp';

  @override
  String get paymentGroupViewGroupBill => 'Xem bill gộp';

  @override
  String get paymentGroupReprintButton => 'Sao chép bill in';

  @override
  String get paymentGroupCopiedReceipt => 'Đã sao chép nội dung hóa đơn gộp.';

  @override
  String get paymentGroupStartAnother => 'Tạo bill gộp mới';

  @override
  String get paymentGroupQrTitle => 'Mã VietQR cho bill gộp';

  @override
  String get paymentGroupQrReload => 'Tải lại mã QR';

  @override
  String paymentGroupCurrencyLockedHint(String currency) {
    return 'Chỉ chọn được các đơn cùng loại tiền tệ ($currency).';
  }

  @override
  String get navPromotions => 'Khuyến mãi';

  @override
  String get errInvalidPromotionDateRange =>
      'Ngày kết thúc không được nhỏ hơn ngày bắt đầu.';

  @override
  String get errInvalidPromotionDiscountConfig =>
      'Cấu hình giảm giá không hợp lệ. Phần trăm phải nằm trong khoảng (0, 100) và giảm thẳng tiền không được đặt mức giảm tối đa.';

  @override
  String get errPromotionNotFound => 'Không tìm thấy chương trình khuyến mãi.';

  @override
  String get errPromotionCodeAlreadyExists =>
      'Mã khuyến mãi đã tồn tại trong nhà hàng.';

  @override
  String get errPromotionUsageLimitBelowUsed =>
      'Giới hạn số lượt mới không được nhỏ hơn số lượt đã sử dụng.';

  @override
  String get errPromotionArchived =>
      'Chương trình khuyến mãi đã lưu trữ, không thể sửa hoặc kích hoạt lại.';

  @override
  String get errPromotionNotActive =>
      'Chương trình khuyến mãi đang tạm dừng hoặc đã lưu trữ.';

  @override
  String get errPromotionNotStarted =>
      'Chương trình khuyến mãi chưa đến ngày áp dụng.';

  @override
  String get errPromotionExpired => 'Chương trình khuyến mãi đã hết hạn.';

  @override
  String get errPromotionQuotaExhausted =>
      'Chương trình khuyến mãi đã hết lượt sử dụng.';

  @override
  String get errPromotionMinOrderNotMet =>
      'Giá trị đơn hàng chưa đạt mức tối thiểu để áp dụng khuyến mãi.';

  @override
  String get errPromotionDiscountExceedsOrderTotal =>
      'Mức giảm lớn hơn hoặc bằng tổng đơn hàng (tổng thanh toán phải lớn hơn 0).';

  @override
  String get errOrderAlreadyHasPromotion =>
      'Đơn hàng đã áp một khuyến mãi. Vui lòng gỡ khuyến mãi hiện tại trước khi áp mã khác.';

  @override
  String get errOrderHasNoPromotion =>
      'Đơn hàng hiện chưa có khuyến mãi nào để gỡ.';

  @override
  String get errOrderNotPromotable =>
      'Đơn hàng đã thanh toán, hoàn tất hoặc đã hủy nên không thể thay đổi khuyến mãi.';

  @override
  String get errConcurrentPromotionUpdate =>
      'Chương trình khuyến mãi vừa được cập nhật ở nơi khác. Vui lòng tải lại để xem bản mới nhất.';

  @override
  String get promotionErrInvalidResponse =>
      'Dữ liệu khuyến mãi trả về không hợp lệ. Vui lòng tải lại.';

  @override
  String get promotionErrAccessChanged =>
      'Quyền truy cập khuyến mãi vừa thay đổi.';

  @override
  String get promotionNoViewPermission =>
      'Bạn không có quyền xem chương trình khuyến mãi.';

  @override
  String get promotionSearchHint => 'Tìm theo mã hoặc tên khuyến mãi…';

  @override
  String get promotionFilterTitle => 'Lọc khuyến mãi';

  @override
  String get promotionFilterStatus => 'Trạng thái cấu hình';

  @override
  String get promotionFilterDiscountType => 'Loại giảm giá';

  @override
  String get promotionFilterActiveOnDate => 'Hiệu lực vào ngày';

  @override
  String get promotionFilterPickDate => 'Chọn ngày kiểm tra hiệu lực';

  @override
  String get promotionFilterAnyDate => 'Mọi ngày';

  @override
  String get promotionFilterSortBy => 'Sắp xếp theo';

  @override
  String get promotionFilterDirection => 'Thứ tự';

  @override
  String get promotionSortStartDate => 'Ngày bắt đầu';

  @override
  String get promotionSortEndDate => 'Ngày kết thúc';

  @override
  String get promotionSortCreatedAt => 'Ngày tạo';

  @override
  String get promotionSortUpdatedAt => 'Ngày cập nhật';

  @override
  String get promotionSortCode => 'Mã khuyến mãi';

  @override
  String get promotionSortName => 'Tên chương trình';

  @override
  String get promotionSortDesc => 'Giảm dần';

  @override
  String get promotionSortAsc => 'Tăng dần';

  @override
  String get promotionFilterAll => 'Tất cả';

  @override
  String get promotionStatusActive => 'Đang bật';

  @override
  String get promotionStatusPaused => 'Tạm dừng';

  @override
  String get promotionStatusArchived => 'Đã lưu trữ';

  @override
  String get promotionEffectiveScheduled => 'Chưa bắt đầu';

  @override
  String get promotionEffectiveRunning => 'Đang chạy';

  @override
  String get promotionEffectiveExhausted => 'Hết lượt';

  @override
  String get promotionEffectiveExpired => 'Hết hạn';

  @override
  String get promotionEffectivePaused => 'Tạm dừng';

  @override
  String get promotionEffectiveArchived => 'Đã lưu trữ';

  @override
  String get promotionDiscountTypePercentage => 'Giảm theo %';

  @override
  String get promotionDiscountTypeFixedAmount => 'Giảm thẳng tiền';

  @override
  String get promotionCreateTitle => 'Tạo khuyến mãi mới';

  @override
  String get promotionEditTitle => 'Chỉnh sửa khuyến mãi';

  @override
  String get promotionDetailTitle => 'Chi tiết khuyến mãi';

  @override
  String get promotionCreateTooltip => 'Tạo khuyến mãi mới';

  @override
  String get promotionSaveSuccess => 'Đã lưu chương trình khuyến mãi.';

  @override
  String get promotionCreateSuccess => 'Đã tạo chương trình khuyến mãi mới.';

  @override
  String get promotionStatusUpdateSuccess =>
      'Đã cập nhật trạng thái khuyến mãi.';

  @override
  String get promotionEmptyTitle => 'Chưa có chương trình khuyến mãi';

  @override
  String get promotionEmptyHint =>
      'Tạo chương trình khuyến mãi đầu tiên để áp dụng giảm giá trên đơn hàng.';

  @override
  String get promotionEmptyFilteredTitle => 'Không tìm thấy khuyến mãi phù hợp';

  @override
  String get promotionEmptyFilteredHint =>
      'Thử thay đổi từ khóa hoặc xóa bớt bộ lọc.';

  @override
  String promotionEndOfList(int count) {
    return 'Đã hiển thị $count khuyến mãi';
  }

  @override
  String get promotionFieldCode => 'Mã khuyến mãi *';

  @override
  String get promotionFieldCodeHint => 'VD: SALE15, KHAI_TRUONG';

  @override
  String get promotionFieldCodeHelper =>
      '2–50 ký tự gồm A-Z, 0-9, _ hoặc - (tự viết hoa).';

  @override
  String get promotionFieldCodeLockedHelper =>
      'Mã khuyến mãi không thể thay đổi sau khi tạo.';

  @override
  String get promotionFieldName => 'Tên chương trình *';

  @override
  String get promotionFieldNameHint => 'VD: Giảm 15% tối đa 50k';

  @override
  String get promotionFieldDescription => 'Mô tả';

  @override
  String get promotionFieldDescriptionHint =>
      'Điều kiện áp dụng hoặc ghi chú nội bộ';

  @override
  String get promotionFieldDiscountType => 'Hình thức giảm giá';

  @override
  String get promotionFieldDiscountPercent => 'Phần trăm giảm (%) *';

  @override
  String get promotionFieldDiscountAmount => 'Số tiền giảm *';

  @override
  String get promotionFieldMaxDiscount => 'Giảm tối đa (tùy chọn)';

  @override
  String get promotionFieldMaxDiscountHelper =>
      'Bỏ trống nếu không giới hạn mức giảm tối đa.';

  @override
  String get promotionFieldMinOrder => 'Đơn hàng tối thiểu';

  @override
  String get promotionFieldMinOrderHelper =>
      'Để trống hoặc 0 nếu áp dụng cho mọi đơn.';

  @override
  String get promotionFieldStartDate => 'Ngày bắt đầu *';

  @override
  String get promotionFieldEndDate => 'Ngày kết thúc *';

  @override
  String get promotionFieldUsageLimit => 'Giới hạn số lượt (tùy chọn)';

  @override
  String get promotionFieldUsageLimitHelper =>
      'Để trống nếu không giới hạn lượt sử dụng.';

  @override
  String promotionFieldUsageLimitUsedHelper(int used) {
    return 'Đã sử dụng $used lượt. Giới hạn mới phải từ $used trở lên.';
  }

  @override
  String get promotionValCodeRequired => 'Vui lòng nhập mã khuyến mãi.';

  @override
  String get promotionValCodeFormat =>
      'Mã phải dài 2–50 ký tự, chỉ gồm chữ cái A-Z, số 0-9, _ và -.';

  @override
  String get promotionValNameRequired => 'Vui lòng nhập tên chương trình.';

  @override
  String get promotionValNameTooLong => 'Tên chương trình tối đa 150 ký tự.';

  @override
  String get promotionValDescriptionTooLong => 'Mô tả tối đa 500 ký tự.';

  @override
  String get promotionValPercentRange =>
      'Phần trăm giảm phải lớn hơn 0 và nhỏ hơn 100.';

  @override
  String get promotionValAmountPositive => 'Số tiền giảm phải lớn hơn 0.';

  @override
  String get promotionValMaxDiscountPositive =>
      'Mức giảm tối đa phải lớn hơn 0.';

  @override
  String get promotionValMaxDiscountForbidden =>
      'Loại giảm thẳng tiền không được đặt mức giảm tối đa.';

  @override
  String get promotionValMinOrderNonNegative =>
      'Giá trị đơn tối thiểu không được âm.';

  @override
  String get promotionValDateRange =>
      'Ngày kết thúc phải lớn hơn hoặc bằng ngày bắt đầu.';

  @override
  String get promotionValUsageLimitMin =>
      'Giới hạn số lượt phải là số nguyên từ 1 trở lên.';

  @override
  String promotionValUsageLimitBelowUsed(int used) {
    return 'Giới hạn mới không được nhỏ hơn $used lượt đã dùng.';
  }

  @override
  String promotionSummaryPercent(String percent) {
    return 'Giảm $percent%';
  }

  @override
  String promotionSummaryPercentCapped(String percent, String cap) {
    return 'Giảm $percent% (tối đa $cap)';
  }

  @override
  String promotionSummaryFixed(String amount) {
    return 'Giảm $amount';
  }

  @override
  String promotionMinOrderTag(String amount) {
    return 'Đơn từ $amount';
  }

  @override
  String get promotionNoMinOrder => 'Không yêu cầu đơn tối thiểu';

  @override
  String promotionUsageLimited(int used, int limit, int remaining) {
    return 'Đã dùng $used/$limit · Còn $remaining';
  }

  @override
  String promotionUsageUnlimited(int used) {
    return 'Đã dùng $used · Không giới hạn';
  }

  @override
  String promotionRemainingCount(int remaining) {
    return 'Còn $remaining lượt';
  }

  @override
  String get promotionUnlimitedShort => 'Không giới hạn lượt';

  @override
  String promotionDateRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get promotionActionViewDetail => 'Xem chi tiết';

  @override
  String get promotionActionEdit => 'Chỉnh sửa';

  @override
  String get promotionActionPause => 'Tạm dừng';

  @override
  String get promotionActionActivate => 'Kích hoạt lại';

  @override
  String get promotionActionArchive => 'Lưu trữ';

  @override
  String get promotionConfirmPauseTitle => 'Tạm dừng khuyến mãi?';

  @override
  String promotionConfirmPauseMessage(String name, String code) {
    return 'Chương trình \"$name\" ($code) sẽ ngừng áp dụng cho đơn hàng mới cho đến khi bạn kích hoạt lại.';
  }

  @override
  String get promotionConfirmActivateTitle => 'Kích hoạt khuyến mãi?';

  @override
  String promotionConfirmActivateMessage(String name, String code) {
    return 'Chương trình \"$name\" ($code) sẽ được bật lại theo khung ngày hiệu lực và lượt dùng còn lại.';
  }

  @override
  String get promotionConfirmArchiveTitle => 'Lưu trữ khuyến mãi?';

  @override
  String promotionConfirmArchiveMessage(String name, String code) {
    return 'Chương trình \"$name\" ($code) sẽ chuyển sang Đã lưu trữ. Sau khi lưu trữ, bạn không thể chỉnh sửa hoặc kích hoạt lại chương trình này.';
  }

  @override
  String get promotionDetailSectionRules => 'Quy tắc giảm giá';

  @override
  String get promotionDetailSectionSchedule => 'Hiệu lực & Lượt dùng';

  @override
  String get promotionDetailSectionAudit => 'Thông tin cập nhật';

  @override
  String get promotionDetailCurrencyLabel => 'Tiền tệ';

  @override
  String get promotionDetailCreatedAt => 'Tạo lúc';

  @override
  String get promotionDetailUpdatedAt => 'Cập nhật lúc';

  @override
  String get promotionDetailVersion => 'Phiên bản';

  @override
  String get promotionReloadLatest => 'Tải bản mới nhất';

  @override
  String get orderPromotionApplyBtn => 'Áp khuyến mãi';

  @override
  String get orderPromotionRemoveBtn => 'Gỡ khuyến mãi';

  @override
  String orderPromotionDiscountLabel(String code) {
    return 'Giảm giá ($code)';
  }

  @override
  String get orderPromotionDialogTitle => 'Áp dụng khuyến mãi';

  @override
  String get orderPromotionManualCodeLabel => 'Nhập mã khuyến mãi';

  @override
  String get orderPromotionManualCodeHint => 'VD: SALE15';

  @override
  String get orderPromotionApplyCodeBtn => 'Áp dụng';

  @override
  String get orderPromotionEligibleSection => 'Khuyến mãi khả dụng cho đơn';

  @override
  String get orderPromotionEligibleEmpty =>
      'Chưa có khuyến mãi khả dụng cho đơn này. Bạn vẫn có thể nhập mã thủ công ở trên.';

  @override
  String orderPromotionEstimatedSavings(String amount) {
    return 'Ước tính giảm $amount';
  }

  @override
  String orderPromotionApplySuccess(String code) {
    return 'Đã áp dụng khuyến mãi $code.';
  }

  @override
  String get orderPromotionRemoveTitle => 'Gỡ khuyến mãi khỏi đơn?';

  @override
  String orderPromotionRemoveMessage(String name, String code) {
    return 'Khuyến mãi \"$name\" ($code) sẽ bị gỡ và tổng tiền đơn hàng sẽ được tính lại.';
  }

  @override
  String get orderPromotionRemoveSuccess => 'Đã gỡ khuyến mãi khỏi đơn hàng.';

  @override
  String get orderPromotionOrderChangedNote =>
      'Đơn hàng vừa được cập nhật. Vui lòng đóng và mở lại để xem khuyến mãi phù hợp nhất.';

  @override
  String orderPaymentDiscountSummary(String subtotal, String discount) {
    return 'Tạm tính $subtotal · Giảm $discount';
  }

  @override
  String orderPaymentPromotionSummary(
    String subtotal,
    String code,
    String discount,
  ) {
    return 'Tạm tính $subtotal · Mã $code (-$discount)';
  }
}
