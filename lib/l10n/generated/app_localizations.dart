import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xây POS'**
  String get appTitle;

  /// No description provided for @settingsAppSection.
  ///
  /// In vi, this message translates to:
  /// **'Ứng dụng'**
  String get settingsAppSection;

  /// No description provided for @settingsLanguage.
  ///
  /// In vi, this message translates to:
  /// **'Ngôn ngữ'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageDialogTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chọn ngôn ngữ'**
  String get settingsLanguageDialogTitle;

  /// No description provided for @settingsLanguageVietnamese.
  ///
  /// In vi, this message translates to:
  /// **'Tiếng Việt'**
  String get settingsLanguageVietnamese;

  /// No description provided for @settingsLanguageEnglish.
  ///
  /// In vi, this message translates to:
  /// **'English'**
  String get settingsLanguageEnglish;

  /// No description provided for @settingsLanguageSaveError.
  ///
  /// In vi, this message translates to:
  /// **'Đã đổi ngôn ngữ nhưng chưa lưu được cho lần mở app sau.'**
  String get settingsLanguageSaveError;

  /// No description provided for @settingsLanguageReadError.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đọc được ngôn ngữ đã lưu.'**
  String get settingsLanguageReadError;

  /// No description provided for @settingsAutoUpdateReadError.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đọc được lựa chọn đã lưu. Bạn có thể bật lại khi cần.'**
  String get settingsAutoUpdateReadError;

  /// No description provided for @settingsAutoUpdateSaveError.
  ///
  /// In vi, this message translates to:
  /// **'Lựa chọn đã áp dụng nhưng chưa được lưu cho lần mở app sau.'**
  String get settingsAutoUpdateSaveError;

  /// No description provided for @settingsAutoUpdateTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật tự động'**
  String get settingsAutoUpdateTitle;

  /// No description provided for @settingsAutoUpdateSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Tự nhận đơn, món và cảnh báo mới mà không cần tải lại.'**
  String get settingsAutoUpdateSubtitle;

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In vi, this message translates to:
  /// **'Chính sách quyền riêng tư'**
  String get settingsPrivacyPolicy;

  /// No description provided for @settingsTermsOfUse.
  ///
  /// In vi, this message translates to:
  /// **'Điều khoản sử dụng'**
  String get settingsTermsOfUse;

  /// No description provided for @settingsVersion.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản'**
  String get settingsVersion;

  /// No description provided for @commonClose.
  ///
  /// In vi, this message translates to:
  /// **'Đóng'**
  String get commonClose;

  /// No description provided for @commonBack.
  ///
  /// In vi, this message translates to:
  /// **'Quay lại'**
  String get commonBack;

  /// No description provided for @commonCancel.
  ///
  /// In vi, this message translates to:
  /// **'Huỷ'**
  String get commonCancel;

  /// No description provided for @commonCancelAlt.
  ///
  /// In vi, this message translates to:
  /// **'Hủy'**
  String get commonCancelAlt;

  /// No description provided for @commonEdit.
  ///
  /// In vi, this message translates to:
  /// **'Sửa'**
  String get commonEdit;

  /// No description provided for @commonSave.
  ///
  /// In vi, this message translates to:
  /// **'Lưu'**
  String get commonSave;

  /// No description provided for @commonConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận'**
  String get commonConfirm;

  /// No description provided for @commonRetry.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại'**
  String get commonRetry;

  /// No description provided for @commonRefresh.
  ///
  /// In vi, this message translates to:
  /// **'Làm mới'**
  String get commonRefresh;

  /// No description provided for @commonLoadMore.
  ///
  /// In vi, this message translates to:
  /// **'Tải thêm'**
  String get commonLoadMore;

  /// No description provided for @commonSearch.
  ///
  /// In vi, this message translates to:
  /// **'Tìm kiếm'**
  String get commonSearch;

  /// No description provided for @commonClearSearch.
  ///
  /// In vi, this message translates to:
  /// **'Xoá tìm kiếm'**
  String get commonClearSearch;

  /// No description provided for @commonFilter.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc'**
  String get commonFilter;

  /// No description provided for @commonClearFilter.
  ///
  /// In vi, this message translates to:
  /// **'Xóa bộ lọc'**
  String get commonClearFilter;

  /// No description provided for @commonCloseFilter.
  ///
  /// In vi, this message translates to:
  /// **'Đóng bộ lọc'**
  String get commonCloseFilter;

  /// No description provided for @commonMenu.
  ///
  /// In vi, this message translates to:
  /// **'Menu'**
  String get commonMenu;

  /// No description provided for @commonMore.
  ///
  /// In vi, this message translates to:
  /// **'Khác'**
  String get commonMore;

  /// No description provided for @commonLogout.
  ///
  /// In vi, this message translates to:
  /// **'Đăng xuất'**
  String get commonLogout;

  /// No description provided for @commonCopy.
  ///
  /// In vi, this message translates to:
  /// **'Sao chép'**
  String get commonCopy;

  /// No description provided for @commonOpen.
  ///
  /// In vi, this message translates to:
  /// **'Mở'**
  String get commonOpen;

  /// No description provided for @commonCloseMenu.
  ///
  /// In vi, this message translates to:
  /// **'Đóng menu'**
  String get commonCloseMenu;

  /// No description provided for @commonCloseNotice.
  ///
  /// In vi, this message translates to:
  /// **'Đóng thông báo'**
  String get commonCloseNotice;

  /// No description provided for @commonExitAppTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thoát ứng dụng?'**
  String get commonExitAppTitle;

  /// No description provided for @commonExitAppMessage.
  ///
  /// In vi, this message translates to:
  /// **'Bạn có chắc muốn thoát không?'**
  String get commonExitAppMessage;

  /// No description provided for @commonStay.
  ///
  /// In vi, this message translates to:
  /// **'Ở lại'**
  String get commonStay;

  /// No description provided for @commonExit.
  ///
  /// In vi, this message translates to:
  /// **'Thoát'**
  String get commonExit;

  /// No description provided for @navCategorySalesOps.
  ///
  /// In vi, this message translates to:
  /// **'BÁN HÀNG & VẬN HÀNH'**
  String get navCategorySalesOps;

  /// No description provided for @navCategoryKitchen.
  ///
  /// In vi, this message translates to:
  /// **'BẾP'**
  String get navCategoryKitchen;

  /// No description provided for @navCategoryManagement.
  ///
  /// In vi, this message translates to:
  /// **'QUẢN LÝ'**
  String get navCategoryManagement;

  /// No description provided for @navCategoryReports.
  ///
  /// In vi, this message translates to:
  /// **'BÁO CÁO'**
  String get navCategoryReports;

  /// No description provided for @navCategoryInventory.
  ///
  /// In vi, this message translates to:
  /// **'KHO'**
  String get navCategoryInventory;

  /// No description provided for @navCategoryAccount.
  ///
  /// In vi, this message translates to:
  /// **'TÀI KHOẢN'**
  String get navCategoryAccount;

  /// No description provided for @navOverview.
  ///
  /// In vi, this message translates to:
  /// **'Tổng quan'**
  String get navOverview;

  /// No description provided for @navOrders.
  ///
  /// In vi, this message translates to:
  /// **'Đơn hàng'**
  String get navOrders;

  /// No description provided for @navOrderCreate.
  ///
  /// In vi, this message translates to:
  /// **'Gọi món'**
  String get navOrderCreate;

  /// No description provided for @navTakeawayOrders.
  ///
  /// In vi, this message translates to:
  /// **'Đơn mang đi'**
  String get navTakeawayOrders;

  /// No description provided for @navTakeawayShort.
  ///
  /// In vi, this message translates to:
  /// **'Mang đi'**
  String get navTakeawayShort;

  /// No description provided for @navKitchenDisplay.
  ///
  /// In vi, this message translates to:
  /// **'Màn hình bếp'**
  String get navKitchenDisplay;

  /// No description provided for @navKitchenShort.
  ///
  /// In vi, this message translates to:
  /// **'Bếp'**
  String get navKitchenShort;

  /// No description provided for @navStaff.
  ///
  /// In vi, this message translates to:
  /// **'Nhân viên'**
  String get navStaff;

  /// No description provided for @navMenu.
  ///
  /// In vi, this message translates to:
  /// **'Thực đơn'**
  String get navMenu;

  /// No description provided for @navTables.
  ///
  /// In vi, this message translates to:
  /// **'Sơ đồ bàn'**
  String get navTables;

  /// No description provided for @navTablesShort.
  ///
  /// In vi, this message translates to:
  /// **'Bàn'**
  String get navTablesShort;

  /// No description provided for @navDailyRevenue.
  ///
  /// In vi, this message translates to:
  /// **'Doanh thu ngày'**
  String get navDailyRevenue;

  /// No description provided for @navReports.
  ///
  /// In vi, this message translates to:
  /// **'Báo cáo'**
  String get navReports;

  /// No description provided for @navReferenceMargin.
  ///
  /// In vi, this message translates to:
  /// **'Giá vốn & lãi tham chiếu'**
  String get navReferenceMargin;

  /// No description provided for @navCashbook.
  ///
  /// In vi, this message translates to:
  /// **'Sổ thu chi'**
  String get navCashbook;

  /// No description provided for @navInventory.
  ///
  /// In vi, this message translates to:
  /// **'Tồn kho'**
  String get navInventory;

  /// No description provided for @navInventoryDocuments.
  ///
  /// In vi, this message translates to:
  /// **'Chứng từ kho'**
  String get navInventoryDocuments;

  /// No description provided for @navInventoryAlerts.
  ///
  /// In vi, this message translates to:
  /// **'Cảnh báo tồn kho'**
  String get navInventoryAlerts;

  /// No description provided for @navInventoryAudits.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm kê'**
  String get navInventoryAudits;

  /// No description provided for @navSettings.
  ///
  /// In vi, this message translates to:
  /// **'Cài đặt'**
  String get navSettings;

  /// No description provided for @navSearchFeaturesHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm chức năng…'**
  String get navSearchFeaturesHint;

  /// No description provided for @navNoPermissionsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chưa được cấp quyền'**
  String get navNoPermissionsTitle;

  /// No description provided for @navNoPermissionsHint.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản chưa có chức năng nào. Liên hệ chủ quán để được phân quyền.'**
  String get navNoPermissionsHint;

  /// No description provided for @navNoMatchingFeature.
  ///
  /// In vi, this message translates to:
  /// **'Không có chức năng “{query}”'**
  String navNoMatchingFeature(String query);

  /// No description provided for @navNoMatchingFeatureHint.
  ///
  /// In vi, this message translates to:
  /// **'Thử từ khác, ví dụ: đơn, kho, báo cáo.'**
  String get navNoMatchingFeatureHint;

  /// No description provided for @navSearchResultsCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} kết quả'**
  String navSearchResultsCount(int count);

  /// No description provided for @navCollapseGroup.
  ///
  /// In vi, this message translates to:
  /// **'Thu gọn {group}'**
  String navCollapseGroup(String group);

  /// No description provided for @navExpandGroup.
  ///
  /// In vi, this message translates to:
  /// **'Mở rộng {group}'**
  String navExpandGroup(String group);

  /// No description provided for @navPackageLabel.
  ///
  /// In vi, this message translates to:
  /// **'Gói {code}'**
  String navPackageLabel(String code);

  /// No description provided for @navBadgeItems.
  ///
  /// In vi, this message translates to:
  /// **'{count} mục'**
  String navBadgeItems(int count);

  /// No description provided for @navNoAccessibleFeature.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản chưa được cấp quyền truy cập chức năng nào.'**
  String get navNoAccessibleFeature;

  /// No description provided for @navSelectFeatureHint.
  ///
  /// In vi, this message translates to:
  /// **'Chọn chức năng từ menu.'**
  String get navSelectFeatureHint;

  /// No description provided for @navScreenComingSoon.
  ///
  /// In vi, this message translates to:
  /// **'Màn hình {label} đang được hoàn thiện.'**
  String navScreenComingSoon(String label);

  /// No description provided for @routeOrderDetail.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết đơn hàng'**
  String get routeOrderDetail;

  /// No description provided for @routeRecipe.
  ///
  /// In vi, this message translates to:
  /// **'Công thức'**
  String get routeRecipe;

  /// No description provided for @routeWarehouses.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý kho'**
  String get routeWarehouses;

  /// No description provided for @routeAlertDetail.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết cảnh báo'**
  String get routeAlertDetail;

  /// No description provided for @routeStockAuditCreate.
  ///
  /// In vi, this message translates to:
  /// **'Tạo kiểm kê'**
  String get routeStockAuditCreate;

  /// No description provided for @routeStockAuditDetail.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết kiểm kê'**
  String get routeStockAuditDetail;

  /// No description provided for @routeStockDocumentCreate.
  ///
  /// In vi, this message translates to:
  /// **'Tạo chứng từ'**
  String get routeStockDocumentCreate;

  /// No description provided for @routeStockDocumentDetail.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết chứng từ'**
  String get routeStockDocumentDetail;

  /// No description provided for @routeInventoryTransactions.
  ///
  /// In vi, this message translates to:
  /// **'Biến động kho'**
  String get routeInventoryTransactions;

  /// No description provided for @routeInventoryTransactionHistory.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử biến động kho'**
  String get routeInventoryTransactionHistory;

  /// No description provided for @realtimeQrNewWithTakeaway.
  ///
  /// In vi, this message translates to:
  /// **'Có {total} yêu cầu QR mới chờ duyệt ({takeaway} mang đi).'**
  String realtimeQrNewWithTakeaway(int total, int takeaway);

  /// No description provided for @realtimeQrNewTableOnly.
  ///
  /// In vi, this message translates to:
  /// **'Có {tables} yêu cầu QR tại bàn mới chờ duyệt.'**
  String realtimeQrNewTableOnly(int tables);

  /// No description provided for @realtimeKitchenNewItems.
  ///
  /// In vi, this message translates to:
  /// **'Bếp có {count} lượt món mới cần chế biến.'**
  String realtimeKitchenNewItems(int count);

  /// No description provided for @realtimeBannerHalted.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật tự động đang dừng. Dữ liệu chỉ mới khi bạn tải lại màn hình.'**
  String get realtimeBannerHalted;

  /// No description provided for @realtimeBannerReconnecting.
  ///
  /// In vi, this message translates to:
  /// **'Mất kết nối cập nhật tức thời. Đang thử kết nối lại…'**
  String get realtimeBannerReconnecting;

  /// No description provided for @realtimeBannerRecovered.
  ///
  /// In vi, this message translates to:
  /// **'Đã kết nối lại.'**
  String get realtimeBannerRecovered;

  /// No description provided for @startupConfigErrorTitle.
  ///
  /// In vi, this message translates to:
  /// **'Không tải được cấu hình'**
  String get startupConfigErrorTitle;

  /// No description provided for @startupConfigErrorMessage.
  ///
  /// In vi, this message translates to:
  /// **'Hãy cập nhật hoặc cài lại ứng dụng, sau đó thử lại.'**
  String get startupConfigErrorMessage;

  /// No description provided for @qrPrintCard.
  ///
  /// In vi, this message translates to:
  /// **'Thẻ in'**
  String get qrPrintCard;

  /// No description provided for @qrCodeLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mã QR'**
  String get qrCodeLabel;

  /// No description provided for @qrSavedFile.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu {fileName}.'**
  String qrSavedFile(String fileName);

  /// No description provided for @qrSaveFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không lưu được tệp. Vui lòng thử lại.'**
  String get qrSaveFailed;

  /// No description provided for @qrLinkCopied.
  ///
  /// In vi, this message translates to:
  /// **'Đã sao chép đường dẫn.'**
  String get qrLinkCopied;

  /// No description provided for @qrOpenLinkFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được liên kết.'**
  String get qrOpenLinkFailed;

  /// No description provided for @qrCardSemantic.
  ///
  /// In vi, this message translates to:
  /// **'Thẻ QR'**
  String get qrCardSemantic;

  /// No description provided for @qrRenderFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không hiển thị được ảnh QR.'**
  String get qrRenderFailed;

  /// No description provided for @qrLoadFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không tải được ảnh QR.'**
  String get qrLoadFailed;

  /// No description provided for @qrCustomerScanLink.
  ///
  /// In vi, this message translates to:
  /// **'Đường dẫn khách quét'**
  String get qrCustomerScanLink;

  /// No description provided for @qrSharePrintCard.
  ///
  /// In vi, this message translates to:
  /// **'Chia sẻ / lưu thẻ in'**
  String get qrSharePrintCard;

  /// No description provided for @qrShareQrCode.
  ///
  /// In vi, this message translates to:
  /// **'Chia sẻ / lưu mã QR'**
  String get qrShareQrCode;

  /// No description provided for @qrDownloadPrintCard.
  ///
  /// In vi, this message translates to:
  /// **'Tải thẻ in'**
  String get qrDownloadPrintCard;

  /// No description provided for @qrDownloadQrCode.
  ///
  /// In vi, this message translates to:
  /// **'Tải mã QR'**
  String get qrDownloadQrCode;

  /// No description provided for @elapsedJustNow.
  ///
  /// In vi, this message translates to:
  /// **'Vừa vào'**
  String get elapsedJustNow;

  /// No description provided for @elapsedMinutes.
  ///
  /// In vi, this message translates to:
  /// **'{minutes} phút'**
  String elapsedMinutes(int minutes);

  /// No description provided for @elapsedHours.
  ///
  /// In vi, this message translates to:
  /// **'{hours} giờ'**
  String elapsedHours(int hours);

  /// No description provided for @elapsedHoursMinutes.
  ///
  /// In vi, this message translates to:
  /// **'{hours} giờ {minutes} phút'**
  String elapsedHoursMinutes(int hours, int minutes);

  /// No description provided for @elapsedDays.
  ///
  /// In vi, this message translates to:
  /// **'{days} ngày'**
  String elapsedDays(int days);

  /// No description provided for @elapsedDaysHours.
  ///
  /// In vi, this message translates to:
  /// **'{days} ngày {hours} giờ'**
  String elapsedDaysHours(int days, int hours);

  /// No description provided for @errGeneric.
  ///
  /// In vi, this message translates to:
  /// **'Đã xảy ra lỗi. Vui lòng thử lại.'**
  String get errGeneric;

  /// No description provided for @errGenericShort.
  ///
  /// In vi, this message translates to:
  /// **'Đã xảy ra lỗi.'**
  String get errGenericShort;

  /// No description provided for @errNetwork.
  ///
  /// In vi, this message translates to:
  /// **'Không thể kết nối đến máy chủ. Vui lòng thử lại.'**
  String get errNetwork;

  /// No description provided for @errServerInternal.
  ///
  /// In vi, this message translates to:
  /// **'Đã xảy ra lỗi trên máy chủ. Vui lòng thử lại sau.'**
  String get errServerInternal;

  /// No description provided for @errOperationFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không thể thực hiện thao tác ({code}).'**
  String errOperationFailed(String code);

  /// No description provided for @errInsufficientAvailableStockShortage.
  ///
  /// In vi, this message translates to:
  /// **'Kho không đủ nguyên liệu cho một số món. Chưa có thay đổi nào được lưu.'**
  String get errInsufficientAvailableStockShortage;

  /// No description provided for @errCostPriceRequired.
  ///
  /// In vi, this message translates to:
  /// **'Nhập giá vốn tham chiếu để xác nhận cấu hình.'**
  String get errCostPriceRequired;

  /// No description provided for @errInvalidCostConfiguration.
  ///
  /// In vi, this message translates to:
  /// **'Chưa cấu hình giá vốn không thể đi kèm giá dương. Hãy chọn đặt giá hoặc xóa cấu hình.'**
  String get errInvalidCostConfiguration;

  /// No description provided for @errActiveRecipeRequired.
  ///
  /// In vi, this message translates to:
  /// **'Cần một công thức hiện hành hợp lệ trước khi bật sử dụng hoặc gửi món dùng công thức.'**
  String get errActiveRecipeRequired;

  /// No description provided for @errRecipeApplicationEnabled.
  ///
  /// In vi, this message translates to:
  /// **'Món đang sử dụng công thức này. Hãy tắt sử dụng công thức trước khi lưu trữ phiên bản hiện hành.'**
  String get errRecipeApplicationEnabled;

  /// No description provided for @errIngredientCostNotConfigured.
  ///
  /// In vi, this message translates to:
  /// **'Chưa thể ước tính giá vốn vì có nguyên liệu chưa cấu hình giá tham chiếu.'**
  String get errIngredientCostNotConfigured;

  /// No description provided for @errInvalidImage.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ hỗ trợ ảnh JPG, PNG hoặc WebP.'**
  String get errInvalidImage;

  /// No description provided for @errImageTooLarge.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh vượt quá 5 MB. Hãy chọn ảnh nhỏ hơn.'**
  String get errImageTooLarge;

  /// No description provided for @errImageUploadFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được ảnh lên. Vui lòng thử lại.'**
  String get errImageUploadFailed;

  /// No description provided for @errImageStorageNotConfigured.
  ///
  /// In vi, this message translates to:
  /// **'Máy chủ chưa được cấu hình nơi lưu ảnh. Hãy liên hệ quản trị viên.'**
  String get errImageStorageNotConfigured;

  /// No description provided for @errLowStockAlertNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy cảnh báo hoặc bạn không có quyền truy cập.'**
  String get errLowStockAlertNotFound;

  /// No description provided for @errInvalidLowStockAlertTransition.
  ///
  /// In vi, this message translates to:
  /// **'Đợt cảnh báo đã kết thúc hoặc không còn cho phép xác nhận đã xem.'**
  String get errInvalidLowStockAlertTransition;

  /// No description provided for @errConcurrentLowStockAlertUpdate.
  ///
  /// In vi, this message translates to:
  /// **'Cảnh báo vừa thay đổi. Hãy tải lại chi tiết trước khi xác nhận.'**
  String get errConcurrentLowStockAlertUpdate;

  /// No description provided for @errStockAuditNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy phiên kiểm kê hoặc bạn không có quyền truy cập.'**
  String get errStockAuditNotFound;

  /// No description provided for @errStockAuditItemNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Dòng kiểm kê không thuộc phiên này hoặc không còn truy cập được. Cả batch chưa được lưu.'**
  String get errStockAuditItemNotFound;

  /// No description provided for @errInvalidStockAuditTransition.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái phiên kiểm kê không cho phép thao tác này. Hãy tải lại để đối chiếu.'**
  String get errInvalidStockAuditTransition;

  /// No description provided for @errConcurrentStockAuditUpdate.
  ///
  /// In vi, this message translates to:
  /// **'Phiên kiểm kê vừa được cập nhật. Bản nhập được giữ; hãy tải lại và đối chiếu trước khi lưu tiếp.'**
  String get errConcurrentStockAuditUpdate;

  /// No description provided for @errWarehouseStockAuditInProgress.
  ///
  /// In vi, this message translates to:
  /// **'Kho đã có một phiên đang kiểm kê. Hãy mở danh sách phiên của kho để kiểm tra.'**
  String get errWarehouseStockAuditInProgress;

  /// No description provided for @errStockAuditEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không có hàng hóa phù hợp để bắt đầu kiểm kê.'**
  String get errStockAuditEmpty;

  /// No description provided for @errStockAuditIncomplete.
  ///
  /// In vi, this message translates to:
  /// **'Phiên còn hàng hóa chưa đếm. Hãy mở bộ lọc Chưa đếm và lưu đủ số đếm.'**
  String get errStockAuditIncomplete;

  /// No description provided for @errStockAuditSnapshotStale.
  ///
  /// In vi, this message translates to:
  /// **'Tồn vật lý đã biến động sau khi bắt đầu. Giữ số đếm để tham khảo; cần hủy phiên và kiểm kê lại.'**
  String get errStockAuditSnapshotStale;

  /// No description provided for @errStockDocumentManagedByAudit.
  ///
  /// In vi, this message translates to:
  /// **'Chứng từ được sinh từ kiểm kê và chỉ có thể xem. Không sửa hoặc xác nhận qua luồng chứng từ.'**
  String get errStockDocumentManagedByAudit;

  /// No description provided for @errStockAuditAdjustmentOutOfRange.
  ///
  /// In vi, this message translates to:
  /// **'Chênh lệch hoặc tổng giá trị điều chỉnh vượt giới hạn. Hãy kiểm tra dữ liệu kiểm kê.'**
  String get errStockAuditAdjustmentOutOfRange;

  /// No description provided for @errInvalidInventoryCostData.
  ///
  /// In vi, this message translates to:
  /// **'Giá tham chiếu kiểm kê không hợp lệ. Hãy đối chiếu dữ liệu trước khi chốt.'**
  String get errInvalidInventoryCostData;

  /// No description provided for @errIdempotencyKeyRequired.
  ///
  /// In vi, this message translates to:
  /// **'Thiếu mã xác định yêu cầu tạo. Hãy giữ ngữ cảnh và thử lại đúng yêu cầu.'**
  String get errIdempotencyKeyRequired;

  /// No description provided for @errReservedIdempotencyNamespace.
  ///
  /// In vi, this message translates to:
  /// **'Mã yêu cầu thuộc vùng dành riêng của hệ thống, không dùng để tạo chứng từ thủ công.'**
  String get errReservedIdempotencyNamespace;

  /// No description provided for @errOrderNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Đơn hoặc dòng món không còn tồn tại hoặc bạn không có quyền truy cập.'**
  String get errOrderNotFound;

  /// No description provided for @errConcurrentOrderUpdate.
  ///
  /// In vi, this message translates to:
  /// **'Đơn đã được cập nhật. Bản đang sửa được giữ; hãy tải lại để đối chiếu.'**
  String get errConcurrentOrderUpdate;

  /// No description provided for @errPaymentNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy giao dịch thanh toán hoặc bạn không có quyền truy cập.'**
  String get errPaymentNotFound;

  /// No description provided for @errOrderAlreadyPaid.
  ///
  /// In vi, this message translates to:
  /// **'Đơn đã được thanh toán. Hãy tải lại đơn để đối chiếu.'**
  String get errOrderAlreadyPaid;

  /// No description provided for @errOrderNotPayable.
  ///
  /// In vi, this message translates to:
  /// **'Đơn hiện không đủ điều kiện thanh toán. Hãy kiểm tra trạng thái và số tiền.'**
  String get errOrderNotPayable;

  /// No description provided for @errTransferAccountNotConfigured.
  ///
  /// In vi, this message translates to:
  /// **'Nhà hàng chưa cài tài khoản nhận chuyển khoản. Chủ nhà hàng có thể thêm trong Cài đặt.'**
  String get errTransferAccountNotConfigured;

  /// No description provided for @errTransferQrCurrencyUnsupported.
  ///
  /// In vi, this message translates to:
  /// **'Mã QR chuyển khoản chỉ hỗ trợ đơn tính bằng VND.'**
  String get errTransferQrCurrencyUnsupported;

  /// No description provided for @errInvalidTransferAccount.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin tài khoản nhận chuyển khoản không hợp lệ. Hãy kiểm tra ngân hàng, số tài khoản và tên chủ tài khoản.'**
  String get errInvalidTransferAccount;

  /// No description provided for @errPaymentAmountMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Số tiền thanh toán phải bằng tổng tiền mới nhất của đơn. Hãy tải lại và đối chiếu.'**
  String get errPaymentAmountMismatch;

  /// No description provided for @errConcurrentPaymentUpdate.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán đã được cập nhật. Hãy kiểm tra lại trước khi tiếp tục.'**
  String get errConcurrentPaymentUpdate;

  /// No description provided for @errPaymentIdempotencyKeyReused.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu thanh toán có key xung đột. Giữ yêu cầu hiện tại và đối chiếu giao dịch trước khi tiếp tục.'**
  String get errPaymentIdempotencyKeyReused;

  /// No description provided for @errInvalidPaymentGroupOrders.
  ///
  /// In vi, this message translates to:
  /// **'Chọn từ 2 đến 20 đơn hợp lệ để thanh toán gộp.'**
  String get errInvalidPaymentGroupOrders;

  /// No description provided for @errDuplicateOrderInGroup.
  ///
  /// In vi, this message translates to:
  /// **'Danh sách thanh toán gộp bị trùng đơn hàng.'**
  String get errDuplicateOrderInGroup;

  /// No description provided for @errTransferReferenceRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập mã giao dịch ngân hàng khi thanh toán chuyển khoản.'**
  String get errTransferReferenceRequired;

  /// No description provided for @errMixedCurrencyPaymentGroup.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ có thể gộp thanh toán các đơn có cùng loại tiền tệ.'**
  String get errMixedCurrencyPaymentGroup;

  /// No description provided for @errOrderNotPaid.
  ///
  /// In vi, this message translates to:
  /// **'Đơn chưa được thanh toán đủ tiền nên chưa thể hoàn tất.'**
  String get errOrderNotPaid;

  /// No description provided for @errOrderNotReadyForCompletion.
  ///
  /// In vi, this message translates to:
  /// **'Đơn chưa thể hoàn tất. Tất cả món chưa hủy phải được phục vụ.'**
  String get errOrderNotReadyForCompletion;

  /// No description provided for @errTableSessionNotReadyToClose.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bàn còn đơn hoặc nghĩa vụ thanh toán chưa xử lý nên chưa thể đóng.'**
  String get errTableSessionNotReadyToClose;

  /// No description provided for @errIdempotencyKeyReused.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu có key xung đột. Không tự tạo key mới; hãy đối chiếu trước khi gửi lại.'**
  String get errIdempotencyKeyReused;

  /// No description provided for @errOrderCodeConflict.
  ///
  /// In vi, this message translates to:
  /// **'Mã đơn xung đột. Yêu cầu chưa được lưu.'**
  String get errOrderCodeConflict;

  /// No description provided for @errOrderNotEditable.
  ///
  /// In vi, this message translates to:
  /// **'Đơn hoặc dòng món không còn cho phép sửa.'**
  String get errOrderNotEditable;

  /// No description provided for @errInvalidOrderTransition.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái đơn không cho phép thao tác này.'**
  String get errInvalidOrderTransition;

  /// No description provided for @errInvalidOrderItemTransition.
  ///
  /// In vi, this message translates to:
  /// **'Món đã đổi trạng thái. Hãy tải lại để kiểm tra trước khi thao tác tiếp.'**
  String get errInvalidOrderItemTransition;

  /// No description provided for @errEmptyOrder.
  ///
  /// In vi, this message translates to:
  /// **'Đơn cần ít nhất một món còn hiệu lực.'**
  String get errEmptyOrder;

  /// No description provided for @errTableSessionNotOpen.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bàn không còn mở. Hãy kiểm tra lại bàn.'**
  String get errTableSessionNotOpen;

  /// No description provided for @errTableSessionHasServingOrder.
  ///
  /// In vi, this message translates to:
  /// **'Bàn đã có đơn đang phục vụ. Giữ giỏ và kiểm tra đơn hiện tại để gọi thêm.'**
  String get errTableSessionHasServingOrder;

  /// No description provided for @errInconsistentOrderOrSessionState.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu phiên/đơn chưa nhất quán. Không tự chọn đơn; hãy tải lại hoặc liên hệ quản lý.'**
  String get errInconsistentOrderOrSessionState;

  /// No description provided for @errTableSessionInUse.
  ///
  /// In vi, this message translates to:
  /// **'Phiên đang có đơn hoặc nghĩa vụ thanh toán, không thể hủy phiên.'**
  String get errTableSessionInUse;

  /// No description provided for @errItemNotSellable.
  ///
  /// In vi, this message translates to:
  /// **'Món vừa hết hàng hoặc không còn được bán. Hãy kiểm tra giỏ món.'**
  String get errItemNotSellable;

  /// No description provided for @errOrderCurrencyMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Tiền tệ hiện tại khác đơn cũ. Không thể thêm dòng vào đơn này.'**
  String get errOrderCurrencyMismatch;

  /// No description provided for @errOrderHasFinancialObligations.
  ///
  /// In vi, this message translates to:
  /// **'Đơn có nghĩa vụ thanh toán, không thể gọi thêm hoặc hủy trong luồng hiện tại.'**
  String get errOrderHasFinancialObligations;

  /// No description provided for @errInvalidIdempotencyKey.
  ///
  /// In vi, this message translates to:
  /// **'Idempotency-Key phải không trống và tối đa 100 ký tự.'**
  String get errInvalidIdempotencyKey;

  /// No description provided for @errDineInSessionRequired.
  ///
  /// In vi, this message translates to:
  /// **'Đơn tại bàn cần mã bàn hoặc phiên đang mở.'**
  String get errDineInSessionRequired;

  /// No description provided for @errAmbiguousOrderSeating.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ dùng mã bàn hoặc mã phiên, không gửi đồng thời cả hai.'**
  String get errAmbiguousOrderSeating;

  /// No description provided for @errTableOrderRequiresSubmit.
  ///
  /// In vi, this message translates to:
  /// **'Tạo từ bàn phải gửi SUBMIT, không được tạo nháp.'**
  String get errTableOrderRequiresSubmit;

  /// No description provided for @errTakeawayTableNotAllowed.
  ///
  /// In vi, this message translates to:
  /// **'Đơn mang đi không được gắn bàn.'**
  String get errTakeawayTableNotAllowed;

  /// No description provided for @errTakeawaySessionNotAllowed.
  ///
  /// In vi, this message translates to:
  /// **'Đơn mang đi không được có phiên bàn.'**
  String get errTakeawaySessionNotAllowed;

  /// No description provided for @errUnsupportedOrderSource.
  ///
  /// In vi, this message translates to:
  /// **'Kênh gọi món không được hỗ trợ trên API nhân viên.'**
  String get errUnsupportedOrderSource;

  /// No description provided for @errOrderAmountLimitExceeded.
  ///
  /// In vi, this message translates to:
  /// **'Tổng tiền vượt giới hạn cho phép.'**
  String get errOrderAmountLimitExceeded;

  /// No description provided for @errTableAreaNameExists.
  ///
  /// In vi, this message translates to:
  /// **'Tên khu vực đã được sử dụng.'**
  String get errTableAreaNameExists;

  /// No description provided for @errTableCodeExists.
  ///
  /// In vi, this message translates to:
  /// **'Mã bàn đã được sử dụng hoặc đang được giữ bởi bàn đã xóa.'**
  String get errTableCodeExists;

  /// No description provided for @errTableAreaInactive.
  ///
  /// In vi, this message translates to:
  /// **'Khu vực đang ngừng hoạt động.'**
  String get errTableAreaInactive;

  /// No description provided for @errTableAreaNotEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Khu vực còn bàn. Hãy chuyển hoặc xóa các bàn trước.'**
  String get errTableAreaNotEmpty;

  /// No description provided for @errTableAreaHasOpenSessions.
  ///
  /// In vi, this message translates to:
  /// **'Khu vực có bàn đang phục vụ, chưa thể tắt.'**
  String get errTableAreaHasOpenSessions;

  /// No description provided for @errTableInactive.
  ///
  /// In vi, this message translates to:
  /// **'Bàn đang ngừng hoạt động.'**
  String get errTableInactive;

  /// No description provided for @errTableAlreadyOccupied.
  ///
  /// In vi, this message translates to:
  /// **'Bàn đã có phiên phục vụ. Vui lòng tải lại.'**
  String get errTableAlreadyOccupied;

  /// No description provided for @errSameTableTransferNotAllowed.
  ///
  /// In vi, this message translates to:
  /// **'Bàn đích đang là bàn hiện tại của phiên.'**
  String get errSameTableTransferNotAllowed;

  /// No description provided for @errTableSessionMaxTablesExceeded.
  ///
  /// In vi, this message translates to:
  /// **'Một phiên bàn chỉ được ghép tối đa 10 bàn.'**
  String get errTableSessionMaxTablesExceeded;

  /// No description provided for @errTableSessionLastTableCannotDetach.
  ///
  /// In vi, this message translates to:
  /// **'Không thể tách bàn cuối cùng của phiên. Hãy dùng Đóng bàn hoặc Hủy phiên.'**
  String get errTableSessionLastTableCannotDetach;

  /// No description provided for @errInconsistentTableSessionState.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu bàn và phiên chưa nhất quán. Hãy tải lại hoặc liên hệ quản lý.'**
  String get errInconsistentTableSessionState;

  /// No description provided for @errTableHasOpenSession.
  ///
  /// In vi, this message translates to:
  /// **'Bàn đang có khách, không thể thực hiện thao tác này.'**
  String get errTableHasOpenSession;

  /// No description provided for @errInvalidTableSessionTransition.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái phiên không cho phép thao tác này.'**
  String get errInvalidTableSessionTransition;

  /// No description provided for @errConcurrentUpdate.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu đã được người khác cập nhật. Vui lòng tải lại để kiểm tra.'**
  String get errConcurrentUpdate;

  /// No description provided for @errResourceNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Tài nguyên không còn tồn tại hoặc bạn không còn quyền truy cập.'**
  String get errResourceNotFound;

  /// No description provided for @errQrTokenConflict.
  ///
  /// In vi, this message translates to:
  /// **'Chưa thể tạo mã QR mới. Vui lòng thử lại.'**
  String get errQrTokenConflict;

  /// No description provided for @errPublicMenuLinkNotInitialized.
  ///
  /// In vi, this message translates to:
  /// **'Nhà hàng chưa tạo link menu cho khách.'**
  String get errPublicMenuLinkNotInitialized;

  /// No description provided for @errRestaurantNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy thông tin nhà hàng.'**
  String get errRestaurantNotFound;

  /// No description provided for @errEmptyUpdateRequest.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có thay đổi để lưu.'**
  String get errEmptyUpdateRequest;

  /// No description provided for @errInvalidRequestBody.
  ///
  /// In vi, this message translates to:
  /// **'Nội dung yêu cầu không hợp lệ. Vui lòng kiểm tra dữ liệu.'**
  String get errInvalidRequestBody;

  /// No description provided for @errMenuGroupNameExists.
  ///
  /// In vi, this message translates to:
  /// **'Tên nhóm đã được sử dụng.'**
  String get errMenuGroupNameExists;

  /// No description provided for @errSkuExists.
  ///
  /// In vi, this message translates to:
  /// **'SKU đã được sử dụng hoặc đang được giữ bởi món bán, nguyên liệu hoặc bản ghi đã xóa.'**
  String get errSkuExists;

  /// No description provided for @errMenuGroupInactive.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm đã ngừng hoạt động. Vui lòng tải lại lựa chọn nhóm.'**
  String get errMenuGroupInactive;

  /// No description provided for @errMenuGroupNotEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm còn món chưa xóa, kể cả món ngừng bán. Hãy chuyển, bỏ nhóm hoặc xóa các món trước.'**
  String get errMenuGroupNotEmpty;

  /// No description provided for @errMenuItemNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Món không còn tồn tại hoặc bạn không còn quyền truy cập.'**
  String get errMenuItemNotFound;

  /// No description provided for @errIngredientNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Nguyên liệu không còn tồn tại hoặc bạn không còn quyền truy cập.'**
  String get errIngredientNotFound;

  /// No description provided for @errMenuGroupNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm không còn tồn tại hoặc bạn không còn quyền truy cập.'**
  String get errMenuGroupNotFound;

  /// No description provided for @errInvalidMenuItemTransition.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái món không cho phép thao tác này. Vui lòng tải lại chi tiết.'**
  String get errInvalidMenuItemTransition;

  /// No description provided for @errInvalidIngredientTransition.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái nguyên liệu không cho phép thao tác này. Vui lòng tải lại chi tiết.'**
  String get errInvalidIngredientTransition;

  /// No description provided for @errRecipeNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản công thức không còn tồn tại hoặc bạn không có quyền truy cập.'**
  String get errRecipeNotFound;

  /// No description provided for @errOrderItemRecipeSnapshotConflict.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu công thức của dòng món chưa nhất quán. Hãy tải lại đơn để kiểm tra.'**
  String get errOrderItemRecipeSnapshotConflict;

  /// No description provided for @errInvalidRecipeSnapshotData.
  ///
  /// In vi, this message translates to:
  /// **'Công thức chưa đủ dữ liệu hợp lệ để gửi món. Giỏ món được giữ nguyên.'**
  String get errInvalidRecipeSnapshotData;

  /// No description provided for @errRecipeYieldUnitMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị sản lượng công thức khác đơn vị món. Cần kiểm tra công thức trước khi gửi.'**
  String get errRecipeYieldUnitMismatch;

  /// No description provided for @errRecipeIngredientUnitMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị nguyên liệu trong công thức không còn phù hợp. Không tự quy đổi; hãy kiểm tra lại.'**
  String get errRecipeIngredientUnitMismatch;

  /// No description provided for @errRecipeIngredientUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'Nguyên liệu trong công thức không còn hợp lệ để gửi món. Hãy liên hệ quản lý.'**
  String get errRecipeIngredientUnavailable;

  /// No description provided for @errQuantityOutOfRange.
  ///
  /// In vi, this message translates to:
  /// **'Lượng cần dùng vượt giới hạn hỗ trợ. Giỏ món được giữ nguyên.'**
  String get errQuantityOutOfRange;

  /// No description provided for @errInventoryDefaultWarehouseRequired.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có kho mặc định hợp lệ để giữ hàng hóa. Hãy liên hệ quản lý cấu hình kho rồi thử lại.'**
  String get errInventoryDefaultWarehouseRequired;

  /// No description provided for @errInsufficientAvailableStock.
  ///
  /// In vi, this message translates to:
  /// **'Tồn khả dụng không đáp ứng thao tác hoặc số đếm thấp hơn lượng đang giữ. Yêu cầu chưa được ghi nhận; hãy đối chiếu trước khi thử lại.'**
  String get errInsufficientAvailableStock;

  /// No description provided for @errInventoryTrackingModeConflict.
  ///
  /// In vi, this message translates to:
  /// **'Món không thể vừa trừ tồn trực tiếp vừa dùng công thức. Hãy chọn một chế độ.'**
  String get errInventoryTrackingModeConflict;

  /// No description provided for @errStockTrackingChangeNotAllowed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa thể đổi chế độ tồn kho vì món còn tồn, đang được giữ, có phiếu kho nháp hoặc đang nằm trong phiên kiểm kho đang đếm. Hãy xử lý trước rồi tải lại.'**
  String get errStockTrackingChangeNotAllowed;

  /// No description provided for @errStockItemUnitChangeNotAllowed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa thể đổi đơn vị vì hàng hóa còn tồn, đang được giữ, có phiếu kho nháp hoặc đang nằm trong phiên kiểm kho đang đếm. Hãy xử lý trước rồi tải lại.'**
  String get errStockItemUnitChangeNotAllowed;

  /// No description provided for @errStockItemDeleteNotAllowed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa thể xóa vì hàng hóa còn tồn, đang được giữ, có phiếu kho nháp hoặc đang nằm trong phiên kiểm kho đang đếm. Hãy xử lý trước rồi tải lại.'**
  String get errStockItemDeleteNotAllowed;

  /// No description provided for @errReceiptUnitCostRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập đơn giá nhập kho.'**
  String get errReceiptUnitCostRequired;

  /// No description provided for @errReceiptZeroCostConfirmationRequired.
  ///
  /// In vi, this message translates to:
  /// **'Đơn giá nhập bằng 0đ cần được xác nhận (hàng tặng/0đ) trước khi lưu.'**
  String get errReceiptZeroCostConfirmationRequired;

  /// No description provided for @errStockDocumentAmountOutOfRange.
  ///
  /// In vi, this message translates to:
  /// **'Số lượng hoặc thành tiền vượt quá giới hạn cho phép.'**
  String get errStockDocumentAmountOutOfRange;

  /// No description provided for @errStockDocumentLineLimitExceeded.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi phiếu kho thủ công chỉ được tối đa 100 mặt hàng.'**
  String get errStockDocumentLineLimitExceeded;

  /// No description provided for @errWarehouseHasDraftDocuments.
  ///
  /// In vi, this message translates to:
  /// **'Không thể tắt/xóa kho vì vẫn còn phiếu kho ở trạng thái Nháp. Hãy xác nhận hoặc hủy các phiếu nháp trước.'**
  String get errWarehouseHasDraftDocuments;

  /// No description provided for @errWarehouseHasActiveStockAudit.
  ///
  /// In vi, this message translates to:
  /// **'Không thể tắt/xóa kho vì đang có phiên kiểm kho (Nháp hoặc Đang đếm). Hãy hoàn tất hoặc hủy phiên kiểm kho trước.'**
  String get errWarehouseHasActiveStockAudit;

  /// No description provided for @errIngredientHasDraftDocuments.
  ///
  /// In vi, this message translates to:
  /// **'Nguyên liệu đang nằm trong phiếu kho Nháp, chưa thể thay đổi hoặc xóa.'**
  String get errIngredientHasDraftDocuments;

  /// No description provided for @errIngredientInActiveStockAudit.
  ///
  /// In vi, this message translates to:
  /// **'Nguyên liệu đang được kiểm kho (Đang đếm), chưa thể thay đổi hoặc xóa.'**
  String get errIngredientInActiveStockAudit;

  /// No description provided for @errStockReceiptZeroTotal.
  ///
  /// In vi, this message translates to:
  /// **'Không thể tạo phiếu chi liên kết với phiếu nhập có tổng giá trị bằng 0.'**
  String get errStockReceiptZeroTotal;

  /// No description provided for @errCashbookExpenseExceedsReceiptTotal.
  ///
  /// In vi, this message translates to:
  /// **'Tổng số tiền chi vượt quá giá trị phiếu nhập. Hãy giảm số tiền hoặc hủy (VOID) phiếu chi cũ trước để giải phóng hạn mức.'**
  String get errCashbookExpenseExceedsReceiptTotal;

  /// No description provided for @errInvalidStockItemReference.
  ///
  /// In vi, this message translates to:
  /// **'Hàng hóa trong phiếu không hợp lệ. Hãy chọn lại hàng hóa.'**
  String get errInvalidStockItemReference;

  /// No description provided for @errInventoryAllocationNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Dòng món đã gửi chưa có quyết định kho hợp lệ. Hãy tải lại hoặc liên hệ quản lý kiểm tra dữ liệu.'**
  String get errInventoryAllocationNotFound;

  /// No description provided for @errInventoryAllocationConflict.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái giữ kho của món đã thay đổi. Hãy tải lại để đối chiếu.'**
  String get errInventoryAllocationConflict;

  /// No description provided for @errInventoryReservationInvariantViolation.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu giữ hàng hóa chưa nhất quán. Hãy kiểm tra; không tự trừ hoặc giữ bù.'**
  String get errInventoryReservationInvariantViolation;

  /// No description provided for @errWarehouseHasReservations.
  ///
  /// In vi, this message translates to:
  /// **'Kho còn hàng hóa đang giữ cho món. Cần xử lý các món đang giữ chỗ trước khi thay đổi.'**
  String get errWarehouseHasReservations;

  /// No description provided for @errIngredientHasReservations.
  ///
  /// In vi, this message translates to:
  /// **'Hàng hóa đang được giữ cho món. Cần xử lý phần giữ chỗ trước khi thay đổi.'**
  String get errIngredientHasReservations;

  /// No description provided for @errConcurrentInventoryUpdate.
  ///
  /// In vi, this message translates to:
  /// **'Tồn hoặc lượng giữ chỗ đã thay đổi. Hãy tải lại để đối chiếu trước khi thử lại.'**
  String get errConcurrentInventoryUpdate;

  /// No description provided for @errIngredientCostUnitMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị trong công thức khác đơn vị hiện tại của nguyên liệu. Không thể ước tính.'**
  String get errIngredientCostUnitMismatch;

  /// No description provided for @errIngredientCostUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'Thiếu nguồn giá tham chiếu của nguyên liệu.'**
  String get errIngredientCostUnavailable;

  /// No description provided for @errInvalidIngredientReferenceCost.
  ///
  /// In vi, this message translates to:
  /// **'Giá tham chiếu của nguyên liệu không hợp lệ.'**
  String get errInvalidIngredientReferenceCost;

  /// No description provided for @errInvalidRecipeCostData.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu công thức chưa đủ hợp lệ để ước tính.'**
  String get errInvalidRecipeCostData;

  /// No description provided for @errActiveRecipeNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Món chưa có công thức đang áp dụng.'**
  String get errActiveRecipeNotFound;

  /// No description provided for @errActiveRecipeAlreadyExists.
  ///
  /// In vi, this message translates to:
  /// **'Món đã có công thức đang áp dụng. Bản đang sửa được giữ; hãy tải lại để đối chiếu.'**
  String get errActiveRecipeAlreadyExists;

  /// No description provided for @errRecipeNotActive.
  ///
  /// In vi, this message translates to:
  /// **'Công thức này đã ngừng áp dụng. Hãy tải lại công thức hiện tại trước khi tiếp tục.'**
  String get errRecipeNotActive;

  /// No description provided for @errDuplicateRecipeIngredient.
  ///
  /// In vi, this message translates to:
  /// **'Nguyên liệu đã có trong công thức. Mỗi nguyên liệu chỉ được xuất hiện một lần.'**
  String get errDuplicateRecipeIngredient;

  /// No description provided for @errIngredientInactive.
  ///
  /// In vi, this message translates to:
  /// **'Nguyên liệu đã ngừng sử dụng. Hãy chọn nguyên liệu đang sử dụng để thay thế.'**
  String get errIngredientInactive;

  /// No description provided for @errSameRecipeVersionNotAllowed.
  ///
  /// In vi, this message translates to:
  /// **'Công thức chưa có thay đổi thực tế.'**
  String get errSameRecipeVersionNotAllowed;

  /// No description provided for @errConcurrentRecipeUpdate.
  ///
  /// In vi, this message translates to:
  /// **'Công thức đã được người khác cập nhật. Bản đang sửa được giữ; hãy tải lại để đối chiếu.'**
  String get errConcurrentRecipeUpdate;

  /// No description provided for @errMenuItemUnitInUse.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị món đang được công thức áp dụng sử dụng. Hãy kiểm tra công thức trước khi đổi đơn vị.'**
  String get errMenuItemUnitInUse;

  /// No description provided for @errMenuItemHasActiveRecipe.
  ///
  /// In vi, this message translates to:
  /// **'Món đang có công thức áp dụng nên chưa thể xóa. Hãy kiểm tra công thức trước.'**
  String get errMenuItemHasActiveRecipe;

  /// No description provided for @errIngredientUsedByActiveRecipe.
  ///
  /// In vi, this message translates to:
  /// **'Nguyên liệu đang được công thức áp dụng sử dụng nên chưa thể ngừng sử dụng hoặc xóa.'**
  String get errIngredientUsedByActiveRecipe;

  /// No description provided for @errIngredientUnitInUse.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị nguyên liệu đang được công thức áp dụng sử dụng. Hãy kiểm tra công thức trước khi đổi đơn vị.'**
  String get errIngredientUnitInUse;

  /// No description provided for @errInvalidReportDateRange.
  ///
  /// In vi, this message translates to:
  /// **'Khoảng ngày báo cáo không hợp lệ.'**
  String get errInvalidReportDateRange;

  /// No description provided for @errReportRangeTooLarge.
  ///
  /// In vi, this message translates to:
  /// **'Khoảng ngày báo cáo vượt quá giới hạn cho phép (tối đa 366 ngày).'**
  String get errReportRangeTooLarge;

  /// No description provided for @errInvalidReportCurrency.
  ///
  /// In vi, this message translates to:
  /// **'Mã tiền tệ báo cáo không hợp lệ.'**
  String get errInvalidReportCurrency;

  /// No description provided for @errInvalidReportSort.
  ///
  /// In vi, this message translates to:
  /// **'Tiêu chí sắp xếp báo cáo không hợp lệ.'**
  String get errInvalidReportSort;

  /// No description provided for @errInvalidReportTimezone.
  ///
  /// In vi, this message translates to:
  /// **'Cấu hình múi giờ của nhà hàng không hợp lệ. Vui lòng liên hệ quản lý.'**
  String get errInvalidReportTimezone;

  /// No description provided for @errInvalidCredentials.
  ///
  /// In vi, this message translates to:
  /// **'Email hoặc mật khẩu không đúng'**
  String get errInvalidCredentials;

  /// No description provided for @errLoginTemporarilyLockedReason.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã nhập sai quá nhiều lần.'**
  String get errLoginTemporarilyLockedReason;

  /// No description provided for @errTooManyRequestsReason.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã gửi quá nhiều yêu cầu.'**
  String get errTooManyRequestsReason;

  /// No description provided for @errRetryAfterFewMinutes.
  ///
  /// In vi, this message translates to:
  /// **'{reason} Vui lòng thử lại sau ít phút.'**
  String errRetryAfterFewMinutes(String reason);

  /// No description provided for @errRetryAfterMinutes.
  ///
  /// In vi, this message translates to:
  /// **'{reason} Vui lòng thử lại sau {minutes} phút.'**
  String errRetryAfterMinutes(String reason, int minutes);

  /// No description provided for @errRestaurantInactive.
  ///
  /// In vi, this message translates to:
  /// **'Nhà hàng đang bị khóa hoặc tạm ngừng hoạt động. Vui lòng liên hệ quản trị viên.'**
  String get errRestaurantInactive;

  /// No description provided for @errInvalidRefreshToken.
  ///
  /// In vi, this message translates to:
  /// **'Phiên đăng nhập đã hết hạn'**
  String get errInvalidRefreshToken;

  /// No description provided for @errSubscriptionExpired.
  ///
  /// In vi, this message translates to:
  /// **'Gói dịch vụ của nhà hàng đã hết hạn.'**
  String get errSubscriptionExpired;

  /// No description provided for @errSubscriptionMissing.
  ///
  /// In vi, this message translates to:
  /// **'Nhà hàng chưa có gói hoạt động.'**
  String get errSubscriptionMissing;

  /// No description provided for @errFeatureNotEntitled.
  ///
  /// In vi, this message translates to:
  /// **'Gói hiện tại không hỗ trợ chức năng này'**
  String get errFeatureNotEntitled;

  /// No description provided for @errForbidden.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không có quyền thực hiện chức năng này'**
  String get errForbidden;

  /// No description provided for @errEmailExists.
  ///
  /// In vi, this message translates to:
  /// **'Email này đã được sử dụng bởi tài khoản khác.'**
  String get errEmailExists;

  /// No description provided for @errStaffAccountDeletionPending.
  ///
  /// In vi, this message translates to:
  /// **'Nhân viên này đang có yêu cầu tự xóa tài khoản nên không thể kích hoạt lại.'**
  String get errStaffAccountDeletionPending;

  /// No description provided for @errAccountDeletionPending.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản đang trong thời gian chờ xóa vĩnh viễn.'**
  String get errAccountDeletionPending;

  /// No description provided for @errSuperAdminDeletionNotAllowed.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản quản trị hệ thống không được phép tự xóa.'**
  String get errSuperAdminDeletionNotAllowed;

  /// No description provided for @errRestaurantDeletionConfirmationRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng xác nhận xóa toàn bộ nhà hàng và các tài khoản nhân viên trước khi tiếp tục.'**
  String get errRestaurantDeletionConfirmationRequired;

  /// No description provided for @errAccountDeletionAlreadyPending.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản hoặc nhà hàng đã có yêu cầu xóa đang chờ xử lý.'**
  String get errAccountDeletionAlreadyPending;

  /// No description provided for @errAccountDeletionNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy yêu cầu xóa tài khoản đang chờ xử lý.'**
  String get errAccountDeletionNotFound;

  /// No description provided for @errAccountDeletionGraceExpired.
  ///
  /// In vi, this message translates to:
  /// **'Đã quá thời hạn 30 ngày ân hạn nên không thể khôi phục tài khoản.'**
  String get errAccountDeletionGraceExpired;

  /// No description provided for @errRestaurantUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'Nhà hàng không còn hoạt động hoặc đã bị xóa nên không thể khôi phục tài khoản.'**
  String get errRestaurantUnavailable;

  /// No description provided for @errStaffLimitExceededRestore.
  ///
  /// In vi, this message translates to:
  /// **'Nhà hàng đã đạt giới hạn số lượng nhân viên của gói dịch vụ hiện tại nên chưa thể khôi phục.'**
  String get errStaffLimitExceededRestore;

  /// No description provided for @errStaffLimitReached.
  ///
  /// In vi, this message translates to:
  /// **'Đã đạt giới hạn số lượng nhân viên của gói dịch vụ.'**
  String get errStaffLimitReached;

  /// No description provided for @errOwnerAccountProtected.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản Chủ nhà hàng (OWNER) được bảo vệ, không thể sửa/vô hiệu hóa.'**
  String get errOwnerAccountProtected;

  /// No description provided for @errStaffSelfManagementNotAllowed.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không thể tự chỉnh sửa, vô hiệu hóa hoặc xóa tài khoản của chính mình tại đây. Để tự xóa tài khoản, hãy vào Cài đặt → Tài khoản → Xóa tài khoản.'**
  String get errStaffSelfManagementNotAllowed;

  /// No description provided for @errStaffTargetForbidden.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không có quyền thao tác với tài khoản có vai trò này.'**
  String get errStaffTargetForbidden;

  /// No description provided for @errPermissionEscalationNotAllowed.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không thể phân quyền mà tài khoản của bạn chưa có.'**
  String get errPermissionEscalationNotAllowed;

  /// No description provided for @errStaffRoleNotAllowed.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không có quyền gán vai trò này.'**
  String get errStaffRoleNotAllowed;

  /// No description provided for @errPermissionEffectConflict.
  ///
  /// In vi, this message translates to:
  /// **'Xung đột phân quyền: Cùng một quyền không thể vừa gán vừa chặn.'**
  String get errPermissionEffectConflict;

  /// No description provided for @errUserNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy thông tin nhân viên.'**
  String get errUserNotFound;

  /// No description provided for @errValidationError.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin nhập chưa hợp lệ.'**
  String get errValidationError;

  /// No description provided for @roleOwner.
  ///
  /// In vi, this message translates to:
  /// **'Chủ nhà hàng'**
  String get roleOwner;

  /// No description provided for @roleManager.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý'**
  String get roleManager;

  /// No description provided for @roleWaiter.
  ///
  /// In vi, this message translates to:
  /// **'Phục vụ'**
  String get roleWaiter;

  /// No description provided for @roleKitchen.
  ///
  /// In vi, this message translates to:
  /// **'Bếp'**
  String get roleKitchen;

  /// No description provided for @roleCashier.
  ///
  /// In vi, this message translates to:
  /// **'Thu ngân'**
  String get roleCashier;

  /// No description provided for @roleSuperAdmin.
  ///
  /// In vi, this message translates to:
  /// **'Super Admin'**
  String get roleSuperAdmin;

  /// No description provided for @authLoginGreeting.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập để bắt đầu ca làm việc'**
  String get authLoginGreeting;

  /// No description provided for @authRegisterUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có trang đăng ký.'**
  String get authRegisterUnavailable;

  /// No description provided for @authRegisterOpenFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được trang đăng ký {host}.'**
  String authRegisterOpenFailed(String host);

  /// No description provided for @authRestoreSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã khôi phục tài khoản thành công.'**
  String get authRestoreSuccess;

  /// No description provided for @authRestoreUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'Chức năng khôi phục tài khoản chưa sẵn sàng.'**
  String get authRestoreUnavailable;

  /// No description provided for @authRestoreLoginFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không thể đăng nhập sau khi khôi phục.'**
  String get authRestoreLoginFailed;

  /// No description provided for @authEmailRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập email.'**
  String get authEmailRequired;

  /// No description provided for @authEmailInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Email không đúng định dạng.'**
  String get authEmailInvalid;

  /// No description provided for @authPasswordRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập mật khẩu.'**
  String get authPasswordRequired;

  /// No description provided for @authSessionExpired.
  ///
  /// In vi, this message translates to:
  /// **'Phiên đăng nhập đã hết hạn'**
  String get authSessionExpired;

  /// No description provided for @authSessionChanged.
  ///
  /// In vi, this message translates to:
  /// **'Phiên làm việc đã thay đổi.'**
  String get authSessionChanged;

  /// No description provided for @authEmailLabel.
  ///
  /// In vi, this message translates to:
  /// **'Gmail'**
  String get authEmailLabel;

  /// No description provided for @authEmailHint.
  ///
  /// In vi, this message translates to:
  /// **'ten@gmail.com'**
  String get authEmailHint;

  /// No description provided for @authPasswordLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu'**
  String get authPasswordLabel;

  /// No description provided for @authPasswordHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mật khẩu'**
  String get authPasswordHint;

  /// No description provided for @authShowPassword.
  ///
  /// In vi, this message translates to:
  /// **'Hiện mật khẩu'**
  String get authShowPassword;

  /// No description provided for @authHidePassword.
  ///
  /// In vi, this message translates to:
  /// **'Ẩn mật khẩu'**
  String get authHidePassword;

  /// No description provided for @authLoggingIn.
  ///
  /// In vi, this message translates to:
  /// **'Đang đăng nhập…'**
  String get authLoggingIn;

  /// No description provided for @authLoginButton.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập'**
  String get authLoginButton;

  /// No description provided for @authNoAccountPrompt.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có tài khoản?'**
  String get authNoAccountPrompt;

  /// No description provided for @authRegisterRestaurant.
  ///
  /// In vi, this message translates to:
  /// **'Đăng ký nhà hàng'**
  String get authRegisterRestaurant;

  /// No description provided for @authLoginErrorTitle.
  ///
  /// In vi, this message translates to:
  /// **'Không đăng nhập được'**
  String get authLoginErrorTitle;

  /// No description provided for @authSupportCallFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được trình gọi. Hotline: {phone}'**
  String authSupportCallFailed(String phone);

  /// No description provided for @authSupportWebFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được trang {host}.'**
  String authSupportWebFailed(String host);

  /// No description provided for @authSupportCallPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Gọi '**
  String get authSupportCallPrefix;

  /// No description provided for @authSupportCallSemantics.
  ///
  /// In vi, this message translates to:
  /// **'Gọi hotline {phone}'**
  String authSupportCallSemantics(String phone);

  /// No description provided for @authSupportWebSemantics.
  ///
  /// In vi, this message translates to:
  /// **'Mở trang web {host}'**
  String authSupportWebSemantics(String host);

  /// No description provided for @authSupportHintPhoneOnly.
  ///
  /// In vi, this message translates to:
  /// **'Cần hỗ trợ? Gọi hotline Xây POS'**
  String get authSupportHintPhoneOnly;

  /// No description provided for @authSupportHintPhoneAndWeb.
  ///
  /// In vi, this message translates to:
  /// **'Cần hỗ trợ? Gọi hoặc truy cập trang Xây POS'**
  String get authSupportHintPhoneAndWeb;

  /// No description provided for @authSplashLoadingAccess.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải quyền truy cập...'**
  String get authSplashLoadingAccess;

  /// No description provided for @authSplashRestoringSession.
  ///
  /// In vi, this message translates to:
  /// **'Đang khôi phục phiên đăng nhập...'**
  String get authSplashRestoringSession;

  /// No description provided for @authBootstrapErrorTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chưa vào được ứng dụng'**
  String get authBootstrapErrorTitle;

  /// No description provided for @authBootstrapErrorMessage.
  ///
  /// In vi, this message translates to:
  /// **'Không thể tải phiên đăng nhập.'**
  String get authBootstrapErrorMessage;

  /// No description provided for @authDeletionTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xóa tài khoản'**
  String get authDeletionTitle;

  /// No description provided for @authDeletionLoadingPreview.
  ///
  /// In vi, this message translates to:
  /// **'Đang kiểm tra ảnh hưởng xóa tài khoản…'**
  String get authDeletionLoadingPreview;

  /// No description provided for @authDeletionScheduledTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đã tiếp nhận yêu cầu xóa tài khoản'**
  String get authDeletionScheduledTitle;

  /// No description provided for @authDeletionScheduledRestaurantBody.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản của bạn cùng toàn bộ nhà hàng và các tài khoản nhân viên đã bị khóa truy cập và được lên lịch xóa vĩnh viễn vào ngày {date}.'**
  String authDeletionScheduledRestaurantBody(String date);

  /// No description provided for @authDeletionScheduledUserBody.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản của bạn đã bị khóa truy cập và được lên lịch xóa vĩnh viễn vào ngày {date}.'**
  String authDeletionScheduledUserBody(String date);

  /// No description provided for @authDeletionScheduledRestoreHint.
  ///
  /// In vi, this message translates to:
  /// **'Bạn vẫn có thể hủy yêu cầu và khôi phục tài khoản bằng cách đăng nhập lại trước thời điểm {date}.'**
  String authDeletionScheduledRestoreHint(String date);

  /// No description provided for @authDeletionGoLogin.
  ///
  /// In vi, this message translates to:
  /// **'Về màn hình đăng nhập'**
  String get authDeletionGoLogin;

  /// No description provided for @authDeletionInfoHeader.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin thời gian chờ và dữ liệu'**
  String get authDeletionInfoHeader;

  /// No description provided for @authDeletionInfoGracePeriod.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản sẽ bị khóa truy cập ngay lập tức, toàn bộ phiên đăng nhập bị thu hồi và xóa vĩnh viễn sau {days} ngày (dự kiến: {date}).'**
  String authDeletionInfoGracePeriod(int days, String date);

  /// No description provided for @authDeletionInfoPersonalData.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin tài khoản cá nhân và quyền đăng nhập sẽ bị xóa khi hết thời hạn chờ.'**
  String get authDeletionInfoPersonalData;

  /// No description provided for @authDeletionInfoAccountingData.
  ///
  /// In vi, this message translates to:
  /// **'Các chứng từ kế toán, đơn hàng và số liệu thu chi lịch sử (nếu có) sẽ được lưu giữ ở dạng ẩn danh theo quy định.'**
  String get authDeletionInfoAccountingData;

  /// No description provided for @authDeletionInfoRestoreNote.
  ///
  /// In vi, this message translates to:
  /// **'Trong vòng {days} ngày chờ, bạn vẫn có thể đăng nhập lại bằng email và mật khẩu để hủy yêu cầu và khôi phục tài khoản.'**
  String authDeletionInfoRestoreNote(int days);

  /// No description provided for @authDeletionVerifyHeader.
  ///
  /// In vi, this message translates to:
  /// **'Xác thực yêu cầu'**
  String get authDeletionVerifyHeader;

  /// No description provided for @authDeletionCurrentPasswordLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu hiện tại *'**
  String get authDeletionCurrentPasswordLabel;

  /// No description provided for @authDeletionCurrentPasswordHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mật khẩu để xác nhận'**
  String get authDeletionCurrentPasswordHint;

  /// No description provided for @authDeletionCurrentPasswordWrong.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu hiện tại không đúng.'**
  String get authDeletionCurrentPasswordWrong;

  /// No description provided for @authDeletionCurrentPasswordRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập mật khẩu hiện tại.'**
  String get authDeletionCurrentPasswordRequired;

  /// No description provided for @authDeletionPasswordMaxLength.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu tối đa 200 ký tự.'**
  String get authDeletionPasswordMaxLength;

  /// No description provided for @authDeletionReasonMaxLength.
  ///
  /// In vi, this message translates to:
  /// **'Lý do tối đa 500 ký tự.'**
  String get authDeletionReasonMaxLength;

  /// No description provided for @authDeletionReasonLabel.
  ///
  /// In vi, this message translates to:
  /// **'Lý do xóa tài khoản (không bắt buộc)'**
  String get authDeletionReasonLabel;

  /// No description provided for @authDeletionReasonHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: Ngưng kinh doanh hoặc chuyển công việc'**
  String get authDeletionReasonHint;

  /// No description provided for @authDeletionBack.
  ///
  /// In vi, this message translates to:
  /// **'Quay lại'**
  String get authDeletionBack;

  /// No description provided for @authDeletionSubmitting.
  ///
  /// In vi, this message translates to:
  /// **'Đang gửi yêu cầu…'**
  String get authDeletionSubmitting;

  /// No description provided for @authDeletionConfirmSubmit.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận xóa tài khoản'**
  String get authDeletionConfirmSubmit;

  /// No description provided for @authDeletionRestaurantWarningTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cảnh báo: Xóa toàn bộ nhà hàng và mọi nhân viên'**
  String get authDeletionRestaurantWarningTitle;

  /// No description provided for @authDeletionRestaurantWarningBody.
  ///
  /// In vi, this message translates to:
  /// **'Bạn là chủ nhà hàng duy nhất. Hành động này sẽ xóa toàn bộ nhà hàng và tất cả tài khoản nhân viên thuộc nhà hàng.'**
  String get authDeletionRestaurantWarningBody;

  /// No description provided for @authDeletionImpactActiveStaff.
  ///
  /// In vi, this message translates to:
  /// **'Nhân viên đang hoạt động bị ảnh hưởng'**
  String get authDeletionImpactActiveStaff;

  /// No description provided for @authDeletionImpactActiveSubscription.
  ///
  /// In vi, this message translates to:
  /// **'Gói dịch vụ đang hiệu lực'**
  String get authDeletionImpactActiveSubscription;

  /// No description provided for @authDeletionImpactYesWithDate.
  ///
  /// In vi, this message translates to:
  /// **'Có (hết hạn {date})'**
  String authDeletionImpactYesWithDate(String date);

  /// No description provided for @authDeletionImpactYes.
  ///
  /// In vi, this message translates to:
  /// **'Có'**
  String get authDeletionImpactYes;

  /// No description provided for @authDeletionImpactNo.
  ///
  /// In vi, this message translates to:
  /// **'Không'**
  String get authDeletionImpactNo;

  /// No description provided for @authDeletionImpactPendingPurchases.
  ///
  /// In vi, this message translates to:
  /// **'Đơn mua gói chờ thanh toán sẽ bị hủy'**
  String get authDeletionImpactPendingPurchases;

  /// No description provided for @authDeletionImpactOpenSessions.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bàn đang mở hiện tại'**
  String get authDeletionImpactOpenSessions;

  /// No description provided for @authDeletionConfirmRestaurantCheckbox.
  ///
  /// In vi, this message translates to:
  /// **'Tôi hiểu và xác nhận xóa toàn bộ nhà hàng cùng tất cả tài khoản nhân viên liên quan.'**
  String get authDeletionConfirmRestaurantCheckbox;

  /// No description provided for @authRestoreDialogTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản đang chờ xóa vĩnh viễn'**
  String get authRestoreDialogTitle;

  /// No description provided for @authRestoreDialogBody.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản của bạn đang chờ xóa vĩnh viễn vào ngày {date}. Bạn có muốn hủy yêu cầu xóa và khôi phục tài khoản ngay không?'**
  String authRestoreDialogBody(String date);

  /// No description provided for @authRestoreDialogRestaurantNote.
  ///
  /// In vi, this message translates to:
  /// **'Việc khôi phục cũng sẽ kích hoạt lại nhà hàng và các tài khoản nhân viên liên quan.'**
  String get authRestoreDialogRestaurantNote;

  /// No description provided for @authRestoreInProgress.
  ///
  /// In vi, this message translates to:
  /// **'Đang khôi phục…'**
  String get authRestoreInProgress;

  /// No description provided for @authRestoreAndLogin.
  ///
  /// In vi, this message translates to:
  /// **'Khôi phục & Đăng nhập'**
  String get authRestoreAndLogin;

  /// No description provided for @accessOpenSubscribeFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được trang đăng ký gói. Vui lòng thử lại.'**
  String get accessOpenSubscribeFailed;

  /// No description provided for @accessPackageNotActiveYet.
  ///
  /// In vi, this message translates to:
  /// **'Gói chưa hoạt động. Nếu vừa thanh toán, vui lòng đợi ít phút.'**
  String get accessPackageNotActiveYet;

  /// No description provided for @accessPackageExpiredMessage.
  ///
  /// In vi, this message translates to:
  /// **'Gói dịch vụ đã hết hạn hoặc tạm ngưng. Gia hạn để tiếp tục bán hàng.'**
  String get accessPackageExpiredMessage;

  /// No description provided for @accessStepOpenWebCaption.
  ///
  /// In vi, this message translates to:
  /// **'Mở trang Xây POS trên trình duyệt để thanh toán.'**
  String get accessStepOpenWebCaption;

  /// No description provided for @accessRenewPackage.
  ///
  /// In vi, this message translates to:
  /// **'Gia hạn gói'**
  String get accessRenewPackage;

  /// No description provided for @accessSubscribePackage.
  ///
  /// In vi, this message translates to:
  /// **'Đăng ký gói'**
  String get accessSubscribePackage;

  /// No description provided for @accessStepRecheckCaption.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán xong, quay lại đây và bấm để kiểm tra gói.'**
  String get accessStepRecheckCaption;

  /// No description provided for @accessCheckingPackage.
  ///
  /// In vi, this message translates to:
  /// **'Đang kiểm tra gói…'**
  String get accessCheckingPackage;

  /// No description provided for @accessRecheckButton.
  ///
  /// In vi, this message translates to:
  /// **'Tôi đã đăng ký xong'**
  String get accessRecheckButton;

  /// No description provided for @accessNoticeNotActiveTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chưa thấy gói hoạt động'**
  String get accessNoticeNotActiveTitle;

  /// No description provided for @accessSignedInAs.
  ///
  /// In vi, this message translates to:
  /// **'Đang đăng nhập: {email}'**
  String accessSignedInAs(String email);

  /// No description provided for @accessSubRequiredTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhà hàng chưa có gói hoạt động'**
  String get accessSubRequiredTitle;

  /// No description provided for @accessSubRequiredOwnerMessage.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng chọn hoặc mua gói để tiếp tục.'**
  String get accessSubRequiredOwnerMessage;

  /// No description provided for @accessSubRequiredStoreOwnerMessage.
  ///
  /// In vi, this message translates to:
  /// **'Nhà hàng hiện chưa có gói dịch vụ hoạt động. Vui lòng liên hệ bộ phận hỗ trợ Xây POS để được hỗ trợ.'**
  String get accessSubRequiredStoreOwnerMessage;

  /// No description provided for @accessSubRequiredStaffMessage.
  ///
  /// In vi, this message translates to:
  /// **'Nhà hàng chưa có gói hoạt động. Vui lòng liên hệ chủ nhà hàng.'**
  String get accessSubRequiredStaffMessage;

  /// No description provided for @accessSubUnavailableTitle.
  ///
  /// In vi, this message translates to:
  /// **'Gói dịch vụ chưa hoạt động'**
  String get accessSubUnavailableTitle;

  /// No description provided for @accessSubUnavailableMessage.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng liên hệ chủ nhà hàng hoặc quản lý.'**
  String get accessSubUnavailableMessage;

  /// No description provided for @accessFeatureUnavailableTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tính năng chưa khả dụng'**
  String get accessFeatureUnavailableTitle;

  /// No description provided for @accessFeatureUnavailableMessage.
  ///
  /// In vi, this message translates to:
  /// **'Gói hiện tại không hỗ trợ chức năng này.'**
  String get accessFeatureUnavailableMessage;

  /// No description provided for @accessNoFeatureTitle.
  ///
  /// In vi, this message translates to:
  /// **'Không có chức năng khả dụng'**
  String get accessNoFeatureTitle;

  /// No description provided for @accessNoFeatureMessage.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản chưa được cấp quyền truy cập chức năng.'**
  String get accessNoFeatureMessage;

  /// No description provided for @accessCashierWebOnlyTitle.
  ///
  /// In vi, this message translates to:
  /// **'Dùng trên bản web'**
  String get accessCashierWebOnlyTitle;

  /// No description provided for @accessCashierWebOnlyMessage.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản thu ngân hiện dùng trên hệ thống web dành cho thu ngân.'**
  String get accessCashierWebOnlyMessage;

  /// No description provided for @accessAdminWebOnlyTitle.
  ///
  /// In vi, this message translates to:
  /// **'Quản trị hệ thống'**
  String get accessAdminWebOnlyTitle;

  /// No description provided for @accessAdminWebOnlyMessage.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản quản trị hệ thống dùng trên trang quản trị web.'**
  String get accessAdminWebOnlyMessage;

  /// No description provided for @accessUnsupportedRoleTitle.
  ///
  /// In vi, this message translates to:
  /// **'Vai trò chưa được hỗ trợ'**
  String get accessUnsupportedRoleTitle;

  /// No description provided for @accessUnsupportedRoleMessage.
  ///
  /// In vi, this message translates to:
  /// **'Ứng dụng chưa hỗ trợ vai trò của tài khoản này.'**
  String get accessUnsupportedRoleMessage;

  /// No description provided for @settingsRestaurantSection.
  ///
  /// In vi, this message translates to:
  /// **'Nhà hàng'**
  String get settingsRestaurantSection;

  /// No description provided for @settingsQrOrderingSection.
  ///
  /// In vi, this message translates to:
  /// **'Gọi món qua QR'**
  String get settingsQrOrderingSection;

  /// No description provided for @settingsAccountSection.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản'**
  String get settingsAccountSection;

  /// No description provided for @settingsMyAccountTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản của tôi'**
  String get settingsMyAccountTitle;

  /// No description provided for @settingsLoading.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải…'**
  String get settingsLoading;

  /// No description provided for @settingsRestaurantInfoTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin nhà hàng'**
  String get settingsRestaurantInfoTitle;

  /// No description provided for @settingsRestaurantLoadFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không tải được thông tin nhà hàng. Chạm để thử lại.'**
  String get settingsRestaurantLoadFailed;

  /// No description provided for @settingsTransferAccountTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản nhận chuyển khoản'**
  String get settingsTransferAccountTitle;

  /// No description provided for @settingsTransferAccountLoadFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không tải được tài khoản. Chạm để thử lại.'**
  String get settingsTransferAccountLoadFailed;

  /// No description provided for @settingsTransferAccountNotConfigured.
  ///
  /// In vi, this message translates to:
  /// **'Chưa cài tài khoản'**
  String get settingsTransferAccountNotConfigured;

  /// No description provided for @settingsPackageTitle.
  ///
  /// In vi, this message translates to:
  /// **'Gói dịch vụ'**
  String get settingsPackageTitle;

  /// No description provided for @settingsPackageLoadFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không tải được gói dịch vụ. Chạm để thử lại.'**
  String get settingsPackageLoadFailed;

  /// No description provided for @settingsPackageExpiredLower.
  ///
  /// In vi, this message translates to:
  /// **'đã hết hạn'**
  String get settingsPackageExpiredLower;

  /// No description provided for @settingsPackageDaysLeftLower.
  ///
  /// In vi, this message translates to:
  /// **'còn {days} ngày'**
  String settingsPackageDaysLeftLower(int days);

  /// No description provided for @settingsPackageExpiresOn.
  ///
  /// In vi, this message translates to:
  /// **' (hết hạn {date})'**
  String settingsPackageExpiresOn(String date);

  /// No description provided for @settingsMenuLinkTitle.
  ///
  /// In vi, this message translates to:
  /// **'QR menu mang đi'**
  String get settingsMenuLinkTitle;

  /// No description provided for @settingsMenuLinkLoadFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không tải được link menu. Chạm để thử lại.'**
  String get settingsMenuLinkLoadFailed;

  /// No description provided for @settingsMenuLinkNotCreated.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tạo link menu'**
  String get settingsMenuLinkNotCreated;

  /// No description provided for @settingsMenuLinkSummary.
  ///
  /// In vi, this message translates to:
  /// **'Thẻ in, mã QR, chia sẻ'**
  String get settingsMenuLinkSummary;

  /// No description provided for @settingsRestaurantSaved.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu thông tin nhà hàng.'**
  String get settingsRestaurantSaved;

  /// No description provided for @settingsRestaurantEditTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Sửa thông tin nhà hàng'**
  String get settingsRestaurantEditTooltip;

  /// No description provided for @settingsRestaurantName.
  ///
  /// In vi, this message translates to:
  /// **'Tên nhà hàng'**
  String get settingsRestaurantName;

  /// No description provided for @settingsRestaurantCode.
  ///
  /// In vi, this message translates to:
  /// **'Mã nhà hàng'**
  String get settingsRestaurantCode;

  /// No description provided for @settingsRestaurantLegalName.
  ///
  /// In vi, this message translates to:
  /// **'Tên pháp lý'**
  String get settingsRestaurantLegalName;

  /// No description provided for @settingsRestaurantLegalNameOptional.
  ///
  /// In vi, this message translates to:
  /// **'Tên pháp lý (không bắt buộc)'**
  String get settingsRestaurantLegalNameOptional;

  /// No description provided for @settingsRestaurantPhone.
  ///
  /// In vi, this message translates to:
  /// **'Số điện thoại'**
  String get settingsRestaurantPhone;

  /// No description provided for @settingsRestaurantAddress.
  ///
  /// In vi, this message translates to:
  /// **'Địa chỉ'**
  String get settingsRestaurantAddress;

  /// No description provided for @settingsRestaurantTimezone.
  ///
  /// In vi, this message translates to:
  /// **'Múi giờ'**
  String get settingsRestaurantTimezone;

  /// No description provided for @settingsRestaurantCurrency.
  ///
  /// In vi, this message translates to:
  /// **'Tiền tệ'**
  String get settingsRestaurantCurrency;

  /// No description provided for @settingsRestaurantStatus.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái'**
  String get settingsRestaurantStatus;

  /// No description provided for @settingsStatusActive.
  ///
  /// In vi, this message translates to:
  /// **'Đang hoạt động'**
  String get settingsStatusActive;

  /// No description provided for @settingsStatusSuspended.
  ///
  /// In vi, this message translates to:
  /// **'Tạm ngừng'**
  String get settingsStatusSuspended;

  /// No description provided for @settingsStatusInactive.
  ///
  /// In vi, this message translates to:
  /// **'Ngừng hoạt động'**
  String get settingsStatusInactive;

  /// No description provided for @settingsStatusNotActive.
  ///
  /// In vi, this message translates to:
  /// **'Chưa hoạt động'**
  String get settingsStatusNotActive;

  /// No description provided for @settingsRestaurantNameMinLength.
  ///
  /// In vi, this message translates to:
  /// **'Tên cần ít nhất 2 ký tự.'**
  String get settingsRestaurantNameMinLength;

  /// No description provided for @settingsQrTableChannelLower.
  ///
  /// In vi, this message translates to:
  /// **'gọi món tại bàn'**
  String get settingsQrTableChannelLower;

  /// No description provided for @settingsQrTakeawayChannelLower.
  ///
  /// In vi, this message translates to:
  /// **'gọi món mang đi'**
  String get settingsQrTakeawayChannelLower;

  /// No description provided for @settingsQrTableTitle.
  ///
  /// In vi, this message translates to:
  /// **'Gọi món tại bàn'**
  String get settingsQrTableTitle;

  /// No description provided for @settingsQrTakeawayTitle.
  ///
  /// In vi, this message translates to:
  /// **'Gọi món mang đi'**
  String get settingsQrTakeawayTitle;

  /// No description provided for @settingsQrDisableTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tắt {channel}?'**
  String settingsQrDisableTitle(String channel);

  /// No description provided for @settingsQrDisableMessage.
  ///
  /// In vi, this message translates to:
  /// **'Các yêu cầu QR đang chờ của kênh này sẽ bị huỷ.'**
  String get settingsQrDisableMessage;

  /// No description provided for @settingsQrDisableAction.
  ///
  /// In vi, this message translates to:
  /// **'Tắt'**
  String get settingsQrDisableAction;

  /// No description provided for @settingsQrEnabledToast.
  ///
  /// In vi, this message translates to:
  /// **'Đã bật {channel} qua QR.'**
  String settingsQrEnabledToast(String channel);

  /// No description provided for @settingsQrDisabledToast.
  ///
  /// In vi, this message translates to:
  /// **'Đã tắt {channel} qua QR.'**
  String settingsQrDisabledToast(String channel);

  /// No description provided for @settingsQrFeatureMissing.
  ///
  /// In vi, this message translates to:
  /// **'Gói dịch vụ hiện tại chưa có tính năng {feature}.'**
  String settingsQrFeatureMissing(String feature);

  /// No description provided for @settingsQrEnabledSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Khách quét QR để gửi yêu cầu gọi món.'**
  String get settingsQrEnabledSubtitle;

  /// No description provided for @settingsQrDisabledSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Đang tắt: khách vẫn xem được menu nhưng không gọi món được.'**
  String get settingsQrDisabledSubtitle;

  /// No description provided for @settingsViewOnlyHint.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chỉ có quyền xem cài đặt này.'**
  String get settingsViewOnlyHint;

  /// No description provided for @settingsMenuLinkCreated.
  ///
  /// In vi, this message translates to:
  /// **'Đã tạo link menu.'**
  String get settingsMenuLinkCreated;

  /// No description provided for @settingsMenuLinkRotateTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đổi link menu?'**
  String get settingsMenuLinkRotateTitle;

  /// No description provided for @settingsMenuLinkRotateMessage.
  ///
  /// In vi, this message translates to:
  /// **'Link và mã QR cũ sẽ ngừng hoạt động. Các thẻ đã in theo mã cũ sẽ không quét được nữa và cần in lại.'**
  String get settingsMenuLinkRotateMessage;

  /// No description provided for @settingsMenuLinkRotateAction.
  ///
  /// In vi, this message translates to:
  /// **'Đổi link'**
  String get settingsMenuLinkRotateAction;

  /// No description provided for @settingsMenuLinkRotated.
  ///
  /// In vi, this message translates to:
  /// **'Đã đổi link menu. Hãy in lại thẻ QR.'**
  String get settingsMenuLinkRotated;

  /// No description provided for @settingsMenuLinkRotateTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Đổi link menu'**
  String get settingsMenuLinkRotateTooltip;

  /// No description provided for @settingsMenuLinkEmptyBody.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tạo link menu cho khách mang đi. Tạo link để in thẻ QR đặt ở quầy, khách quét mã để xem menu và đặt món mang đi.'**
  String get settingsMenuLinkEmptyBody;

  /// No description provided for @settingsMenuLinkCreateAction.
  ///
  /// In vi, this message translates to:
  /// **'Tạo link menu'**
  String get settingsMenuLinkCreateAction;

  /// No description provided for @settingsTransferSaved.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu tài khoản nhận chuyển khoản.'**
  String get settingsTransferSaved;

  /// No description provided for @settingsTransferRemoveTitle.
  ///
  /// In vi, this message translates to:
  /// **'Gỡ tài khoản nhận chuyển khoản?'**
  String get settingsTransferRemoveTitle;

  /// No description provided for @settingsTransferRemoveMessage.
  ///
  /// In vi, this message translates to:
  /// **'Khi khách chọn chuyển khoản sẽ không còn hiện mã QR cho đến khi bạn thêm tài khoản mới. Các khoản đã thu không bị ảnh hưởng.'**
  String get settingsTransferRemoveMessage;

  /// No description provided for @settingsTransferRemoveAction.
  ///
  /// In vi, this message translates to:
  /// **'Gỡ tài khoản'**
  String get settingsTransferRemoveAction;

  /// No description provided for @settingsTransferRemoved.
  ///
  /// In vi, this message translates to:
  /// **'Đã gỡ tài khoản nhận chuyển khoản.'**
  String get settingsTransferRemoved;

  /// No description provided for @settingsTransferEditTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Sửa tài khoản nhận chuyển khoản'**
  String get settingsTransferEditTooltip;

  /// No description provided for @settingsTransferEmptyEditable.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có tài khoản nhận chuyển khoản. Thêm tài khoản để hiện mã VietQR có sẵn số tiền khi khách chọn chuyển khoản.'**
  String get settingsTransferEmptyEditable;

  /// No description provided for @settingsTransferEmptyReadOnly.
  ///
  /// In vi, this message translates to:
  /// **'Nhà hàng chưa cài tài khoản nhận chuyển khoản.'**
  String get settingsTransferEmptyReadOnly;

  /// No description provided for @settingsTransferAddAction.
  ///
  /// In vi, this message translates to:
  /// **'Thêm tài khoản'**
  String get settingsTransferAddAction;

  /// No description provided for @settingsTransferAddTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thêm tài khoản nhận chuyển khoản'**
  String get settingsTransferAddTitle;

  /// No description provided for @settingsTransferEditTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sửa tài khoản nhận chuyển khoản'**
  String get settingsTransferEditTitle;

  /// No description provided for @settingsTransferDialogSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Khách quét mã VietQR sẽ chuyển tiền vào tài khoản này.'**
  String get settingsTransferDialogSubtitle;

  /// No description provided for @settingsTransferBankLabel.
  ///
  /// In vi, this message translates to:
  /// **'Ngân hàng'**
  String get settingsTransferBankLabel;

  /// No description provided for @settingsTransferAccountNumberLabel.
  ///
  /// In vi, this message translates to:
  /// **'Số tài khoản'**
  String get settingsTransferAccountNumberLabel;

  /// No description provided for @settingsTransferAccountHolderLabel.
  ///
  /// In vi, this message translates to:
  /// **'Chủ tài khoản'**
  String get settingsTransferAccountHolderLabel;

  /// No description provided for @settingsTransferAccountHolderFieldLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tên chủ tài khoản'**
  String get settingsTransferAccountHolderFieldLabel;

  /// No description provided for @settingsTransferNormalizedHelper.
  ///
  /// In vi, this message translates to:
  /// **'Sẽ lưu là: {name}'**
  String settingsTransferNormalizedHelper(String name);

  /// No description provided for @settingsTransferAccountHolderHint.
  ///
  /// In vi, this message translates to:
  /// **'Viết như trên thẻ ngân hàng, ví dụ NGUYEN VAN A.'**
  String get settingsTransferAccountHolderHint;

  /// No description provided for @settingsTransferUpdatedLabel.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật'**
  String get settingsTransferUpdatedLabel;

  /// No description provided for @settingsTransferBankRequired.
  ///
  /// In vi, this message translates to:
  /// **'Hãy chọn ngân hàng.'**
  String get settingsTransferBankRequired;

  /// No description provided for @settingsTransferAccountNumberRequired.
  ///
  /// In vi, this message translates to:
  /// **'Nhập số tài khoản.'**
  String get settingsTransferAccountNumberRequired;

  /// No description provided for @settingsTransferAccountNumberMaxLength.
  ///
  /// In vi, this message translates to:
  /// **'Số tài khoản tối đa {max} ký tự.'**
  String settingsTransferAccountNumberMaxLength(int max);

  /// No description provided for @settingsTransferAccountNumberInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Số tài khoản chỉ gồm chữ số và chữ cái.'**
  String get settingsTransferAccountNumberInvalid;

  /// No description provided for @settingsTransferAccountNameRequired.
  ///
  /// In vi, this message translates to:
  /// **'Nhập tên chủ tài khoản.'**
  String get settingsTransferAccountNameRequired;

  /// No description provided for @settingsTransferAccountNameMaxLength.
  ///
  /// In vi, this message translates to:
  /// **'Tên chủ tài khoản tối đa {max} ký tự.'**
  String settingsTransferAccountNameMaxLength(int max);

  /// No description provided for @settingsTransferAccountNameInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Tên chủ tài khoản chỉ gồm chữ cái, chữ số và khoảng trắng.'**
  String get settingsTransferAccountNameInvalid;

  /// No description provided for @settingsBankPickerTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chọn ngân hàng'**
  String get settingsBankPickerTitle;

  /// No description provided for @settingsBankPickerSearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm theo tên hoặc mã BIN'**
  String get settingsBankPickerSearchHint;

  /// No description provided for @settingsBankPickerEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy ngân hàng phù hợp.'**
  String get settingsBankPickerEmpty;

  /// No description provided for @settingsPackageStartLabel.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu'**
  String get settingsPackageStartLabel;

  /// No description provided for @settingsPackageEndLabel.
  ///
  /// In vi, this message translates to:
  /// **'Hết hạn'**
  String get settingsPackageEndLabel;

  /// No description provided for @settingsPackageMaxStaffLabel.
  ///
  /// In vi, this message translates to:
  /// **'Số nhân viên tối đa'**
  String get settingsPackageMaxStaffLabel;

  /// No description provided for @settingsPackageUnlimited.
  ///
  /// In vi, this message translates to:
  /// **'Không giới hạn'**
  String get settingsPackageUnlimited;

  /// No description provided for @settingsPackageFeaturesTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tính năng trong gói ({count})'**
  String settingsPackageFeaturesTitle(int count);

  /// No description provided for @settingsPackageContactHint.
  ///
  /// In vi, this message translates to:
  /// **'Liên hệ quản trị viên Xây POS để thay đổi hoặc gia hạn gói.'**
  String get settingsPackageContactHint;

  /// No description provided for @settingsPackageExpired.
  ///
  /// In vi, this message translates to:
  /// **'Đã hết hạn'**
  String get settingsPackageExpired;

  /// No description provided for @settingsPackageDaysCount.
  ///
  /// In vi, this message translates to:
  /// **'{days} ngày'**
  String settingsPackageDaysCount(int days);

  /// No description provided for @settingsPackageRemaining.
  ///
  /// In vi, this message translates to:
  /// **'còn lại'**
  String get settingsPackageRemaining;

  /// No description provided for @settingsAccountFullName.
  ///
  /// In vi, this message translates to:
  /// **'Họ tên'**
  String get settingsAccountFullName;

  /// No description provided for @settingsAccountEmail.
  ///
  /// In vi, this message translates to:
  /// **'Email'**
  String get settingsAccountEmail;

  /// No description provided for @settingsAccountRole.
  ///
  /// In vi, this message translates to:
  /// **'Vai trò'**
  String get settingsAccountRole;

  /// No description provided for @settingsAccountDeleteSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu xóa vĩnh viễn sau 30 ngày chờ'**
  String get settingsAccountDeleteSubtitle;

  /// No description provided for @pkgFeatureMenuManagement.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý thực đơn'**
  String get pkgFeatureMenuManagement;

  /// No description provided for @pkgFeaturePosQuickOrder.
  ///
  /// In vi, this message translates to:
  /// **'Gọi món nhanh'**
  String get pkgFeaturePosQuickOrder;

  /// No description provided for @pkgFeatureOrderManagement.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý đơn hàng'**
  String get pkgFeatureOrderManagement;

  /// No description provided for @pkgFeaturePaymentManagement.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán'**
  String get pkgFeaturePaymentManagement;

  /// No description provided for @pkgFeatureDailyRevenue.
  ///
  /// In vi, this message translates to:
  /// **'Doanh thu ngày'**
  String get pkgFeatureDailyRevenue;

  /// No description provided for @pkgFeatureDetailReport.
  ///
  /// In vi, this message translates to:
  /// **'Báo cáo chi tiết'**
  String get pkgFeatureDetailReport;

  /// No description provided for @pkgFeatureQrMenuView.
  ///
  /// In vi, this message translates to:
  /// **'Thực đơn QR'**
  String get pkgFeatureQrMenuView;

  /// No description provided for @pkgFeatureQrStaticOrder.
  ///
  /// In vi, this message translates to:
  /// **'Gọi món qua QR chung'**
  String get pkgFeatureQrStaticOrder;

  /// No description provided for @pkgFeatureQrTableOrder.
  ///
  /// In vi, this message translates to:
  /// **'Gọi món qua QR tại bàn'**
  String get pkgFeatureQrTableOrder;

  /// No description provided for @pkgFeatureReceiptPrint.
  ///
  /// In vi, this message translates to:
  /// **'In hóa đơn'**
  String get pkgFeatureReceiptPrint;

  /// No description provided for @pkgFeatureReceiptReprint.
  ///
  /// In vi, this message translates to:
  /// **'In lại hóa đơn'**
  String get pkgFeatureReceiptReprint;

  /// No description provided for @pkgFeatureTableManagement.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý bàn'**
  String get pkgFeatureTableManagement;

  /// No description provided for @pkgFeatureStaffManagement.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý nhân viên'**
  String get pkgFeatureStaffManagement;

  /// No description provided for @pkgFeatureStaffPermission.
  ///
  /// In vi, this message translates to:
  /// **'Phân quyền nhân viên'**
  String get pkgFeatureStaffPermission;

  /// No description provided for @pkgFeatureKitchenDisplay.
  ///
  /// In vi, this message translates to:
  /// **'Màn hình bếp'**
  String get pkgFeatureKitchenDisplay;

  /// No description provided for @pkgFeatureKitchenTicketPrint.
  ///
  /// In vi, this message translates to:
  /// **'In phiếu bếp'**
  String get pkgFeatureKitchenTicketPrint;

  /// No description provided for @pkgFeatureKitchenTicketReprint.
  ///
  /// In vi, this message translates to:
  /// **'In lại phiếu bếp'**
  String get pkgFeatureKitchenTicketReprint;

  /// No description provided for @pkgFeatureInventoryManagement.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý kho'**
  String get pkgFeatureInventoryManagement;

  /// No description provided for @pkgFeatureRecipeManagement.
  ///
  /// In vi, this message translates to:
  /// **'Công thức món'**
  String get pkgFeatureRecipeManagement;

  /// No description provided for @pkgFeatureLowStockAlert.
  ///
  /// In vi, this message translates to:
  /// **'Cảnh báo tồn thấp'**
  String get pkgFeatureLowStockAlert;

  /// No description provided for @pkgFeatureStockAudit.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm kê'**
  String get pkgFeatureStockAudit;

  /// No description provided for @pkgFeatureAdvancedAnalytics.
  ///
  /// In vi, this message translates to:
  /// **'Phân tích nâng cao'**
  String get pkgFeatureAdvancedAnalytics;

  /// No description provided for @pkgFeatureAiDemandForecast.
  ///
  /// In vi, this message translates to:
  /// **'Dự báo nhu cầu (AI)'**
  String get pkgFeatureAiDemandForecast;

  /// No description provided for @pkgFeatureAiMenuRecommendation.
  ///
  /// In vi, this message translates to:
  /// **'Gợi ý thực đơn (AI)'**
  String get pkgFeatureAiMenuRecommendation;

  /// No description provided for @orderLabelServiceDineIn.
  ///
  /// In vi, this message translates to:
  /// **'Tại bàn'**
  String get orderLabelServiceDineIn;

  /// No description provided for @orderLabelServiceTakeaway.
  ///
  /// In vi, this message translates to:
  /// **'Mang đi'**
  String get orderLabelServiceTakeaway;

  /// No description provided for @orderLabelStatusOpen.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác nhận'**
  String get orderLabelStatusOpen;

  /// No description provided for @orderLabelStatusConfirmed.
  ///
  /// In vi, this message translates to:
  /// **'Đã xác nhận'**
  String get orderLabelStatusConfirmed;

  /// No description provided for @orderLabelStatusPreparing.
  ///
  /// In vi, this message translates to:
  /// **'Đang chế biến'**
  String get orderLabelStatusPreparing;

  /// No description provided for @orderLabelStatusReady.
  ///
  /// In vi, this message translates to:
  /// **'Sẵn sàng'**
  String get orderLabelStatusReady;

  /// No description provided for @orderLabelStatusServed.
  ///
  /// In vi, this message translates to:
  /// **'Đã phục vụ'**
  String get orderLabelStatusServed;

  /// No description provided for @orderLabelStatusCompleted.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn tất'**
  String get orderLabelStatusCompleted;

  /// No description provided for @orderLabelStatusCancelled.
  ///
  /// In vi, this message translates to:
  /// **'Đã hủy'**
  String get orderLabelStatusCancelled;

  /// No description provided for @orderLabelItemPending.
  ///
  /// In vi, this message translates to:
  /// **'Chờ xử lý'**
  String get orderLabelItemPending;

  /// No description provided for @orderLabelItemCooking.
  ///
  /// In vi, this message translates to:
  /// **'Đang chế biến'**
  String get orderLabelItemCooking;

  /// No description provided for @orderLabelItemReady.
  ///
  /// In vi, this message translates to:
  /// **'Sẵn sàng'**
  String get orderLabelItemReady;

  /// No description provided for @orderLabelItemServed.
  ///
  /// In vi, this message translates to:
  /// **'Đã phục vụ'**
  String get orderLabelItemServed;

  /// No description provided for @orderLabelItemCancelled.
  ///
  /// In vi, this message translates to:
  /// **'Đã hủy'**
  String get orderLabelItemCancelled;

  /// No description provided for @orderLabelPayUnpaid.
  ///
  /// In vi, this message translates to:
  /// **'Chưa thanh toán'**
  String get orderLabelPayUnpaid;

  /// No description provided for @orderLabelPayPartiallyPaid.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán một phần'**
  String get orderLabelPayPartiallyPaid;

  /// No description provided for @orderLabelPayPaid.
  ///
  /// In vi, this message translates to:
  /// **'Đã thanh toán'**
  String get orderLabelPayPaid;

  /// No description provided for @orderLabelPayPartiallyRefunded.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn một phần'**
  String get orderLabelPayPartiallyRefunded;

  /// No description provided for @orderLabelPayRefunded.
  ///
  /// In vi, this message translates to:
  /// **'Đã hoàn tiền'**
  String get orderLabelPayRefunded;

  /// No description provided for @orderLabelMethodCash.
  ///
  /// In vi, this message translates to:
  /// **'Tiền mặt'**
  String get orderLabelMethodCash;

  /// No description provided for @orderLabelMethodTransfer.
  ///
  /// In vi, this message translates to:
  /// **'Chuyển khoản'**
  String get orderLabelMethodTransfer;

  /// No description provided for @orderLabelActionStartCooking.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu chế biến'**
  String get orderLabelActionStartCooking;

  /// No description provided for @orderLabelActionMarkReady.
  ///
  /// In vi, this message translates to:
  /// **'Đã chế biến xong'**
  String get orderLabelActionMarkReady;

  /// No description provided for @orderLabelActionMarkServed.
  ///
  /// In vi, this message translates to:
  /// **'Đã phục vụ'**
  String get orderLabelActionMarkServed;

  /// No description provided for @tableErrSelectActiveArea.
  ///
  /// In vi, this message translates to:
  /// **'Chọn khu vực đang hoạt động.'**
  String get tableErrSelectActiveArea;

  /// No description provided for @tableErrScopeChanged.
  ///
  /// In vi, this message translates to:
  /// **'Phiên làm việc hoặc quyền quản lý bàn đã thay đổi.'**
  String get tableErrScopeChanged;

  /// No description provided for @tableErrOccupied.
  ///
  /// In vi, this message translates to:
  /// **'Bàn đang có khách, không thể thực hiện thao tác này.'**
  String get tableErrOccupied;

  /// No description provided for @tableErrTerminalSession.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ phiên đang mở mới được thay đổi.'**
  String get tableErrTerminalSession;

  /// No description provided for @tableErrVersionMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Version không khớp bản đang sửa. Hãy tải lại dữ liệu.'**
  String get tableErrVersionMismatch;

  /// No description provided for @tableErrCheckInput.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng kiểm tra thông tin đã nhập.'**
  String get tableErrCheckInput;

  /// No description provided for @tableErrBusy.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác đang xử lý. Vui lòng chờ.'**
  String get tableErrBusy;

  /// No description provided for @tableErrNetworkUncertain.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định thao tác đã được lưu hay chưa. Hãy tải lại xác minh trước khi gửi lại.'**
  String get tableErrNetworkUncertain;

  /// No description provided for @tableErrInvalidFilter.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc không hợp lệ; từ khóa tối đa 100 ký tự.'**
  String get tableErrInvalidFilter;

  /// No description provided for @tableErrUnexpectedSession.
  ///
  /// In vi, this message translates to:
  /// **'Máy chủ trả về phiên bàn không đúng yêu cầu.'**
  String get tableErrUnexpectedSession;

  /// No description provided for @tableErrInvalidIdempotencyKey.
  ///
  /// In vi, this message translates to:
  /// **'Key phải không trống và tối đa 100 ký tự.'**
  String get tableErrInvalidIdempotencyKey;

  /// No description provided for @tableErrTransferBusy.
  ///
  /// In vi, this message translates to:
  /// **'Phiên này đang có thao tác chuyển bàn khác.'**
  String get tableErrTransferBusy;

  /// No description provided for @tableErrTransferResultMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Kết quả chuyển bàn không đúng phiên yêu cầu.'**
  String get tableErrTransferResultMismatch;

  /// No description provided for @tableSaveChanges.
  ///
  /// In vi, this message translates to:
  /// **'Lưu thay đổi'**
  String get tableSaveChanges;

  /// No description provided for @tableReloadData.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại dữ liệu'**
  String get tableReloadData;

  /// No description provided for @tableDraftReloadTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thay thế bản đang sửa?'**
  String get tableDraftReloadTitle;

  /// No description provided for @tableDraftReloadMessage.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại sẽ thay nội dung bạn đang sửa bằng dữ liệu mới nhất từ máy chủ.'**
  String get tableDraftReloadMessage;

  /// No description provided for @tableKeepDraft.
  ///
  /// In vi, this message translates to:
  /// **'Giữ bản nháp'**
  String get tableKeepDraft;

  /// No description provided for @tableReplaceDraft.
  ///
  /// In vi, this message translates to:
  /// **'Thay thế bản nháp'**
  String get tableReplaceDraft;

  /// No description provided for @tableAssignAreaTitle.
  ///
  /// In vi, this message translates to:
  /// **'Gán khu vực • {code}'**
  String tableAssignAreaTitle(String code);

  /// No description provided for @tableNoArea.
  ///
  /// In vi, this message translates to:
  /// **'Không thuộc khu vực'**
  String get tableNoArea;

  /// No description provided for @tableInactiveSuffix.
  ///
  /// In vi, this message translates to:
  /// **' (ngừng hoạt động)'**
  String get tableInactiveSuffix;

  /// No description provided for @tableCannotChangeAreaOccupied.
  ///
  /// In vi, this message translates to:
  /// **'Không thể đổi khu vực khi bàn đang có khách.'**
  String get tableCannotChangeAreaOccupied;

  /// No description provided for @tablePickOrClearArea.
  ///
  /// In vi, this message translates to:
  /// **'Chọn hoặc bỏ gán khu vực'**
  String get tablePickOrClearArea;

  /// No description provided for @tableAddArea.
  ///
  /// In vi, this message translates to:
  /// **'Thêm khu vực'**
  String get tableAddArea;

  /// No description provided for @tableEditArea.
  ///
  /// In vi, this message translates to:
  /// **'Sửa khu vực'**
  String get tableEditArea;

  /// No description provided for @tableAreaName.
  ///
  /// In vi, this message translates to:
  /// **'Tên khu vực'**
  String get tableAreaName;

  /// No description provided for @tableDescription.
  ///
  /// In vi, this message translates to:
  /// **'Mô tả'**
  String get tableDescription;

  /// No description provided for @tableDisplayOrder.
  ///
  /// In vi, this message translates to:
  /// **'Thứ tự hiển thị'**
  String get tableDisplayOrder;

  /// No description provided for @tablePickAreaTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chọn khu vực'**
  String get tablePickAreaTitle;

  /// No description provided for @tableSearchAreaHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm khu vực'**
  String get tableSearchAreaHint;

  /// No description provided for @tableAllAreas.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả khu vực'**
  String get tableAllAreas;

  /// No description provided for @tableNoMatchingArea.
  ///
  /// In vi, this message translates to:
  /// **'Không có khu vực phù hợp.'**
  String get tableNoMatchingArea;

  /// No description provided for @tablePrevPage.
  ///
  /// In vi, this message translates to:
  /// **'Trang trước'**
  String get tablePrevPage;

  /// No description provided for @tableNextPage.
  ///
  /// In vi, this message translates to:
  /// **'Trang sau'**
  String get tableNextPage;

  /// No description provided for @tablePageSummary.
  ///
  /// In vi, this message translates to:
  /// **'Trang {page}/{pages} • {total} kết quả'**
  String tablePageSummary(int page, int pages, int total);

  /// No description provided for @tableCheckCreationTitle.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra kết quả tạo'**
  String get tableCheckCreationTitle;

  /// No description provided for @tableCheckCreationSubmit.
  ///
  /// In vi, this message translates to:
  /// **'Đã kiểm tra, cho phép gửi lại'**
  String get tableCheckCreationSubmit;

  /// No description provided for @tableCheckCreationBody.
  ///
  /// In vi, this message translates to:
  /// **'Nếu mục vừa tạo đã có trong danh sách, hãy đóng form để tránh tạo trùng. Chỉ gửi lại sau khi bạn đã kiểm tra kết quả dưới đây.'**
  String get tableCheckCreationBody;

  /// No description provided for @tableCheckCreationEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tìm thấy kết quả phù hợp trên máy chủ.'**
  String get tableCheckCreationEmpty;

  /// No description provided for @tableCancelWrongSessionTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hủy phiên mở nhầm'**
  String get tableCancelWrongSessionTitle;

  /// No description provided for @tableOpenSessionTitle.
  ///
  /// In vi, this message translates to:
  /// **'Mở phiên phục vụ'**
  String get tableOpenSessionTitle;

  /// No description provided for @tableEditSessionTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sửa phiên phục vụ'**
  String get tableEditSessionTitle;

  /// No description provided for @tableConfirmCancelSession.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận hủy phiên'**
  String get tableConfirmCancelSession;

  /// No description provided for @tableTableWithCode.
  ///
  /// In vi, this message translates to:
  /// **'Bàn {code}'**
  String tableTableWithCode(String code);

  /// No description provided for @tableActionNotAllowedState.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái hiện tại không cho phép thao tác này.'**
  String get tableActionNotAllowedState;

  /// No description provided for @tableCancelWrongSessionNote.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ hủy phiên đã mở nhầm. Đây không phải thao tác thanh toán hay đóng bàn sau thanh toán.'**
  String get tableCancelWrongSessionNote;

  /// No description provided for @tableCancelReasonLabel.
  ///
  /// In vi, this message translates to:
  /// **'Lý do hủy'**
  String get tableCancelReasonLabel;

  /// No description provided for @tableGuestCountLabel.
  ///
  /// In vi, this message translates to:
  /// **'Số khách'**
  String get tableGuestCountLabel;

  /// No description provided for @tableGuestCountHelper.
  ///
  /// In vi, this message translates to:
  /// **'Có thể lớn hơn sức chứa của bàn.'**
  String get tableGuestCountHelper;

  /// No description provided for @tableNoteLabel.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú'**
  String get tableNoteLabel;

  /// No description provided for @tableAddTable.
  ///
  /// In vi, this message translates to:
  /// **'Thêm bàn'**
  String get tableAddTable;

  /// No description provided for @tableEditTableTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sửa thông tin bàn'**
  String get tableEditTableTitle;

  /// No description provided for @tableOccupiedEditHint.
  ///
  /// In vi, this message translates to:
  /// **'Bàn đang có khách: chỉ sửa tên và thứ tự hiển thị.'**
  String get tableOccupiedEditHint;

  /// No description provided for @tableCodeLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mã bàn'**
  String get tableCodeLabel;

  /// No description provided for @tableNameLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tên bàn'**
  String get tableNameLabel;

  /// No description provided for @tableCapacityLabel.
  ///
  /// In vi, this message translates to:
  /// **'Sức chứa'**
  String get tableCapacityLabel;

  /// No description provided for @tableAreaLabel.
  ///
  /// In vi, this message translates to:
  /// **'Khu vực'**
  String get tableAreaLabel;

  /// No description provided for @tableAreaAndStatusSeparateHint.
  ///
  /// In vi, this message translates to:
  /// **'Gán khu vực và đổi trạng thái là các thao tác riêng.'**
  String get tableAreaAndStatusSeparateHint;

  /// No description provided for @tableUnassignedArea.
  ///
  /// In vi, this message translates to:
  /// **'Chưa gán khu vực'**
  String get tableUnassignedArea;

  /// No description provided for @tableChoose.
  ///
  /// In vi, this message translates to:
  /// **'Chọn'**
  String get tableChoose;

  /// No description provided for @tableConfigStatusLabel.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái cấu hình'**
  String get tableConfigStatusLabel;

  /// No description provided for @tableStatusActiveShort.
  ///
  /// In vi, this message translates to:
  /// **'Hoạt động'**
  String get tableStatusActiveShort;

  /// No description provided for @tableDetailTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết bàn'**
  String get tableDetailTitle;

  /// No description provided for @tableCodePrefix.
  ///
  /// In vi, this message translates to:
  /// **'Mã bàn {code}'**
  String tableCodePrefix(String code);

  /// No description provided for @tableCapacityPeople.
  ///
  /// In vi, this message translates to:
  /// **'{count} người'**
  String tableCapacityPeople(int count);

  /// No description provided for @tableCreatedLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tạo'**
  String get tableCreatedLabel;

  /// No description provided for @tableCurrentSessionHeading.
  ///
  /// In vi, this message translates to:
  /// **'Phiên hiện tại'**
  String get tableCurrentSessionHeading;

  /// No description provided for @tableNoOpenSession.
  ///
  /// In vi, this message translates to:
  /// **'Bàn chưa có phiên đang mở.'**
  String get tableNoOpenSession;

  /// No description provided for @tableViewSessionHistory.
  ///
  /// In vi, this message translates to:
  /// **'Xem lịch sử phiên'**
  String get tableViewSessionHistory;

  /// No description provided for @tableOccupied.
  ///
  /// In vi, this message translates to:
  /// **'Có khách'**
  String get tableOccupied;

  /// No description provided for @tableOccupiedWithGuests.
  ///
  /// In vi, this message translates to:
  /// **'Có khách · {count} người'**
  String tableOccupiedWithGuests(int count);

  /// No description provided for @tableEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Trống'**
  String get tableEmpty;

  /// No description provided for @tableTransfer.
  ///
  /// In vi, this message translates to:
  /// **'Chuyển bàn'**
  String get tableTransfer;

  /// No description provided for @tableTransferHistory.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử chuyển bàn'**
  String get tableTransferHistory;

  /// No description provided for @tableMergeTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ghép / tách bàn'**
  String get tableMergeTitle;

  /// No description provided for @tableMergeAddButton.
  ///
  /// In vi, this message translates to:
  /// **'Ghép thêm bàn'**
  String get tableMergeAddButton;

  /// No description provided for @tableMergeDetachButton.
  ///
  /// In vi, this message translates to:
  /// **'Tách bàn'**
  String get tableMergeDetachButton;

  /// No description provided for @tableMergePrimaryBadge.
  ///
  /// In vi, this message translates to:
  /// **'Bàn chính'**
  String get tableMergePrimaryBadge;

  /// No description provided for @tableMergeSecondaryBadge.
  ///
  /// In vi, this message translates to:
  /// **'Ghép chung'**
  String get tableMergeSecondaryBadge;

  /// No description provided for @tableMergeMergedWith.
  ///
  /// In vi, this message translates to:
  /// **'Ghép: {label}'**
  String tableMergeMergedWith(String label);

  /// No description provided for @tableMergeCurrentTables.
  ///
  /// In vi, this message translates to:
  /// **'Bàn trong phiên ({count}/10)'**
  String tableMergeCurrentTables(int count);

  /// No description provided for @tableMergeSelectFreeTables.
  ///
  /// In vi, this message translates to:
  /// **'Chọn bàn trống để ghép thêm'**
  String get tableMergeSelectFreeTables;

  /// No description provided for @tableMergeNoFreeTables.
  ///
  /// In vi, this message translates to:
  /// **'Không còn bàn trống khả dụng để ghép.'**
  String get tableMergeNoFreeTables;

  /// No description provided for @tableMergeMaxReached.
  ///
  /// In vi, this message translates to:
  /// **'Phiên đã đạt tối đa 10 bàn.'**
  String get tableMergeMaxReached;

  /// No description provided for @tableMergeDetachConfirmTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tách bàn {code} khỏi phiên?'**
  String tableMergeDetachConfirmTitle(String code);

  /// No description provided for @tableMergeDetachPrimaryNote.
  ///
  /// In vi, this message translates to:
  /// **'Đây là bàn chính. Khi tách, bàn phụ kế tiếp sẽ tự động trở thành bàn chính mới.'**
  String get tableMergeDetachPrimaryNote;

  /// No description provided for @tableMergeDetachReasonLabel.
  ///
  /// In vi, this message translates to:
  /// **'Lý do tách bàn (tùy chọn)'**
  String get tableMergeDetachReasonLabel;

  /// No description provided for @tableMergeAttachSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã ghép bàn: {label}'**
  String tableMergeAttachSuccess(String label);

  /// No description provided for @tableMergeDetachSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã tách bàn. Phiên hiện tại: {label}'**
  String tableMergeDetachSuccess(String label);

  /// No description provided for @tableOpenExtraTablesLabel.
  ///
  /// In vi, this message translates to:
  /// **'Ghép thêm bàn trống (tùy chọn)'**
  String get tableOpenExtraTablesLabel;

  /// No description provided for @tableOpenPrimaryHint.
  ///
  /// In vi, this message translates to:
  /// **'Bàn {code} sẽ là bàn chính (tối đa 10 bàn/phiên).'**
  String tableOpenPrimaryHint(String code);

  /// No description provided for @tableSessionDetail.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết phiên'**
  String get tableSessionDetail;

  /// No description provided for @tableEditSession.
  ///
  /// In vi, this message translates to:
  /// **'Sửa phiên'**
  String get tableEditSession;

  /// No description provided for @tableCancelMistakenOpen.
  ///
  /// In vi, this message translates to:
  /// **'Hủy mở nhầm'**
  String get tableCancelMistakenOpen;

  /// No description provided for @tableSessionServing.
  ///
  /// In vi, this message translates to:
  /// **'Đang phục vụ'**
  String get tableSessionServing;

  /// No description provided for @tableSessionClosed.
  ///
  /// In vi, this message translates to:
  /// **'Đã đóng'**
  String get tableSessionClosed;

  /// No description provided for @tableGuestsCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} khách'**
  String tableGuestsCount(int count);

  /// No description provided for @tableOpenedAt.
  ///
  /// In vi, this message translates to:
  /// **'Mở: {date}'**
  String tableOpenedAt(String date);

  /// No description provided for @tableNotePrefix.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú: {note}'**
  String tableNotePrefix(String note);

  /// No description provided for @tableClosedAt.
  ///
  /// In vi, this message translates to:
  /// **'Kết thúc: {date}'**
  String tableClosedAt(String date);

  /// No description provided for @tableCancelReasonPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Lý do hủy: {reason}'**
  String tableCancelReasonPrefix(String reason);

  /// No description provided for @tableSessionHistoryTitle.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử phiên phục vụ'**
  String get tableSessionHistoryTitle;

  /// No description provided for @tableSessionStatusLabel.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái phiên'**
  String get tableSessionStatusLabel;

  /// No description provided for @tableAll.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả'**
  String get tableAll;

  /// No description provided for @tableFilterOpenDate.
  ///
  /// In vi, this message translates to:
  /// **'Lọc ngày mở'**
  String get tableFilterOpenDate;

  /// No description provided for @tableClearDateFilter.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ lọc ngày'**
  String get tableClearDateFilter;

  /// No description provided for @tableNewestFirst.
  ///
  /// In vi, this message translates to:
  /// **'Mới nhất trước'**
  String get tableNewestFirst;

  /// No description provided for @tableOldestFirst.
  ///
  /// In vi, this message translates to:
  /// **'Cũ nhất trước'**
  String get tableOldestFirst;

  /// No description provided for @tableReloadHistory.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại lịch sử'**
  String get tableReloadHistory;

  /// No description provided for @tableNoMatchingSession.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có phiên phù hợp.'**
  String get tableNoMatchingSession;

  /// No description provided for @tableQrManageTitle.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý QR bàn'**
  String get tableQrManageTitle;

  /// No description provided for @tableQrInstruction.
  ///
  /// In vi, this message translates to:
  /// **'In thẻ và đặt lên bàn. Khách quét mã để xem menu và gọi món tại bàn này.'**
  String get tableQrInstruction;

  /// No description provided for @tableQrTechnicalDetails.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết kỹ thuật'**
  String get tableQrTechnicalDetails;

  /// No description provided for @tableQrTokenLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mã QR của bàn'**
  String get tableQrTokenLabel;

  /// No description provided for @tableQrPathLabel.
  ///
  /// In vi, this message translates to:
  /// **'Đường dẫn QR'**
  String get tableQrPathLabel;

  /// No description provided for @tableQrVersion.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản mã QR: {version}'**
  String tableQrVersion(int version);

  /// No description provided for @tableQrRotateWarningShort.
  ///
  /// In vi, this message translates to:
  /// **'Đổi mã sẽ làm thẻ đã in theo mã cũ không quét được nữa.'**
  String get tableQrRotateWarningShort;

  /// No description provided for @tableQrRotateTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đổi mã QR?'**
  String get tableQrRotateTitle;

  /// No description provided for @tableQrRotateConfirmBody.
  ///
  /// In vi, this message translates to:
  /// **'Mã QR cũ sẽ ngừng hoạt động. Các thẻ đã in theo mã cũ sẽ không quét được nữa và cần in lại.'**
  String get tableQrRotateConfirmBody;

  /// No description provided for @tableQrRotateButton.
  ///
  /// In vi, this message translates to:
  /// **'Đổi mã QR'**
  String get tableQrRotateButton;

  /// No description provided for @tableDeleteConfirmTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xóa bàn?'**
  String get tableDeleteConfirmTitle;

  /// No description provided for @tableDeleteConfirmBody.
  ///
  /// In vi, this message translates to:
  /// **'Xóa {code} • {name}? Mã bàn vẫn được giữ sau khi xóa. Lịch sử phiên vẫn có thể xem.'**
  String tableDeleteConfirmBody(String code, String name);

  /// No description provided for @tableDisableTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tắt bàn?'**
  String get tableDisableTitle;

  /// No description provided for @tableEnableTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bật bàn?'**
  String get tableEnableTitle;

  /// No description provided for @tableToggleStatusBody.
  ///
  /// In vi, this message translates to:
  /// **'Đổi {code} sang {status}?'**
  String tableToggleStatusBody(String code, String status);

  /// No description provided for @tableStatusInactiveLower.
  ///
  /// In vi, this message translates to:
  /// **'ngừng hoạt động'**
  String get tableStatusInactiveLower;

  /// No description provided for @tableStatusActiveLower.
  ///
  /// In vi, this message translates to:
  /// **'hoạt động'**
  String get tableStatusActiveLower;

  /// No description provided for @tableNoDescription.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có mô tả'**
  String get tableNoDescription;

  /// No description provided for @tableDeleteAreaTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xóa khu vực?'**
  String get tableDeleteAreaTitle;

  /// No description provided for @tableDeleteAreaBody.
  ///
  /// In vi, this message translates to:
  /// **'Xóa {name}? Khu vực phải không còn bàn, kể cả bàn ngừng hoạt động.'**
  String tableDeleteAreaBody(String name);

  /// No description provided for @tableDisableAreaTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tắt khu vực?'**
  String get tableDisableAreaTitle;

  /// No description provided for @tableEnableAreaTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bật khu vực?'**
  String get tableEnableAreaTitle;

  /// No description provided for @tableDisableAreaBody.
  ///
  /// In vi, this message translates to:
  /// **'Tắt {name}? Không thể tắt khi khu vực có phiên đang phục vụ.'**
  String tableDisableAreaBody(String name);

  /// No description provided for @tableEnableAreaBody.
  ///
  /// In vi, this message translates to:
  /// **'Bật {name}? Không thể tắt khi khu vực có phiên đang phục vụ.'**
  String tableEnableAreaBody(String name);

  /// No description provided for @tableActionsFor.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác cho {name}'**
  String tableActionsFor(String name);

  /// No description provided for @tableOccupiedActionDisabled.
  ///
  /// In vi, this message translates to:
  /// **'Không đổi được khi bàn đang có khách'**
  String get tableOccupiedActionDisabled;

  /// No description provided for @tableSectionServing.
  ///
  /// In vi, this message translates to:
  /// **'Phục vụ'**
  String get tableSectionServing;

  /// No description provided for @tableSessionHistoryShort.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử phiên'**
  String get tableSessionHistoryShort;

  /// No description provided for @tableSectionConfig.
  ///
  /// In vi, this message translates to:
  /// **'Cấu hình'**
  String get tableSectionConfig;

  /// No description provided for @tableEditInfo.
  ///
  /// In vi, this message translates to:
  /// **'Sửa thông tin'**
  String get tableEditInfo;

  /// No description provided for @tableAssignOrClearArea.
  ///
  /// In vi, this message translates to:
  /// **'Gán / bỏ khu vực'**
  String get tableAssignOrClearArea;

  /// No description provided for @tableManageQrShort.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý QR'**
  String get tableManageQrShort;

  /// No description provided for @tableDisableAction.
  ///
  /// In vi, this message translates to:
  /// **'Tắt bàn'**
  String get tableDisableAction;

  /// No description provided for @tableEnableAction.
  ///
  /// In vi, this message translates to:
  /// **'Bật bàn'**
  String get tableEnableAction;

  /// No description provided for @tableDeleteAction.
  ///
  /// In vi, this message translates to:
  /// **'Xóa bàn'**
  String get tableDeleteAction;

  /// No description provided for @tableTransferReplayed.
  ///
  /// In vi, this message translates to:
  /// **'Đã đối chiếu yêu cầu. Phiên hiện ở {code} • {name}.'**
  String tableTransferReplayed(String code, String name);

  /// No description provided for @tableTransferSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã chuyển phiên đến {code} • {name}.'**
  String tableTransferSuccess(String code, String name);

  /// No description provided for @tableTransferRetryPrevious.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại yêu cầu cũ'**
  String get tableTransferRetryPrevious;

  /// No description provided for @tableTransferConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận chuyển bàn'**
  String get tableTransferConfirm;

  /// No description provided for @tableTransferUncertainNotice.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định lần chuyển trước đã thành công hay chưa. Bàn đích, version và lý do đã được khóa. Hãy thử lại đúng yêu cầu cũ.'**
  String get tableTransferUncertainNotice;

  /// No description provided for @tableTransferConflictingMutationNotice.
  ///
  /// In vi, this message translates to:
  /// **'Phiên đang có thao tác tạo, sửa hoặc gọi thêm món. Hãy hoàn tất thao tác đó trước khi chuyển bàn.'**
  String get tableTransferConflictingMutationNotice;

  /// No description provided for @tableTransferCurrentTable.
  ///
  /// In vi, this message translates to:
  /// **'Bàn hiện tại: {code} • {name}'**
  String tableTransferCurrentTable(String code, String name);

  /// No description provided for @tableTransferOpenOnlyNotice.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ phiên đang phục vụ mới có thể chuyển bàn.'**
  String get tableTransferOpenOnlyNotice;

  /// No description provided for @tableTransferSearchEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Tìm bàn trống'**
  String get tableTransferSearchEmpty;

  /// No description provided for @tableTransferSearchHelper.
  ///
  /// In vi, this message translates to:
  /// **'Tìm theo mã hoặc tên bàn.'**
  String get tableTransferSearchHelper;

  /// No description provided for @tableTransferChangeArea.
  ///
  /// In vi, this message translates to:
  /// **'Đổi khu vực'**
  String get tableTransferChangeArea;

  /// No description provided for @tableClearFilterShort.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ lọc'**
  String get tableClearFilterShort;

  /// No description provided for @tableTransferNoAvailableTables.
  ///
  /// In vi, this message translates to:
  /// **'Hiện không có bàn trống phù hợp.'**
  String get tableTransferNoAvailableTables;

  /// No description provided for @tableTransferNoMatchingFilter.
  ///
  /// In vi, this message translates to:
  /// **'Không có kết quả phù hợp với bộ lọc.'**
  String get tableTransferNoMatchingFilter;

  /// No description provided for @tableTransferSelected.
  ///
  /// In vi, this message translates to:
  /// **'Đã chọn: {code} • {name}'**
  String tableTransferSelected(String code, String name);

  /// No description provided for @tableTransferReasonLabel.
  ///
  /// In vi, this message translates to:
  /// **'Lý do chuyển (không bắt buộc)'**
  String get tableTransferReasonLabel;

  /// No description provided for @tableTransferHistoryEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Phiên này chưa có lịch sử chuyển bàn.'**
  String get tableTransferHistoryEmpty;

  /// No description provided for @tableTransferActor.
  ///
  /// In vi, this message translates to:
  /// **'Người chuyển: {actor}'**
  String tableTransferActor(String actor);

  /// No description provided for @tableTransferReasonPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Lý do: {reason}'**
  String tableTransferReasonPrefix(String reason);

  /// No description provided for @tableNoViewPermission.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không có quyền xem bàn.'**
  String get tableNoViewPermission;

  /// No description provided for @tableTabTables.
  ///
  /// In vi, this message translates to:
  /// **'Bàn'**
  String get tableTabTables;

  /// No description provided for @tableTabAreas.
  ///
  /// In vi, this message translates to:
  /// **'Khu vực'**
  String get tableTabAreas;

  /// No description provided for @tableSearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm mã hoặc tên bàn'**
  String get tableSearchHint;

  /// No description provided for @tableFilterTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc bàn'**
  String get tableFilterTitle;

  /// No description provided for @tableServiceStatusLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tình trạng phục vụ'**
  String get tableServiceStatusLabel;

  /// No description provided for @tableStatusFilterLabel.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái bàn'**
  String get tableStatusFilterLabel;

  /// No description provided for @tableSortByLabel.
  ///
  /// In vi, this message translates to:
  /// **'Sắp xếp theo'**
  String get tableSortByLabel;

  /// No description provided for @tableSortDisplayOrder.
  ///
  /// In vi, this message translates to:
  /// **'Thứ tự'**
  String get tableSortDisplayOrder;

  /// No description provided for @tableSortCreatedAt.
  ///
  /// In vi, this message translates to:
  /// **'Ngày tạo'**
  String get tableSortCreatedAt;

  /// No description provided for @tableSortDirectionAsc.
  ///
  /// In vi, this message translates to:
  /// **'Tăng dần'**
  String get tableSortDirectionAsc;

  /// No description provided for @tableSortDirectionDesc.
  ///
  /// In vi, this message translates to:
  /// **'Giảm dần'**
  String get tableSortDirectionDesc;

  /// No description provided for @tableEmptyFilter.
  ///
  /// In vi, this message translates to:
  /// **'Không có bàn phù hợp bộ lọc.'**
  String get tableEmptyFilter;

  /// No description provided for @tableEmptySearch.
  ///
  /// In vi, this message translates to:
  /// **'Không có bàn khớp “{query}”.'**
  String tableEmptySearch(String query);

  /// No description provided for @tableEmptySearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Thử mã hoặc tên khác, hoặc xóa bộ lọc.'**
  String get tableEmptySearchHint;

  /// No description provided for @tableClearSearchAndFilter.
  ///
  /// In vi, this message translates to:
  /// **'Xóa tìm kiếm và bộ lọc'**
  String get tableClearSearchAndFilter;

  /// No description provided for @tableEmptyList.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có bàn nào.'**
  String get tableEmptyList;

  /// No description provided for @tableEmptyListHint.
  ///
  /// In vi, this message translates to:
  /// **'Thêm bàn để nhân viên chọn bàn khi gọi món và khách quét QR tại bàn.'**
  String get tableEmptyListHint;

  /// No description provided for @tableFooterAllShown.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị tất cả {count} bàn'**
  String tableFooterAllShown(int count);

  /// No description provided for @tableCardCapacity.
  ///
  /// In vi, this message translates to:
  /// **'Sức chứa {count} người'**
  String tableCardCapacity(int count);

  /// No description provided for @tableAreaFilterTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc khu vực'**
  String get tableAreaFilterTitle;

  /// No description provided for @tableAreaEmptyFilter.
  ///
  /// In vi, this message translates to:
  /// **'Không có khu vực phù hợp bộ lọc.'**
  String get tableAreaEmptyFilter;

  /// No description provided for @tableAreaEmptySearch.
  ///
  /// In vi, this message translates to:
  /// **'Không có khu vực khớp “{query}”.'**
  String tableAreaEmptySearch(String query);

  /// No description provided for @tableAreaEmptySearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Thử tên khác, hoặc xóa bộ lọc.'**
  String get tableAreaEmptySearchHint;

  /// No description provided for @tableAreaEmptyList.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có khu vực nào.'**
  String get tableAreaEmptyList;

  /// No description provided for @tableAreaEmptyListHint.
  ///
  /// In vi, this message translates to:
  /// **'Chia bàn theo tầng hoặc khu để dễ tìm.'**
  String get tableAreaEmptyListHint;

  /// No description provided for @tableAreaFooterAllShown.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị tất cả {count} khu vực'**
  String tableAreaFooterAllShown(int count);

  /// No description provided for @tableAreaDisplayOrderPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Thứ tự hiển thị: {order}'**
  String tableAreaDisplayOrderPrefix(int order);

  /// No description provided for @tableDetailShort.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết'**
  String get tableDetailShort;

  /// No description provided for @tableDisableAreaAction.
  ///
  /// In vi, this message translates to:
  /// **'Tắt khu vực'**
  String get tableDisableAreaAction;

  /// No description provided for @tableEnableAreaAction.
  ///
  /// In vi, this message translates to:
  /// **'Bật khu vực'**
  String get tableEnableAreaAction;

  /// No description provided for @tableDeleteShort.
  ///
  /// In vi, this message translates to:
  /// **'Xóa'**
  String get tableDeleteShort;

  /// No description provided for @kitchenErrAccessChanged.
  ///
  /// In vi, this message translates to:
  /// **'Phiên làm việc hoặc quyền bếp đã thay đổi.'**
  String get kitchenErrAccessChanged;

  /// No description provided for @kitchenErrBusy.
  ///
  /// In vi, this message translates to:
  /// **'Đơn đang có thao tác cần xử lý. Vui lòng hoàn tất hoặc kiểm tra lại.'**
  String get kitchenErrBusy;

  /// No description provided for @kitchenErrInvalidPage.
  ///
  /// In vi, this message translates to:
  /// **'Hàng đợi bếp trả về trang hoặc trạng thái không hợp lệ.'**
  String get kitchenErrInvalidPage;

  /// No description provided for @kitchenErrOrderNotReady.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vẫn còn món cần xử lý; hãy xem lại đơn.'**
  String get kitchenErrOrderNotReady;

  /// No description provided for @kitchenConfirmReadyOrderTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ready cả đơn?'**
  String get kitchenConfirmReadyOrderTitle;

  /// No description provided for @kitchenConfirmReadyItemTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận món đã xong?'**
  String get kitchenConfirmReadyItemTitle;

  /// No description provided for @kitchenConfirmReadyOrderBody.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả món chưa xong của đơn sẽ chuyển sang Đã xong cùng lúc.'**
  String get kitchenConfirmReadyOrderBody;

  /// No description provided for @kitchenConfirmReadyItemBody.
  ///
  /// In vi, this message translates to:
  /// **'{quantity} {unit} · {name}\nXác nhận hoàn thành toàn bộ số lượng của dòng này.'**
  String kitchenConfirmReadyItemBody(String quantity, String unit, String name);

  /// No description provided for @kitchenNotStartedSuffix.
  ///
  /// In vi, this message translates to:
  /// **' (chưa bắt đầu nấu)'**
  String get kitchenNotStartedSuffix;

  /// No description provided for @kitchenConfirmChangedNotice.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu hoặc quyền thao tác đã thay đổi. Hãy quay lại để kiểm tra.'**
  String get kitchenConfirmChangedNotice;

  /// No description provided for @kitchenConfirmReadyOrderAction.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận Ready cả đơn'**
  String get kitchenConfirmReadyOrderAction;

  /// No description provided for @kitchenConfirmReadyItemAction.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận đã xong'**
  String get kitchenConfirmReadyItemAction;

  /// No description provided for @kitchenStatusPending.
  ///
  /// In vi, this message translates to:
  /// **'Chờ nấu'**
  String get kitchenStatusPending;

  /// No description provided for @kitchenStatusCooking.
  ///
  /// In vi, this message translates to:
  /// **'Đang nấu'**
  String get kitchenStatusCooking;

  /// No description provided for @kitchenOrderedAt.
  ///
  /// In vi, this message translates to:
  /// **'· đặt {time}'**
  String kitchenOrderedAt(String time);

  /// No description provided for @kitchenReadyToServe.
  ///
  /// In vi, this message translates to:
  /// **'Sẵn sàng phục vụ'**
  String get kitchenReadyToServe;

  /// No description provided for @kitchenSending.
  ///
  /// In vi, this message translates to:
  /// **'Đang gửi…'**
  String get kitchenSending;

  /// No description provided for @kitchenStartCooking.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu nấu'**
  String get kitchenStartCooking;

  /// No description provided for @kitchenMarkDone.
  ///
  /// In vi, this message translates to:
  /// **'Đã xong'**
  String get kitchenMarkDone;

  /// No description provided for @kitchenProgressItems.
  ///
  /// In vi, this message translates to:
  /// **'{ready}/{total} món đã xong'**
  String kitchenProgressItems(int ready, int total);

  /// No description provided for @kitchenIncompleteSuffix.
  ///
  /// In vi, this message translates to:
  /// **' · Chưa đủ dữ liệu'**
  String get kitchenIncompleteSuffix;

  /// No description provided for @kitchenOrderServed.
  ///
  /// In vi, this message translates to:
  /// **'Đơn đã được phục vụ'**
  String get kitchenOrderServed;

  /// No description provided for @kitchenWaitingToServe.
  ///
  /// In vi, this message translates to:
  /// **'Chờ phục vụ'**
  String get kitchenWaitingToServe;

  /// No description provided for @kitchenReadyWholeOrder.
  ///
  /// In vi, this message translates to:
  /// **'Sẵn sàng cả đơn'**
  String get kitchenReadyWholeOrder;

  /// No description provided for @kitchenDelivered.
  ///
  /// In vi, this message translates to:
  /// **'Đã giao'**
  String get kitchenDelivered;

  /// No description provided for @kitchenServingHeader.
  ///
  /// In vi, this message translates to:
  /// **'Chờ phục vụ · {dishes} món, {orders} đơn'**
  String kitchenServingHeader(int dishes, int orders);

  /// No description provided for @kitchenWaitedPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Chờ {elapsed}'**
  String kitchenWaitedPrefix(String elapsed);

  /// No description provided for @kitchenSummaryTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tổng hợp món cần nấu'**
  String get kitchenSummaryTitle;

  /// No description provided for @kitchenSummaryEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không có món chờ nấu hoặc đang nấu.'**
  String get kitchenSummaryEmpty;

  /// No description provided for @kitchenToastOrderReady.
  ///
  /// In vi, this message translates to:
  /// **'Đơn {code} đã sẵn sàng.'**
  String kitchenToastOrderReady(String code);

  /// No description provided for @kitchenToastItemServed.
  ///
  /// In vi, this message translates to:
  /// **'Đã giao {name}.'**
  String kitchenToastItemServed(String name);

  /// No description provided for @kitchenToastItemUpdated.
  ///
  /// In vi, this message translates to:
  /// **'Đã cập nhật trạng thái món.'**
  String get kitchenToastItemUpdated;

  /// No description provided for @kitchenToastOrderServed.
  ///
  /// In vi, this message translates to:
  /// **'Đã giao món cho {where}.'**
  String kitchenToastOrderServed(String where);

  /// No description provided for @kitchenNoPermission.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có quyền xem màn hình bếp, hoặc gói đang dùng chưa có tính năng này. Liên hệ người quản lý để được hỗ trợ.'**
  String get kitchenNoPermission;

  /// No description provided for @kitchenNewItemsToast.
  ///
  /// In vi, this message translates to:
  /// **'Có {count} món mới vào bếp.'**
  String kitchenNewItemsToast(int count);

  /// No description provided for @kitchenFilterTodo.
  ///
  /// In vi, this message translates to:
  /// **'Cần làm'**
  String get kitchenFilterTodo;

  /// No description provided for @kitchenSearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm món, mã đơn, tên bàn…'**
  String get kitchenSearchHint;

  /// No description provided for @kitchenSearchTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tìm món, mã đơn, tên bàn'**
  String get kitchenSearchTooltip;

  /// No description provided for @kitchenCloseSearch.
  ///
  /// In vi, this message translates to:
  /// **'Đóng tìm kiếm'**
  String get kitchenCloseSearch;

  /// No description provided for @kitchenSoundStatus.
  ///
  /// In vi, this message translates to:
  /// **'Âm báo: {state}'**
  String kitchenSoundStatus(String state);

  /// No description provided for @kitchenOn.
  ///
  /// In vi, this message translates to:
  /// **'Bật'**
  String get kitchenOn;

  /// No description provided for @kitchenOff.
  ///
  /// In vi, this message translates to:
  /// **'Tắt'**
  String get kitchenOff;

  /// No description provided for @kitchenReloadQueueTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại hàng đợi'**
  String get kitchenReloadQueueTooltip;

  /// No description provided for @kitchenMuteTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tắt âm báo món mới'**
  String get kitchenMuteTooltip;

  /// No description provided for @kitchenUnmuteTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Bật âm báo món mới'**
  String get kitchenUnmuteTooltip;

  /// No description provided for @kitchenLoadingQueue.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải hàng đợi'**
  String get kitchenLoadingQueue;

  /// No description provided for @kitchenSyncing.
  ///
  /// In vi, this message translates to:
  /// **'Đang đồng bộ...'**
  String get kitchenSyncing;

  /// No description provided for @kitchenUpdatedAt.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật {time}'**
  String kitchenUpdatedAt(String time);

  /// No description provided for @kitchenLoadingFullQueue.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải đủ hàng đợi · {pages} trang đã tải'**
  String kitchenLoadingFullQueue(int pages);

  /// No description provided for @kitchenIncompleteNotice.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu chưa đầy đủ hoặc đã cũ. Tải lại trước khi thao tác cả đơn.'**
  String get kitchenIncompleteNotice;

  /// No description provided for @kitchenReload.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại'**
  String get kitchenReload;

  /// No description provided for @kitchenInconsistentNotice.
  ///
  /// In vi, this message translates to:
  /// **'Một số đơn đang thay đổi giữa các trang. Vui lòng tải lại để đối chiếu.'**
  String get kitchenInconsistentNotice;

  /// No description provided for @kitchenRetryLoad.
  ///
  /// In vi, this message translates to:
  /// **'Thử tải lại'**
  String get kitchenRetryLoad;

  /// No description provided for @kitchenOrderPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Đơn {code}'**
  String kitchenOrderPrefix(String code);

  /// No description provided for @kitchenUpdatingStatus.
  ///
  /// In vi, this message translates to:
  /// **'Đang cập nhật trạng thái…'**
  String get kitchenUpdatingStatus;

  /// No description provided for @kitchenUncertainNotice.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định kết quả. Cần kiểm tra lại đúng thao tác; tải hiện trạng không xác nhận lần gửi này.'**
  String get kitchenUncertainNotice;

  /// No description provided for @kitchenReviewNewData.
  ///
  /// In vi, this message translates to:
  /// **'Hãy xem lại dữ liệu mới.'**
  String get kitchenReviewNewData;

  /// No description provided for @kitchenRecheckExactAction.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra lại đúng thao tác'**
  String get kitchenRecheckExactAction;

  /// No description provided for @kitchenReviewedNewData.
  ///
  /// In vi, this message translates to:
  /// **'Đã xem dữ liệu mới'**
  String get kitchenReviewedNewData;

  /// No description provided for @kitchenEmptyBoard.
  ///
  /// In vi, this message translates to:
  /// **'Bếp đang trống. Chưa có món trong hàng đợi.'**
  String get kitchenEmptyBoard;

  /// No description provided for @kitchenEmptyTodo.
  ///
  /// In vi, this message translates to:
  /// **'Không còn món cần nấu.'**
  String get kitchenEmptyTodo;

  /// No description provided for @kitchenEmptySearch.
  ///
  /// In vi, this message translates to:
  /// **'Không thấy món khớp “{query}”.'**
  String kitchenEmptySearch(String query);

  /// No description provided for @kitchenEmptyFilter.
  ///
  /// In vi, this message translates to:
  /// **'Không có món phù hợp trong dữ liệu đã tải.'**
  String get kitchenEmptyFilter;

  /// No description provided for @kitchenElsewhereShortcut.
  ///
  /// In vi, this message translates to:
  /// **'{status} có {count} món · Xem'**
  String kitchenElsewhereShortcut(String status, int count);

  /// No description provided for @kitchenModeItems.
  ///
  /// In vi, this message translates to:
  /// **'Theo món'**
  String get kitchenModeItems;

  /// No description provided for @kitchenModeOrders.
  ///
  /// In vi, this message translates to:
  /// **'Theo đơn'**
  String get kitchenModeOrders;

  /// No description provided for @orderErrAccessChanged.
  ///
  /// In vi, this message translates to:
  /// **'Phiên làm việc hoặc quyền gọi món đã thay đổi.'**
  String get orderErrAccessChanged;

  /// No description provided for @orderErrBusy.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác đang được xử lý.'**
  String get orderErrBusy;

  /// No description provided for @orderErrValidation.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng kiểm tra thông tin đã nhập.'**
  String get orderErrValidation;

  /// No description provided for @orderErrNoLongerServing.
  ///
  /// In vi, this message translates to:
  /// **'Đơn đã kết thúc trên thiết bị khác. Các món đang chọn chưa được gửi; hãy kiểm tra hoặc bỏ giỏ gọi thêm.'**
  String get orderErrNoLongerServing;

  /// No description provided for @orderErrMaxNote.
  ///
  /// In vi, this message translates to:
  /// **'Tối đa 2000 ký tự.'**
  String get orderErrMaxNote;

  /// No description provided for @orderErrMaxLines.
  ///
  /// In vi, this message translates to:
  /// **'Tối đa 100 dòng món.'**
  String get orderErrMaxLines;

  /// No description provided for @orderErrConcurrentAppend.
  ///
  /// In vi, this message translates to:
  /// **'Đơn đã đổi so với lúc mở giỏ. Hãy tải lại, đối chiếu rồi xác nhận dùng dữ liệu mới.'**
  String get orderErrConcurrentAppend;

  /// No description provided for @orderErrTotalLimit.
  ///
  /// In vi, this message translates to:
  /// **'Tổng dự kiến vượt giới hạn tiền.'**
  String get orderErrTotalLimit;

  /// No description provided for @orderErrInvalidResponse.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu đơn không đúng yêu cầu. Hãy tải lại.'**
  String get orderErrInvalidResponse;

  /// No description provided for @orderErrConcurrentEdit.
  ///
  /// In vi, this message translates to:
  /// **'Đơn đã thay đổi so với bản đang sửa. Hãy kiểm tra dữ liệu mới và mở lại thao tác.'**
  String get orderErrConcurrentEdit;

  /// No description provided for @orderErrUnverifiedState.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác minh được trạng thái đơn. Hãy tải lại để kiểm tra.'**
  String get orderErrUnverifiedState;

  /// No description provided for @orderErrNoChanges.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có thay đổi.'**
  String get orderErrNoChanges;

  /// No description provided for @orderErrTableSubmitRequired.
  ///
  /// In vi, this message translates to:
  /// **'Gửi từ bàn phải dùng SUBMIT.'**
  String get orderErrTableSubmitRequired;

  /// No description provided for @orderErrInvalidFilter.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc không hợp lệ.'**
  String get orderErrInvalidFilter;

  /// No description provided for @orderErrMaxSearch.
  ///
  /// In vi, this message translates to:
  /// **'Tìm kiếm tối đa 100 ký tự.'**
  String get orderErrMaxSearch;

  /// No description provided for @orderErrInvalidTableResponse.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu bàn không đúng yêu cầu.'**
  String get orderErrInvalidTableResponse;

  /// No description provided for @orderErrInconsistentTableSession.
  ///
  /// In vi, this message translates to:
  /// **'Bàn và phiên chưa đồng bộ. Hãy tải lại.'**
  String get orderErrInconsistentTableSession;

  /// No description provided for @orderErrViewRequiredForOccupiedTable.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có quyền xem đơn hàng nên không kiểm tra được đơn của bàn đang sử dụng.'**
  String get orderErrViewRequiredForOccupiedTable;

  /// No description provided for @orderErrTableOrderNotAllowed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đủ quyền gửi đơn/mở phiên, quyền chọn món hoặc bàn không còn khả dụng.'**
  String get orderErrTableOrderNotAllowed;

  /// No description provided for @orderErrTableSessionNotOpen.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bàn không còn khả dụng. Hãy chọn lại bàn.'**
  String get orderErrTableSessionNotOpen;

  /// No description provided for @orderErrViewRequiredVerify.
  ///
  /// In vi, this message translates to:
  /// **'Đã ghi nhận kết quả. Cần quyền xem đơn để xác minh trạng thái mới.'**
  String get orderErrViewRequiredVerify;

  /// No description provided for @orderErrPaymentRecheck.
  ///
  /// In vi, this message translates to:
  /// **'Đã tải lại đơn. Cần kiểm tra lại đúng yêu cầu thanh toán ban đầu để xác nhận kết quả.'**
  String get orderErrPaymentRecheck;

  /// No description provided for @orderErrPaymentUnverified.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác minh được thanh toán trên đơn. Hãy kiểm tra lại; không tạo lần thanh toán mới.'**
  String get orderErrPaymentUnverified;

  /// No description provided for @orderErrConcurrentSettlement.
  ///
  /// In vi, this message translates to:
  /// **'Đơn đã thay đổi. Hãy tải lại, đối chiếu rồi mở lại thao tác với dữ liệu mới.'**
  String get orderErrConcurrentSettlement;

  /// No description provided for @orderErrSettlementUnverified.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác minh được kết quả thao tác. Hãy kiểm tra lại đơn trước khi tiếp tục.'**
  String get orderErrSettlementUnverified;

  /// No description provided for @orderReloadToVerify.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại để xác minh'**
  String get orderReloadToVerify;

  /// No description provided for @orderViewShortageDishes.
  ///
  /// In vi, this message translates to:
  /// **'Xem {count} món thiếu nguyên liệu'**
  String orderViewShortageDishes(int count);

  /// No description provided for @orderOpenWarehouseManagement.
  ///
  /// In vi, this message translates to:
  /// **'Mở quản lý kho'**
  String get orderOpenWarehouseManagement;

  /// No description provided for @orderQuantityAndNoteTitle.
  ///
  /// In vi, this message translates to:
  /// **'Số lượng và ghi chú'**
  String get orderQuantityAndNoteTitle;

  /// No description provided for @orderQuantityLabel.
  ///
  /// In vi, this message translates to:
  /// **'Số lượng'**
  String get orderQuantityLabel;

  /// No description provided for @orderItemNoteLabel.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú món'**
  String get orderItemNoteLabel;

  /// No description provided for @orderDiscardChanges.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ thay đổi'**
  String get orderDiscardChanges;

  /// No description provided for @orderApply.
  ///
  /// In vi, this message translates to:
  /// **'Áp dụng'**
  String get orderApply;

  /// No description provided for @orderCartSemanticsCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} món trong giỏ'**
  String orderCartSemanticsCount(int count);

  /// No description provided for @orderRemovedItem.
  ///
  /// In vi, this message translates to:
  /// **'Đã bỏ {name}'**
  String orderRemovedItem(String name);

  /// No description provided for @orderUndo.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn tác'**
  String get orderUndo;

  /// No description provided for @orderExitSettlementTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cần kiểm tra thanh toán hoặc hoàn tất đơn'**
  String get orderExitSettlementTitle;

  /// No description provided for @orderExitSettlementAwaitingRefresh.
  ///
  /// In vi, this message translates to:
  /// **'Đã ghi nhận tiền. Hãy tải lại đơn để xác minh trạng thái trước khi rời màn hình.'**
  String get orderExitSettlementAwaitingRefresh;

  /// No description provided for @orderExitSettlementUnknown.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác đang xử lý hoặc chưa xác định kết quả. Hãy mở lại phần thanh toán để kiểm tra đúng yêu cầu ban đầu.'**
  String get orderExitSettlementUnknown;

  /// No description provided for @orderExitBackToCheck.
  ///
  /// In vi, this message translates to:
  /// **'Quay lại kiểm tra'**
  String get orderExitBackToCheck;

  /// No description provided for @orderExitTransferTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định kết quả chuyển bàn'**
  String get orderExitTransferTitle;

  /// No description provided for @orderExitTransferBody.
  ///
  /// In vi, this message translates to:
  /// **'Hãy mở lại chuyển bàn và thử lại đúng yêu cầu ban đầu trước khi rời màn hình.'**
  String get orderExitTransferBody;

  /// No description provided for @orderExitAppendTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định kết quả gọi thêm'**
  String get orderExitAppendTitle;

  /// No description provided for @orderExitAppendBody.
  ///
  /// In vi, this message translates to:
  /// **'Hãy kiểm tra lại bằng yêu cầu gọi thêm ban đầu trước khi rời luồng. GET hiện trạng không xác nhận lần gửi này.'**
  String get orderExitAppendBody;

  /// No description provided for @orderExitCreateTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định kết quả tạo'**
  String get orderExitCreateTitle;

  /// No description provided for @orderExitCreateBody.
  ///
  /// In vi, this message translates to:
  /// **'Hãy chờ hoặc kiểm tra lại bằng yêu cầu ban đầu trước khi rời luồng.'**
  String get orderExitCreateBody;

  /// No description provided for @orderExitDiscardCartTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ giỏ đang nhập?'**
  String get orderExitDiscardCartTitle;

  /// No description provided for @orderExitDiscardCartBody.
  ///
  /// In vi, this message translates to:
  /// **'Giỏ món chưa lưu sẽ bị bỏ.'**
  String get orderExitDiscardCartBody;

  /// No description provided for @orderExitKeepCart.
  ///
  /// In vi, this message translates to:
  /// **'Giữ giỏ'**
  String get orderExitKeepCart;

  /// No description provided for @orderExitDiscardCart.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ giỏ'**
  String get orderExitDiscardCart;

  /// No description provided for @orderMenuNoPermission.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có quyền xem thực đơn nên chưa chọn được món. Liên hệ người quản lý để được cấp quyền.'**
  String get orderMenuNoPermission;

  /// No description provided for @orderMenuGroupAll.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả'**
  String get orderMenuGroupAll;

  /// No description provided for @orderMenuGroupSelected.
  ///
  /// In vi, this message translates to:
  /// **'đang chọn'**
  String get orderMenuGroupSelected;

  /// No description provided for @orderMenuSearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm món…'**
  String get orderMenuSearchHint;

  /// No description provided for @orderMenuSearchCountHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm trong {count} món…'**
  String orderMenuSearchCountHint(int count);

  /// No description provided for @orderMenuMoreGroups.
  ///
  /// In vi, this message translates to:
  /// **'Thêm nhóm'**
  String get orderMenuMoreGroups;

  /// No description provided for @orderMenuSearchEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không có món “{query}”'**
  String orderMenuSearchEmpty(String query);

  /// No description provided for @orderMenuSearchEmptyHint.
  ///
  /// In vi, this message translates to:
  /// **'Trong nhóm “{group}”. Thử tên khác hoặc xoá tìm kiếm.'**
  String orderMenuSearchEmptyHint(String group);

  /// No description provided for @orderMenuClearSearch.
  ///
  /// In vi, this message translates to:
  /// **'Xoá tìm kiếm'**
  String get orderMenuClearSearch;

  /// No description provided for @orderMenuEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không có món phù hợp.'**
  String get orderMenuEmpty;

  /// No description provided for @orderMenuShowingAll.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị tất cả {count} món'**
  String orderMenuShowingAll(int count);

  /// No description provided for @orderItemStatusOutOfStock.
  ///
  /// In vi, this message translates to:
  /// **'Hết hàng'**
  String get orderItemStatusOutOfStock;

  /// No description provided for @orderItemStatusInactive.
  ///
  /// In vi, this message translates to:
  /// **'Ngừng bán'**
  String get orderItemStatusInactive;

  /// No description provided for @orderItemStatusAvailable.
  ///
  /// In vi, this message translates to:
  /// **'Còn món'**
  String get orderItemStatusAvailable;

  /// No description provided for @orderItemStatusUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'Chưa thể bán'**
  String get orderItemStatusUnavailable;

  /// No description provided for @orderItemStatusLowStock.
  ///
  /// In vi, this message translates to:
  /// **'Sắp hết'**
  String get orderItemStatusLowStock;

  /// No description provided for @orderItemMultipleNotes.
  ///
  /// In vi, this message translates to:
  /// **'Nhiều ghi chú'**
  String get orderItemMultipleNotes;

  /// No description provided for @orderItemAddTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Thêm {name}'**
  String orderItemAddTooltip(String name);

  /// No description provided for @orderItemRemoveTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Bớt {name}'**
  String orderItemRemoveTooltip(String name);

  /// No description provided for @orderSheetInCart.
  ///
  /// In vi, this message translates to:
  /// **'Đang có trong giỏ'**
  String get orderSheetInCart;

  /// No description provided for @orderSheetAddNewPortion.
  ///
  /// In vi, this message translates to:
  /// **'Thêm phần mới'**
  String get orderSheetAddNewPortion;

  /// No description provided for @orderSheetNoteOptionalLabel.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú món (không bắt buộc)'**
  String get orderSheetNoteOptionalLabel;

  /// No description provided for @orderSheetNoteHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: ít cay, không hành'**
  String get orderSheetNoteHint;

  /// No description provided for @orderSheetCannotSell.
  ///
  /// In vi, this message translates to:
  /// **'Món này hiện chưa bán được nên chưa thêm vào giỏ.'**
  String get orderSheetCannotSell;

  /// No description provided for @orderSheetAddToCart.
  ///
  /// In vi, this message translates to:
  /// **'Thêm vào giỏ · {amount}'**
  String orderSheetAddToCart(String amount);

  /// No description provided for @orderNoNote.
  ///
  /// In vi, this message translates to:
  /// **'Không ghi chú'**
  String get orderNoNote;

  /// No description provided for @orderStepMinus.
  ///
  /// In vi, this message translates to:
  /// **'Bớt'**
  String get orderStepMinus;

  /// No description provided for @orderStepPlus.
  ///
  /// In vi, this message translates to:
  /// **'Thêm'**
  String get orderStepPlus;

  /// No description provided for @orderViewIngredients.
  ///
  /// In vi, this message translates to:
  /// **'Xem nguyên liệu'**
  String get orderViewIngredients;

  /// No description provided for @orderViewItemStock.
  ///
  /// In vi, this message translates to:
  /// **'Xem kho của món'**
  String get orderViewItemStock;

  /// No description provided for @orderTabRecipe.
  ///
  /// In vi, this message translates to:
  /// **'Công thức'**
  String get orderTabRecipe;

  /// No description provided for @orderTabStock.
  ///
  /// In vi, this message translates to:
  /// **'Kho'**
  String get orderTabStock;

  /// No description provided for @orderIngredientStale.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu lần tải trước. Đơn hoặc tồn kho đã thay đổi; hãy làm mới để đối chiếu.'**
  String get orderIngredientStale;

  /// No description provided for @orderIngredientDirectOnly.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ món trừ tồn trực tiếp mới xem được khi không có quyền công thức.'**
  String get orderIngredientDirectOnly;

  /// No description provided for @orderRecipeVersion.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản {version}'**
  String orderRecipeVersion(int version);

  /// No description provided for @orderCapturedAt.
  ///
  /// In vi, this message translates to:
  /// **'Lúc {time}'**
  String orderCapturedAt(String time);

  /// No description provided for @orderRecipeSnapshotImmutable.
  ///
  /// In vi, this message translates to:
  /// **'Sửa công thức sau đó không làm đổi dữ liệu này.'**
  String get orderRecipeSnapshotImmutable;

  /// No description provided for @orderRecipeCheckStockTab.
  ///
  /// In vi, this message translates to:
  /// **'Nếu món trừ kho trực tiếp, xem ở mục Kho.'**
  String get orderRecipeCheckStockTab;

  /// No description provided for @orderCostSource.
  ///
  /// In vi, this message translates to:
  /// **'Nguồn giá vốn: {source}'**
  String orderCostSource(String source);

  /// No description provided for @orderNeededFor.
  ///
  /// In vi, this message translates to:
  /// **'Cần cho {quantity} {unit}'**
  String orderNeededFor(String quantity, String unit);

  /// No description provided for @orderRecipeNorm.
  ///
  /// In vi, this message translates to:
  /// **'Định mức {quantity} {unit} / {yieldText}'**
  String orderRecipeNorm(String quantity, String unit, String yieldText);

  /// No description provided for @orderWastePercent.
  ///
  /// In vi, this message translates to:
  /// **'hao hụt {percent}%'**
  String orderWastePercent(String percent);

  /// No description provided for @orderDirectStockDesc.
  ///
  /// In vi, this message translates to:
  /// **'Món trừ tồn trực tiếp, không dùng công thức.'**
  String get orderDirectStockDesc;

  /// No description provided for @orderAllocReserved.
  ///
  /// In vi, this message translates to:
  /// **'Đã giữ chỗ, chưa trừ tồn kho.'**
  String get orderAllocReserved;

  /// No description provided for @orderAllocConsumed.
  ///
  /// In vi, this message translates to:
  /// **'Đã trừ tồn kho.'**
  String get orderAllocConsumed;

  /// No description provided for @orderAllocReleased.
  ///
  /// In vi, this message translates to:
  /// **'Đã trả lại phần giữ chỗ.'**
  String get orderAllocReleased;

  /// No description provided for @orderAllocNotSubmitted.
  ///
  /// In vi, this message translates to:
  /// **'Món chưa gửi bếp.'**
  String get orderAllocNotSubmitted;

  /// No description provided for @orderAllocReservedAt.
  ///
  /// In vi, this message translates to:
  /// **'Giữ lúc {time}'**
  String orderAllocReservedAt(String time);

  /// No description provided for @orderAllocConsumedAt.
  ///
  /// In vi, this message translates to:
  /// **'Trừ kho lúc {time}'**
  String orderAllocConsumedAt(String time);

  /// No description provided for @orderAllocReleasedAt.
  ///
  /// In vi, this message translates to:
  /// **'Trả lại lúc {time}'**
  String orderAllocReleasedAt(String time);

  /// No description provided for @orderWarehousePrefix.
  ///
  /// In vi, this message translates to:
  /// **'Kho: {id}'**
  String orderWarehousePrefix(String id);

  /// No description provided for @orderAllocCommittedQty.
  ///
  /// In vi, this message translates to:
  /// **'Số lượng đã chốt'**
  String get orderAllocCommittedQty;

  /// No description provided for @orderViewConsumptionHistory.
  ///
  /// In vi, this message translates to:
  /// **'Xem giao dịch tiêu thụ'**
  String get orderViewConsumptionHistory;

  /// No description provided for @orderUntrackedInventory.
  ///
  /// In vi, this message translates to:
  /// **'Không theo dõi tồn'**
  String get orderUntrackedInventory;

  /// No description provided for @orderNotePrefix.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú: {note}'**
  String orderNotePrefix(String note);

  /// No description provided for @orderLineConfirmOrderFirst.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận đơn trước khi chuyển trạng thái món.'**
  String get orderLineConfirmOrderFirst;

  /// No description provided for @orderLineCookingNoCancel.
  ///
  /// In vi, this message translates to:
  /// **'Món đang chế biến không thể hủy.'**
  String get orderLineCookingNoCancel;

  /// No description provided for @orderLinePaidNoCancel.
  ///
  /// In vi, this message translates to:
  /// **'Đơn đã có thanh toán nên không thể hủy món.'**
  String get orderLinePaidNoCancel;

  /// No description provided for @orderLineOrderChanged.
  ///
  /// In vi, this message translates to:
  /// **'Đơn đã thay đổi. Đóng và mở lại món để xem trạng thái mới.'**
  String get orderLineOrderChanged;

  /// No description provided for @orderLineNoPermission.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có quyền thực hiện bước tiếp theo hoặc tính năng chưa khả dụng.'**
  String get orderLineNoPermission;

  /// No description provided for @orderCancelItem.
  ///
  /// In vi, this message translates to:
  /// **'Hủy món'**
  String get orderCancelItem;

  /// No description provided for @orderFormDiscardTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ bản đang nhập?'**
  String get orderFormDiscardTitle;

  /// No description provided for @orderFormDiscardBody.
  ///
  /// In vi, this message translates to:
  /// **'Các thay đổi trong hộp thoại chưa được lưu sẽ bị bỏ.'**
  String get orderFormDiscardBody;

  /// No description provided for @orderFormMetadataTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin đơn'**
  String get orderFormMetadataTitle;

  /// No description provided for @orderFormLineTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sửa dòng món'**
  String get orderFormLineTitle;

  /// No description provided for @orderFormCancelTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hủy đơn'**
  String get orderFormCancelTitle;

  /// No description provided for @orderFormCancelLineTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hủy dòng món'**
  String get orderFormCancelLineTitle;

  /// No description provided for @orderFormConfirmTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận đơn'**
  String get orderFormConfirmTitle;

  /// No description provided for @orderFormVerificationNotice.
  ///
  /// In vi, this message translates to:
  /// **'Kết quả đã thay đổi hoặc chưa xác định. Bản đang nhập được giữ. Đóng hộp thoại rồi tải lại đơn để đối chiếu; không tự gửi lại.'**
  String get orderFormVerificationNotice;

  /// No description provided for @orderCustomerNameLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tên khách'**
  String get orderCustomerNameLabel;

  /// No description provided for @orderPhoneLabel.
  ///
  /// In vi, this message translates to:
  /// **'Số điện thoại'**
  String get orderPhoneLabel;

  /// No description provided for @orderGuestCountLabel.
  ///
  /// In vi, this message translates to:
  /// **'Số khách'**
  String get orderGuestCountLabel;

  /// No description provided for @orderGuestCountRangeError.
  ///
  /// In vi, this message translates to:
  /// **'Nhập số từ 1 đến 32767'**
  String get orderGuestCountRangeError;

  /// No description provided for @orderOrderNoteLabel.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú đơn'**
  String get orderOrderNoteLabel;

  /// No description provided for @orderCancelReasonLabel.
  ///
  /// In vi, this message translates to:
  /// **'Lý do hủy'**
  String get orderCancelReasonLabel;

  /// No description provided for @orderFormConfirmNotice.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận khóa sửa thông tin và món đã lưu. Bạn vẫn có thể gọi thêm vào đơn này; hủy món sau xác nhận cần ORDER_CANCEL. Chưa gửi bếp hoặc thanh toán.'**
  String get orderFormConfirmNotice;

  /// No description provided for @orderProcessingEllipsis.
  ///
  /// In vi, this message translates to:
  /// **'Đang xử lý...'**
  String get orderProcessingEllipsis;

  /// No description provided for @orderProcessingUnicode.
  ///
  /// In vi, this message translates to:
  /// **'Đang xử lý…'**
  String get orderProcessingUnicode;

  /// No description provided for @orderCheckCompletion.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra hoàn tất'**
  String get orderCheckCompletion;

  /// No description provided for @orderPaymentRecordedReload.
  ///
  /// In vi, this message translates to:
  /// **'Đã thu tiền · tải lại'**
  String get orderPaymentRecordedReload;

  /// No description provided for @orderCheckPayment.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra thanh toán'**
  String get orderCheckPayment;

  /// No description provided for @orderCompletedBadge.
  ///
  /// In vi, this message translates to:
  /// **'Đã hoàn tất'**
  String get orderCompletedBadge;

  /// No description provided for @orderCompleteOrder.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn tất đơn'**
  String get orderCompleteOrder;

  /// No description provided for @orderNoCompletePermission.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không có quyền hoàn tất đơn.'**
  String get orderNoCompletePermission;

  /// No description provided for @orderNeedServePermission.
  ///
  /// In vi, this message translates to:
  /// **'Cần quyền xác nhận phục vụ tất cả món trước khi hoàn tất.'**
  String get orderNeedServePermission;

  /// No description provided for @orderPaidMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Số tiền đã trả chưa khớp tổng đơn. Hãy tải lại để đối chiếu.'**
  String get orderPaidMismatch;

  /// No description provided for @orderPayBill.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán hóa đơn'**
  String get orderPayBill;

  /// No description provided for @orderConfirmBeforePay.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận đơn trước khi thanh toán.'**
  String get orderConfirmBeforePay;

  /// No description provided for @orderInvalidTotalToPay.
  ///
  /// In vi, this message translates to:
  /// **'Đơn chưa có số tiền hợp lệ để thanh toán.'**
  String get orderInvalidTotalToPay;

  /// No description provided for @orderReloadToReconcile.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại đơn để đối chiếu'**
  String get orderReloadToReconcile;

  /// No description provided for @orderRecheckPayment.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra lại lần thanh toán'**
  String get orderRecheckPayment;

  /// No description provided for @orderReconciledReopenPay.
  ///
  /// In vi, this message translates to:
  /// **'Đã đối chiếu · mở lại thanh toán'**
  String get orderReconciledReopenPay;

  /// No description provided for @orderReceivedAmount.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận {amount}'**
  String orderReceivedAmount(String amount);

  /// No description provided for @orderPaymentTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán'**
  String get orderPaymentTitle;

  /// No description provided for @orderPaymentMethodSection.
  ///
  /// In vi, this message translates to:
  /// **'Phương thức thanh toán'**
  String get orderPaymentMethodSection;

  /// No description provided for @orderCashGivenLabel.
  ///
  /// In vi, this message translates to:
  /// **'Khách đưa'**
  String get orderCashGivenLabel;

  /// No description provided for @orderCashGivenHelper.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ trống nếu khách đưa đúng số tiền.'**
  String get orderCashGivenHelper;

  /// No description provided for @orderCashExact.
  ///
  /// In vi, this message translates to:
  /// **'Đủ tiền'**
  String get orderCashExact;

  /// No description provided for @orderTransferRefLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mã tham chiếu chuyển khoản'**
  String get orderTransferRefLabel;

  /// No description provided for @orderTransferRefPrefilledHelper.
  ///
  /// In vi, this message translates to:
  /// **'Đã điền sẵn nội dung chuyển khoản. Có thể thay bằng mã giao dịch ngân hàng.'**
  String get orderTransferRefPrefilledHelper;

  /// No description provided for @orderTransferRefHelper.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mã giao dịch đã đối soát từ ngân hàng.'**
  String get orderTransferRefHelper;

  /// No description provided for @orderTransferRefRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập mã tham chiếu đã đối soát.'**
  String get orderTransferRefRequired;

  /// No description provided for @orderPaymentUnknownNote.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định kết quả thanh toán. Không thu tiền lần nữa. Kiểm tra lại hoặc gửi lại đúng yêu cầu ban đầu.'**
  String get orderPaymentUnknownNote;

  /// No description provided for @orderPaymentAwaitingRefreshNote.
  ///
  /// In vi, this message translates to:
  /// **'Đã ghi nhận thanh toán. Chưa tải được trạng thái mới của đơn; hãy tải lại, không thanh toán lại.'**
  String get orderPaymentAwaitingRefreshNote;

  /// No description provided for @orderReceiptPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Phiếu thu: {code}'**
  String orderReceiptPrefix(String code);

  /// No description provided for @orderPaymentNeedsReviewNote.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu hoặc trạng thái đơn đã thay đổi. Tải lại và đối chiếu trước khi mở một lần thanh toán mới.'**
  String get orderPaymentNeedsReviewNote;

  /// No description provided for @orderPaymentChangedNote.
  ///
  /// In vi, this message translates to:
  /// **'Đơn đã thay đổi từ lúc mở thanh toán. Đóng và mở lại để kiểm tra số tiền, trạng thái và phiên bản mới.'**
  String get orderPaymentChangedNote;

  /// No description provided for @orderRecheckCompletion.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra lại hoàn tất'**
  String get orderRecheckCompletion;

  /// No description provided for @orderReconciledClose.
  ///
  /// In vi, this message translates to:
  /// **'Đã đối chiếu · đóng'**
  String get orderReconciledClose;

  /// No description provided for @orderConfirmCompletion.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận hoàn tất'**
  String get orderConfirmCompletion;

  /// No description provided for @orderCompleteUnservedNote.
  ///
  /// In vi, this message translates to:
  /// **'Bạn xác nhận đã phục vụ thực tế tất cả món chưa hủy? Sau khi xác nhận, các món sẽ được đánh dấu Đã phục vụ trước khi hoàn tất đơn.'**
  String get orderCompleteUnservedNote;

  /// No description provided for @orderCompleteDineInPrompt.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận đã thanh toán đủ và phục vụ hết các món. Hoàn tất đơn sẽ đồng thời giải phóng bàn của phiên này.'**
  String get orderCompleteDineInPrompt;

  /// No description provided for @orderCompleteTakeawayPrompt.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận đã thanh toán đủ và phục vụ hết các món để hoàn tất đơn.'**
  String get orderCompleteTakeawayPrompt;

  /// No description provided for @orderServingUnknownNote.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định kết quả đánh dấu phục vụ. Tải lại đơn để đối chiếu trước khi tiếp tục.'**
  String get orderServingUnknownNote;

  /// No description provided for @orderCompleteUnknownNote.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định kết quả hoàn tất. Tải lại đơn để kiểm tra.'**
  String get orderCompleteUnknownNote;

  /// No description provided for @orderServedBeforeCompleteNote.
  ///
  /// In vi, this message translates to:
  /// **'Các món đã được đánh dấu phục vụ. Nếu hoàn tất chưa thành công, kết quả phục vụ vẫn được giữ; hãy đối chiếu trước khi hoàn tất lại.'**
  String get orderServedBeforeCompleteNote;

  /// No description provided for @orderCompleteChangedNote.
  ///
  /// In vi, this message translates to:
  /// **'Đơn đã thay đổi. Đóng và mở lại sau khi đối chiếu dữ liệu mới.'**
  String get orderCompleteChangedNote;

  /// No description provided for @orderCompleteNeedsReviewNote.
  ///
  /// In vi, this message translates to:
  /// **'Hãy tải lại và kiểm tra trạng thái đơn trước khi thử lại.'**
  String get orderCompleteNeedsReviewNote;

  /// No description provided for @orderCashShort.
  ///
  /// In vi, this message translates to:
  /// **'Còn thiếu: {amount}'**
  String orderCashShort(String amount);

  /// No description provided for @orderCashChange.
  ///
  /// In vi, this message translates to:
  /// **'Tiền thừa trả khách: {amount}'**
  String orderCashChange(String amount);

  /// No description provided for @orderCodeChip.
  ///
  /// In vi, this message translates to:
  /// **'Đơn {code}'**
  String orderCodeChip(String code);

  /// No description provided for @orderAmountDueLabel.
  ///
  /// In vi, this message translates to:
  /// **'Cần thu'**
  String get orderAmountDueLabel;

  /// No description provided for @orderAmountDueHint.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ xác nhận sau khi đã nhận đủ tiền của khách.'**
  String get orderAmountDueHint;

  /// No description provided for @orderQrLoadError.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được mã QR chuyển khoản.'**
  String get orderQrLoadError;

  /// No description provided for @orderQrNotConfigured.
  ///
  /// In vi, this message translates to:
  /// **'Nhà hàng chưa cài tài khoản nhận chuyển khoản nên chưa có mã QR. Vẫn nhận chuyển khoản và ghi mã tham chiếu như bình thường.'**
  String get orderQrNotConfigured;

  /// No description provided for @orderQrGenerating.
  ///
  /// In vi, this message translates to:
  /// **'Đang tạo mã QR chuyển khoản…'**
  String get orderQrGenerating;

  /// No description provided for @orderQrBankLabel.
  ///
  /// In vi, this message translates to:
  /// **'Ngân hàng'**
  String get orderQrBankLabel;

  /// No description provided for @orderQrAccountNumberLabel.
  ///
  /// In vi, this message translates to:
  /// **'Số tài khoản'**
  String get orderQrAccountNumberLabel;

  /// No description provided for @orderQrAccountNameLabel.
  ///
  /// In vi, this message translates to:
  /// **'Chủ tài khoản'**
  String get orderQrAccountNameLabel;

  /// No description provided for @orderQrAmountLabel.
  ///
  /// In vi, this message translates to:
  /// **'Số tiền'**
  String get orderQrAmountLabel;

  /// No description provided for @orderQrContentLabel.
  ///
  /// In vi, this message translates to:
  /// **'Nội dung'**
  String get orderQrContentLabel;

  /// No description provided for @orderQrZoomSemantics.
  ///
  /// In vi, this message translates to:
  /// **'Phóng to mã QR cho khách quét'**
  String get orderQrZoomSemantics;

  /// No description provided for @orderQrZoomHint.
  ///
  /// In vi, this message translates to:
  /// **'Chạm vào mã để phóng to cho khách quét.'**
  String get orderQrZoomHint;

  /// No description provided for @orderQrAmountMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Số tiền trong mã QR khác số cần thu. Hãy tải lại đơn trước khi cho khách quét.'**
  String get orderQrAmountMismatch;

  /// No description provided for @orderQrSemanticLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mã VietQR chuyển khoản'**
  String get orderQrSemanticLabel;

  /// No description provided for @orderQrCopied.
  ///
  /// In vi, this message translates to:
  /// **'Đã sao chép {label}.'**
  String orderQrCopied(String label);

  /// No description provided for @orderQrCopyTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Sao chép {label}'**
  String orderQrCopyTooltip(String label);

  /// No description provided for @orderQrContentPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Nội dung: {content}'**
  String orderQrContentPrefix(String content);

  /// No description provided for @orderShortageTitle.
  ///
  /// In vi, this message translates to:
  /// **'Không đủ nguyên liệu'**
  String get orderShortageTitle;

  /// No description provided for @orderShortageSingle.
  ///
  /// In vi, this message translates to:
  /// **'Kho không đủ nguyên liệu cho món dưới đây.'**
  String get orderShortageSingle;

  /// No description provided for @orderShortageMultiple.
  ///
  /// In vi, this message translates to:
  /// **'Kho không đủ nguyên liệu cho {count} món dưới đây.'**
  String orderShortageMultiple(int count);

  /// No description provided for @orderShortageNothingSent.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có gì được gửi đi, các món đã chọn vẫn còn nguyên.'**
  String get orderShortageNothingSent;

  /// No description provided for @orderShortageGotIt.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiểu'**
  String get orderShortageGotIt;

  /// No description provided for @orderShortageEditCart.
  ///
  /// In vi, this message translates to:
  /// **'Sửa giỏ hàng'**
  String get orderShortageEditCart;

  /// No description provided for @orderShortageReduceChip.
  ///
  /// In vi, this message translates to:
  /// **'Bớt {amount}'**
  String orderShortageReduceChip(String amount);

  /// No description provided for @orderShortageSoldOutChip.
  ///
  /// In vi, this message translates to:
  /// **'Hết'**
  String get orderShortageSoldOutChip;

  /// No description provided for @orderShortageInsufficientChip.
  ///
  /// In vi, this message translates to:
  /// **'Không đủ'**
  String get orderShortageInsufficientChip;

  /// No description provided for @orderShortageOrdered.
  ///
  /// In vi, this message translates to:
  /// **'Đã gọi {amount}'**
  String orderShortageOrdered(String amount);

  /// No description provided for @orderShortageCanMake.
  ///
  /// In vi, this message translates to:
  /// **'{ordered} · làm được tối đa {amount}'**
  String orderShortageCanMake(String ordered, String amount);

  /// No description provided for @orderShortageOutOfStockSummary.
  ///
  /// In vi, this message translates to:
  /// **'{ordered} · kho đã hết nguyên liệu'**
  String orderShortageOutOfStockSummary(String ordered);

  /// No description provided for @orderShortageInsufficientSummary.
  ///
  /// In vi, this message translates to:
  /// **'{ordered} · kho không đủ'**
  String orderShortageInsufficientSummary(String ordered);

  /// No description provided for @orderShortageRemoveDishHint.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ món này khỏi đơn.'**
  String get orderShortageRemoveDishHint;

  /// No description provided for @orderShortageReduceAnyHint.
  ///
  /// In vi, this message translates to:
  /// **'Bớt ở phần nào cũng được.'**
  String get orderShortageReduceAnyHint;

  /// No description provided for @orderShortageSharedWithHint.
  ///
  /// In vi, this message translates to:
  /// **'Dùng chung nguyên liệu với {dishes}; bớt món đó cũng được.'**
  String orderShortageSharedWithHint(String dishes);

  /// No description provided for @orderShortageMayShareHint.
  ///
  /// In vi, this message translates to:
  /// **'Có thể dùng chung nguyên liệu với món khác trong đơn; bớt món đó cũng được.'**
  String get orderShortageMayShareHint;

  /// No description provided for @orderShortagePortionIndex.
  ///
  /// In vi, this message translates to:
  /// **'Phần {index}'**
  String orderShortagePortionIndex(int index);

  /// No description provided for @orderShortageMissingIngredient.
  ///
  /// In vi, this message translates to:
  /// **'Thiếu {name}'**
  String orderShortageMissingIngredient(String name);

  /// No description provided for @orderShortageIngredientDetail.
  ///
  /// In vi, this message translates to:
  /// **': còn {available} · cả đơn cần {required}'**
  String orderShortageIngredientDetail(String available, String required);

  /// No description provided for @orderTakeawayStageWaiting.
  ///
  /// In vi, this message translates to:
  /// **'Chờ xác nhận'**
  String get orderTakeawayStageWaiting;

  /// No description provided for @orderTakeawayStageCooking.
  ///
  /// In vi, this message translates to:
  /// **'Đang làm'**
  String get orderTakeawayStageCooking;

  /// No description provided for @orderTakeawayStageHandover.
  ///
  /// In vi, this message translates to:
  /// **'Chờ giao / thanh toán'**
  String get orderTakeawayStageHandover;

  /// No description provided for @orderTakeawayActionConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận'**
  String get orderTakeawayActionConfirm;

  /// No description provided for @orderTakeawayActionAppend.
  ///
  /// In vi, this message translates to:
  /// **'Gọi thêm'**
  String get orderTakeawayActionAppend;

  /// No description provided for @orderTakeawayActionPay.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán'**
  String get orderTakeawayActionPay;

  /// No description provided for @orderTakeawayActionComplete.
  ///
  /// In vi, this message translates to:
  /// **'Giao khách & hoàn tất'**
  String get orderTakeawayActionComplete;

  /// No description provided for @orderTakeawayJustOrdered.
  ///
  /// In vi, this message translates to:
  /// **'Vừa đặt'**
  String get orderTakeawayJustOrdered;

  /// No description provided for @orderTakeawayWaitedMinutes.
  ///
  /// In vi, this message translates to:
  /// **'{minutes} phút'**
  String orderTakeawayWaitedMinutes(int minutes);

  /// No description provided for @orderTakeawayWaitedHours.
  ///
  /// In vi, this message translates to:
  /// **'{hours} giờ'**
  String orderTakeawayWaitedHours(int hours);

  /// No description provided for @orderTakeawayWaitedHoursMinutes.
  ///
  /// In vi, this message translates to:
  /// **'{hours} giờ {minutes} phút'**
  String orderTakeawayWaitedHoursMinutes(int hours, int minutes);

  /// No description provided for @orderTakeawayConfirmInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Đơn chưa có món hoặc đã đổi trạng thái. Hãy mở đơn để kiểm tra.'**
  String get orderTakeawayConfirmInvalid;

  /// No description provided for @orderTakeawayPayInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Đơn không còn ở trạng thái chờ thanh toán.'**
  String get orderTakeawayPayInvalid;

  /// No description provided for @orderTakeawayCompleteInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Đơn chưa đủ điều kiện hoàn tất. Hãy mở đơn để kiểm tra.'**
  String get orderTakeawayCompleteInvalid;

  /// No description provided for @orderTakeawayAppendInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Đơn đã thanh toán hoặc kết thúc, không gọi thêm được.'**
  String get orderTakeawayAppendInvalid;

  /// No description provided for @orderWalkInCustomer.
  ///
  /// In vi, this message translates to:
  /// **'Khách lẻ'**
  String get orderWalkInCustomer;

  /// No description provided for @orderTakeawayDraftCreated.
  ///
  /// In vi, this message translates to:
  /// **'Đã tạo đơn nháp'**
  String get orderTakeawayDraftCreated;

  /// No description provided for @orderTakeawayOrderCompleted.
  ///
  /// In vi, this message translates to:
  /// **'Đơn đã hoàn tất'**
  String get orderTakeawayOrderCompleted;

  /// No description provided for @orderTakeawaySentToKitchen.
  ///
  /// In vi, this message translates to:
  /// **'Đã gửi đơn xuống bếp'**
  String get orderTakeawaySentToKitchen;

  /// No description provided for @orderCustomerPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Khách: {name}'**
  String orderCustomerPrefix(String name);

  /// No description provided for @orderTakeawayDraftNotice.
  ///
  /// In vi, this message translates to:
  /// **'Đơn nháp chưa xuống bếp. Mở đơn để xác nhận khi sẵn sàng.'**
  String get orderTakeawayDraftNotice;

  /// No description provided for @orderTakeawayPayNow.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán ngay'**
  String get orderTakeawayPayNow;

  /// No description provided for @orderTakeawayOpenToConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Mở đơn để xác nhận'**
  String get orderTakeawayOpenToConfirm;

  /// No description provided for @orderTakeawayCreateAnother.
  ///
  /// In vi, this message translates to:
  /// **'Tạo đơn khác'**
  String get orderTakeawayCreateAnother;

  /// No description provided for @orderTakeawayBackToBoard.
  ///
  /// In vi, this message translates to:
  /// **'Về danh sách mang đi'**
  String get orderTakeawayBackToBoard;

  /// No description provided for @orderViewDetail.
  ///
  /// In vi, this message translates to:
  /// **'Xem chi tiết đơn'**
  String get orderViewDetail;

  /// No description provided for @orderNoViewPermission.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không có quyền xem đơn.'**
  String get orderNoViewPermission;

  /// No description provided for @orderNoViewPermissionHint.
  ///
  /// In vi, this message translates to:
  /// **'Liên hệ chủ quán hoặc quản lý để được cấp quyền.'**
  String get orderNoViewPermissionHint;

  /// No description provided for @orderCreateTakeawayTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tạo đơn mang đi'**
  String get orderCreateTakeawayTooltip;

  /// No description provided for @orderNewOrder.
  ///
  /// In vi, this message translates to:
  /// **'Đơn mới'**
  String get orderNewOrder;

  /// No description provided for @orderTakeawayEmptyBoard.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có đơn mang đi nào đang xử lý.'**
  String get orderTakeawayEmptyBoard;

  /// No description provided for @orderTakeawayViewHistory.
  ///
  /// In vi, this message translates to:
  /// **'Xem lịch sử đơn mang đi'**
  String get orderTakeawayViewHistory;

  /// No description provided for @orderTakeawayActiveCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} đơn đang xử lý'**
  String orderTakeawayActiveCount(int count);

  /// No description provided for @orderTakeawayLoading.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải đơn…'**
  String get orderTakeawayLoading;

  /// No description provided for @orderTakeawayUpdatedAt.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật {time}'**
  String orderTakeawayUpdatedAt(String time);

  /// No description provided for @orderMoreActions.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác khác'**
  String get orderMoreActions;

  /// No description provided for @orderTakeawayHistoryTitle.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử đơn mang đi'**
  String get orderTakeawayHistoryTitle;

  /// No description provided for @orderHistoryShort.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử'**
  String get orderHistoryShort;

  /// No description provided for @orderTakeawayReloadTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại đơn mang đi'**
  String get orderTakeawayReloadTooltip;

  /// No description provided for @orderTakeawayStageEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không có đơn {stage}.'**
  String orderTakeawayStageEmpty(String stage);

  /// No description provided for @orderTakeawayStageElsewhere.
  ///
  /// In vi, this message translates to:
  /// **'{stage} có {count} đơn · Xem'**
  String orderTakeawayStageElsewhere(String stage, int count);

  /// No description provided for @orderOccupancyAll.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả'**
  String get orderOccupancyAll;

  /// No description provided for @orderOccupancyInUse.
  ///
  /// In vi, this message translates to:
  /// **'Sử dụng'**
  String get orderOccupancyInUse;

  /// No description provided for @orderOccupancyAvailable.
  ///
  /// In vi, this message translates to:
  /// **'Còn trống'**
  String get orderOccupancyAvailable;

  /// No description provided for @orderQrRequestsCount.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu QR ({count})'**
  String orderQrRequestsCount(int count);

  /// No description provided for @orderQrNotSynced.
  ///
  /// In vi, this message translates to:
  /// **'QR chưa đồng bộ'**
  String get orderQrNotSynced;

  /// No description provided for @orderQrNewArrivals.
  ///
  /// In vi, this message translates to:
  /// **'Có {count} yêu cầu QR mới'**
  String orderQrNewArrivals(int count);

  /// No description provided for @orderAllAreas.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả khu vực'**
  String get orderAllAreas;

  /// No description provided for @orderReloadBills.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại tiền đơn'**
  String get orderReloadBills;

  /// No description provided for @orderTableInUseNoOrder.
  ///
  /// In vi, this message translates to:
  /// **'Đang sử dụng · Chưa có đơn'**
  String get orderTableInUseNoOrder;

  /// No description provided for @orderTableInconsistent.
  ///
  /// In vi, this message translates to:
  /// **'Cần đồng bộ phiên/đơn'**
  String get orderTableInconsistent;

  /// No description provided for @orderTableUnconfirmed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác nhận'**
  String get orderTableUnconfirmed;

  /// No description provided for @orderTableInUse.
  ///
  /// In vi, this message translates to:
  /// **'Đang sử dụng'**
  String get orderTableInUse;

  /// No description provided for @orderCardTotalLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tổng'**
  String get orderCardTotalLabel;

  /// No description provided for @orderTotalPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Tổng: {amount}'**
  String orderTotalPrefix(String amount);

  /// No description provided for @orderLoadingBill.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải tiền đơn…'**
  String get orderLoadingBill;

  /// No description provided for @orderBillUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được tiền đơn'**
  String get orderBillUnavailable;

  /// No description provided for @orderNoPermissionViewOrder.
  ///
  /// In vi, this message translates to:
  /// **'Không có quyền xem đơn'**
  String get orderNoPermissionViewOrder;

  /// No description provided for @orderAreaInactiveSuffix.
  ///
  /// In vi, this message translates to:
  /// **'{subtitle}\nKhu vực ngừng hoạt động'**
  String orderAreaInactiveSuffix(String subtitle);

  /// No description provided for @orderNoMatchingTables.
  ///
  /// In vi, this message translates to:
  /// **'Không có bàn phù hợp.'**
  String get orderNoMatchingTables;

  /// No description provided for @orderTakeawayNoneWaiting.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có đơn đang chờ'**
  String get orderTakeawayNoneWaiting;

  /// No description provided for @orderTakeawayWaitingCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} đơn đang chờ'**
  String orderTakeawayWaitingCount(int count);

  /// No description provided for @orderTakeawayQuantityPrefix.
  ///
  /// In vi, this message translates to:
  /// **'SL:'**
  String get orderTakeawayQuantityPrefix;

  /// No description provided for @orderTakeawayOrderUnit.
  ///
  /// In vi, this message translates to:
  /// **'Đơn'**
  String get orderTakeawayOrderUnit;

  /// No description provided for @orderTakeawayStatusWaiting.
  ///
  /// In vi, this message translates to:
  /// **'Đang chờ'**
  String get orderTakeawayStatusWaiting;

  /// No description provided for @orderTakeawayStatusInProgress.
  ///
  /// In vi, this message translates to:
  /// **'Đang xử lý'**
  String get orderTakeawayStatusInProgress;

  /// No description provided for @orderTakeawayStatusEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có đơn'**
  String get orderTakeawayStatusEmpty;

  /// No description provided for @orderGuestsCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} khách'**
  String orderGuestsCount(int count);

  /// No description provided for @orderSeatedDuration.
  ///
  /// In vi, this message translates to:
  /// **'ngồi {duration}'**
  String orderSeatedDuration(String duration);

  /// No description provided for @orderQrNewCountBadge.
  ///
  /// In vi, this message translates to:
  /// **'QR · {count} yêu cầu mới'**
  String orderQrNewCountBadge(int count);

  /// No description provided for @orderSeatedGuestsAndTime.
  ///
  /// In vi, this message translates to:
  /// **'{guests} khách · {duration}'**
  String orderSeatedGuestsAndTime(int guests, String duration);

  /// No description provided for @orderInvalidTableSessionRef.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin bàn/phiên không hợp lệ. Chỉ dùng một tham chiếu.'**
  String get orderInvalidTableSessionRef;

  /// No description provided for @orderReselectTable.
  ///
  /// In vi, this message translates to:
  /// **'Chọn lại bàn'**
  String get orderReselectTable;

  /// No description provided for @orderGuestCountIntegerError.
  ///
  /// In vi, this message translates to:
  /// **'Số khách phải là số nguyên.'**
  String get orderGuestCountIntegerError;

  /// No description provided for @orderTableHasServingTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bàn đã có đơn đang phục vụ'**
  String get orderTableHasServingTitle;

  /// No description provided for @orderTableHasServingBody.
  ///
  /// In vi, this message translates to:
  /// **'{code}\nTổng: {total}\nGiỏ đang nhập được giữ nguyên, không chuyển thành gọi thêm.'**
  String orderTableHasServingBody(String code, String total);

  /// No description provided for @orderKeepCartBack.
  ///
  /// In vi, this message translates to:
  /// **'Giữ giỏ, quay lại'**
  String get orderKeepCartBack;

  /// No description provided for @orderUseNewTableStateTitle.
  ///
  /// In vi, this message translates to:
  /// **'Dùng trạng thái bàn mới?'**
  String get orderUseNewTableStateTitle;

  /// No description provided for @orderUseNewTableStateBody.
  ///
  /// In vi, this message translates to:
  /// **'Hiện chưa có đơn đang phục vụ. Giữ giỏ và chủ động gửi một yêu cầu mới?'**
  String get orderUseNewTableStateBody;

  /// No description provided for @orderTakeawayNameHint.
  ///
  /// In vi, this message translates to:
  /// **'Tên khách (để gọi khi lấy món)'**
  String get orderTakeawayNameHint;

  /// No description provided for @orderHidePhoneAndNote.
  ///
  /// In vi, this message translates to:
  /// **'Ẩn SĐT và ghi chú'**
  String get orderHidePhoneAndNote;

  /// No description provided for @orderAddPhoneAndNote.
  ///
  /// In vi, this message translates to:
  /// **'Thêm SĐT, ghi chú'**
  String get orderAddPhoneAndNote;

  /// No description provided for @orderRemoveItem.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ món'**
  String get orderRemoveItem;

  /// No description provided for @orderCartStepMinusTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Bớt 1 {name} trong giỏ'**
  String orderCartStepMinusTooltip(String name);

  /// No description provided for @orderCartStepPlusTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Thêm 1 {name} trong giỏ'**
  String orderCartStepPlusTooltip(String name);

  /// No description provided for @orderQuantitySlashNote.
  ///
  /// In vi, this message translates to:
  /// **'Số lượng / ghi chú'**
  String get orderQuantitySlashNote;

  /// No description provided for @orderCustomerInfoTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin khách'**
  String get orderCustomerInfoTitle;

  /// No description provided for @orderOptionalLabel.
  ///
  /// In vi, this message translates to:
  /// **'Không bắt buộc'**
  String get orderOptionalLabel;

  /// No description provided for @orderNotEntered.
  ///
  /// In vi, this message translates to:
  /// **'Chưa nhập'**
  String get orderNotEntered;

  /// No description provided for @orderCustomerNameOptional.
  ///
  /// In vi, this message translates to:
  /// **'Tên khách (không bắt buộc)'**
  String get orderCustomerNameOptional;

  /// No description provided for @orderPhoneOptional.
  ///
  /// In vi, this message translates to:
  /// **'Số điện thoại (không bắt buộc)'**
  String get orderPhoneOptional;

  /// No description provided for @orderGuestCountOptional.
  ///
  /// In vi, this message translates to:
  /// **'Số khách (không bắt buộc)'**
  String get orderGuestCountOptional;

  /// No description provided for @orderItemsCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} món'**
  String orderItemsCount(int count);

  /// No description provided for @orderSubtotalSuffix.
  ///
  /// In vi, this message translates to:
  /// **' · Tạm tính'**
  String get orderSubtotalSuffix;

  /// No description provided for @orderSendingOrder.
  ///
  /// In vi, this message translates to:
  /// **'Đang gửi…'**
  String get orderSendingOrder;

  /// No description provided for @orderSendOrder.
  ///
  /// In vi, this message translates to:
  /// **'Gửi đơn'**
  String get orderSendOrder;

  /// No description provided for @orderNoSubmitTableDraftHint.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có quyền gửi đơn hoặc mở bàn, nhưng vẫn có thể lưu nháp.'**
  String get orderNoSubmitTableDraftHint;

  /// No description provided for @orderNoSubmitDraftHint.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có quyền gửi đơn, nhưng vẫn có thể lưu nháp.'**
  String get orderNoSubmitDraftHint;

  /// No description provided for @orderCreateDraft.
  ///
  /// In vi, this message translates to:
  /// **'Tạo nháp'**
  String get orderCreateDraft;

  /// No description provided for @orderViewCart.
  ///
  /// In vi, this message translates to:
  /// **'Xem đơn'**
  String get orderViewCart;

  /// No description provided for @orderStatusServing.
  ///
  /// In vi, this message translates to:
  /// **'Đang phục vụ'**
  String get orderStatusServing;

  /// No description provided for @orderStatusNotSent.
  ///
  /// In vi, this message translates to:
  /// **'Chưa gửi đơn'**
  String get orderStatusNotSent;

  /// No description provided for @orderCartEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa chọn món nào.'**
  String get orderCartEmpty;

  /// No description provided for @orderCartEmptyWideHint.
  ///
  /// In vi, this message translates to:
  /// **'Chạm + ở món bên trái để thêm.'**
  String get orderCartEmptyWideHint;

  /// No description provided for @orderPickItems.
  ///
  /// In vi, this message translates to:
  /// **'Chọn món'**
  String get orderPickItems;

  /// No description provided for @orderSelectedItemsHeader.
  ///
  /// In vi, this message translates to:
  /// **'MÓN ĐÃ CHỌN'**
  String get orderSelectedItemsHeader;

  /// No description provided for @orderSaveDraftMenu.
  ///
  /// In vi, this message translates to:
  /// **'Lưu nháp (chưa gửi bếp)'**
  String get orderSaveDraftMenu;

  /// No description provided for @orderCheckTableMenu.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra bàn'**
  String get orderCheckTableMenu;

  /// No description provided for @orderRefreshMenu.
  ///
  /// In vi, this message translates to:
  /// **'Làm mới menu'**
  String get orderRefreshMenu;

  /// No description provided for @orderCartTab.
  ///
  /// In vi, this message translates to:
  /// **'Giỏ'**
  String get orderCartTab;

  /// No description provided for @orderSessionHistoryTab.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử trong phiên'**
  String get orderSessionHistoryTab;

  /// No description provided for @orderRecheckSubmission.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra lại lần gửi này'**
  String get orderRecheckSubmission;

  /// No description provided for @orderCheckTableOrders.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra đơn của bàn'**
  String get orderCheckTableOrders;

  /// No description provided for @orderKeyConflictNotice.
  ///
  /// In vi, this message translates to:
  /// **'Lần gửi này trùng với một lần gửi trước nhưng nội dung khác. Đừng gửi lại, hãy nhờ người quản lý kiểm tra đơn.'**
  String get orderKeyConflictNotice;

  /// No description provided for @orderCreateUncertainNotice.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định đơn đã được tạo hay chưa. Giỏ đã khóa; thử lại giữ nguyên yêu cầu và key.'**
  String get orderCreateUncertainNotice;

  /// No description provided for @orderAppendDiscardTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ giỏ gọi thêm?'**
  String get orderAppendDiscardTitle;

  /// No description provided for @orderAppendDiscardBody.
  ///
  /// In vi, this message translates to:
  /// **'Các món đang chọn chưa được gửi và sẽ bị bỏ.'**
  String get orderAppendDiscardBody;

  /// No description provided for @orderAppendTitle.
  ///
  /// In vi, this message translates to:
  /// **'Gọi thêm món'**
  String get orderAppendTitle;

  /// No description provided for @orderAppendEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa chọn món gọi thêm nào.'**
  String get orderAppendEmpty;

  /// No description provided for @orderAppendPreviewTotal.
  ///
  /// In vi, this message translates to:
  /// **'Tổng phần mới dự kiến: {amount}'**
  String orderAppendPreviewTotal(String amount);

  /// No description provided for @orderAppendBackendPriceNote.
  ///
  /// In vi, this message translates to:
  /// **'Giá và tổng chính thức lấy từ backend. Các món đã lưu không đổi.'**
  String get orderAppendBackendPriceNote;

  /// No description provided for @orderAppendCartCount.
  ///
  /// In vi, this message translates to:
  /// **'Giỏ gọi thêm ({count})'**
  String orderAppendCartCount(int count);

  /// No description provided for @orderRecheckAppend.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra lại lần gọi thêm'**
  String get orderRecheckAppend;

  /// No description provided for @orderAppendUncertainNotice.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định kết quả. Giỏ đã khóa; kiểm tra lại đúng yêu cầu ban đầu.'**
  String get orderAppendUncertainNotice;

  /// No description provided for @orderLoadCurrentState.
  ///
  /// In vi, this message translates to:
  /// **'Tải hiện trạng đơn'**
  String get orderLoadCurrentState;

  /// No description provided for @orderAppendReviewRequiredSnack.
  ///
  /// In vi, this message translates to:
  /// **'Cần dữ liệu mới và đơn còn cho phép gọi thêm.'**
  String get orderAppendReviewRequiredSnack;

  /// No description provided for @orderReconciledUseLatest.
  ///
  /// In vi, this message translates to:
  /// **'Đã đối chiếu, dùng dữ liệu mới'**
  String get orderReconciledUseLatest;

  /// No description provided for @orderSubtotalPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Tạm tính: {amount}'**
  String orderSubtotalPrefix(String amount);

  /// No description provided for @orderViewAppendItems.
  ///
  /// In vi, this message translates to:
  /// **'Xem món gọi thêm'**
  String get orderViewAppendItems;

  /// No description provided for @orderSendAppendItems.
  ///
  /// In vi, this message translates to:
  /// **'Gửi món gọi thêm'**
  String get orderSendAppendItems;

  /// No description provided for @orderProvisionalBillTitle.
  ///
  /// In vi, this message translates to:
  /// **'Phiếu tạm tính'**
  String get orderProvisionalBillTitle;

  /// No description provided for @orderCodeAndStatus.
  ///
  /// In vi, this message translates to:
  /// **'Mã đơn: {code} · {status}'**
  String orderCodeAndStatus(String code, String status);

  /// No description provided for @orderTimePrefix.
  ///
  /// In vi, this message translates to:
  /// **'Thời gian: {time}'**
  String orderTimePrefix(String time);

  /// No description provided for @orderTotalPaymentLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tổng thanh toán:'**
  String get orderTotalPaymentLabel;

  /// No description provided for @orderProvisionalBillDisclaimer.
  ///
  /// In vi, this message translates to:
  /// **'Bản xem tạm tính không thay đổi trạng thái và không tạo hóa đơn chính thức.'**
  String get orderProvisionalBillDisclaimer;

  /// No description provided for @orderNoData.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có dữ liệu đơn.'**
  String get orderNoData;

  /// No description provided for @orderEditInfo.
  ///
  /// In vi, this message translates to:
  /// **'Sửa thông tin'**
  String get orderEditInfo;

  /// No description provided for @orderTransferPending.
  ///
  /// In vi, this message translates to:
  /// **'Xử lý chuyển bàn đang chờ'**
  String get orderTransferPending;

  /// No description provided for @orderTransferTable.
  ///
  /// In vi, this message translates to:
  /// **'Chuyển bàn'**
  String get orderTransferTable;

  /// No description provided for @orderAppendUncertainBanner.
  ///
  /// In vi, this message translates to:
  /// **'Lần gọi thêm chưa rõ kết quả. Không gửi một yêu cầu mới.'**
  String get orderAppendUncertainBanner;

  /// No description provided for @orderTransferUncertainBanner.
  ///
  /// In vi, this message translates to:
  /// **'Lần chuyển bàn chưa rõ kết quả. Không tạo yêu cầu mới.'**
  String get orderTransferUncertainBanner;

  /// No description provided for @orderReopenTransfer.
  ///
  /// In vi, this message translates to:
  /// **'Mở lại yêu cầu chuyển bàn'**
  String get orderReopenTransfer;

  /// No description provided for @orderServiceTypePrefix.
  ///
  /// In vi, this message translates to:
  /// **'Loại: {type}'**
  String orderServiceTypePrefix(String type);

  /// No description provided for @orderGuestCountPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Số khách: {count}'**
  String orderGuestCountPrefix(int count);

  /// No description provided for @orderCreatedPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Tạo: {time}'**
  String orderCreatedPrefix(String time);

  /// No description provided for @orderPhonePrefix.
  ///
  /// In vi, this message translates to:
  /// **'SĐT: {phone}'**
  String orderPhonePrefix(String phone);

  /// No description provided for @orderSessionPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Phiên: {id}'**
  String orderSessionPrefix(String id);

  /// No description provided for @orderCancelReasonPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Lý do hủy: {reason}'**
  String orderCancelReasonPrefix(String reason);

  /// No description provided for @orderItemsListTitle.
  ///
  /// In vi, this message translates to:
  /// **'Danh sách món ({count})'**
  String orderItemsListTitle(int count);

  /// No description provided for @orderSubtotalLine.
  ///
  /// In vi, this message translates to:
  /// **'Tiền hàng: {amount}'**
  String orderSubtotalLine(String amount);

  /// No description provided for @orderDiscountLine.
  ///
  /// In vi, this message translates to:
  /// **'Giảm giá: {amount}'**
  String orderDiscountLine(String amount);

  /// No description provided for @orderTaxLine.
  ///
  /// In vi, this message translates to:
  /// **'Thuế: {amount}'**
  String orderTaxLine(String amount);

  /// No description provided for @orderServiceChargeLine.
  ///
  /// In vi, this message translates to:
  /// **'Phí phục vụ: {amount}'**
  String orderServiceChargeLine(String amount);

  /// No description provided for @orderPaidLine.
  ///
  /// In vi, this message translates to:
  /// **'Đã trả: {amount}'**
  String orderPaidLine(String amount);

  /// No description provided for @orderRemainingLine.
  ///
  /// In vi, this message translates to:
  /// **'Còn lại: {amount}'**
  String orderRemainingLine(String amount);

  /// No description provided for @orderSubtotalLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tiền hàng'**
  String get orderSubtotalLabel;

  /// No description provided for @orderDiscountLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giảm giá'**
  String get orderDiscountLabel;

  /// No description provided for @orderTaxLabel.
  ///
  /// In vi, this message translates to:
  /// **'Thuế'**
  String get orderTaxLabel;

  /// No description provided for @orderServiceChargeLabel.
  ///
  /// In vi, this message translates to:
  /// **'Phí phục vụ'**
  String get orderServiceChargeLabel;

  /// No description provided for @orderPaidLabel.
  ///
  /// In vi, this message translates to:
  /// **'Đã trả'**
  String get orderPaidLabel;

  /// No description provided for @orderRemainingLabel.
  ///
  /// In vi, this message translates to:
  /// **'Còn lại'**
  String get orderRemainingLabel;

  /// No description provided for @orderLineDiscountNote.
  ///
  /// In vi, this message translates to:
  /// **'Giảm {amount}'**
  String orderLineDiscountNote(String amount);

  /// No description provided for @orderOpenAppendCart.
  ///
  /// In vi, this message translates to:
  /// **'Mở giỏ gọi thêm'**
  String get orderOpenAppendCart;

  /// No description provided for @orderCreateNewOrder.
  ///
  /// In vi, this message translates to:
  /// **'Tạo đơn mới'**
  String get orderCreateNewOrder;

  /// No description provided for @orderProvisionalBillBtn.
  ///
  /// In vi, this message translates to:
  /// **'Tạm tính'**
  String get orderProvisionalBillBtn;

  /// No description provided for @orderListSearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm theo mã đơn (ví dụ: OD-001)...'**
  String get orderListSearchHint;

  /// No description provided for @orderListFilterTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc đơn hàng'**
  String get orderListFilterTitle;

  /// No description provided for @orderListStatusFilter.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái đơn'**
  String get orderListStatusFilter;

  /// No description provided for @orderListStatusAll.
  ///
  /// In vi, this message translates to:
  /// **'Mọi trạng thái'**
  String get orderListStatusAll;

  /// No description provided for @orderListTypeFilter.
  ///
  /// In vi, this message translates to:
  /// **'Loại đơn'**
  String get orderListTypeFilter;

  /// No description provided for @orderListTypeAll.
  ///
  /// In vi, this message translates to:
  /// **'Mọi loại đơn'**
  String get orderListTypeAll;

  /// No description provided for @orderListSortBy.
  ///
  /// In vi, this message translates to:
  /// **'Sắp xếp theo'**
  String get orderListSortBy;

  /// No description provided for @orderListSortCreated.
  ///
  /// In vi, this message translates to:
  /// **'Thời gian tạo'**
  String get orderListSortCreated;

  /// No description provided for @orderListSortUpdated.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật'**
  String get orderListSortUpdated;

  /// No description provided for @orderListSortCode.
  ///
  /// In vi, this message translates to:
  /// **'Mã đơn'**
  String get orderListSortCode;

  /// No description provided for @orderListSortTotal.
  ///
  /// In vi, this message translates to:
  /// **'Tổng tiền'**
  String get orderListSortTotal;

  /// No description provided for @orderListDirection.
  ///
  /// In vi, this message translates to:
  /// **'Thứ tự'**
  String get orderListDirection;

  /// No description provided for @orderListDirDesc.
  ///
  /// In vi, this message translates to:
  /// **'Mới/lớn trước'**
  String get orderListDirDesc;

  /// No description provided for @orderListDirAsc.
  ///
  /// In vi, this message translates to:
  /// **'Cũ/nhỏ trước'**
  String get orderListDirAsc;

  /// No description provided for @orderListSessionBanner.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử đơn trong phiên. Gọi món tại bàn từ màn hình Gọi món.'**
  String get orderListSessionBanner;

  /// No description provided for @orderListEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có đơn phù hợp.'**
  String get orderListEmpty;

  /// No description provided for @orderListShowingAll.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị tất cả {count} đơn'**
  String orderListShowingAll(int count);

  /// No description provided for @overviewTodayRevenue.
  ///
  /// In vi, this message translates to:
  /// **'Doanh thu hôm nay'**
  String get overviewTodayRevenue;

  /// No description provided for @overviewViewDetail.
  ///
  /// In vi, this message translates to:
  /// **'Xem chi tiết'**
  String get overviewViewDetail;

  /// No description provided for @overviewLiveNow.
  ///
  /// In vi, this message translates to:
  /// **'Đang diễn ra'**
  String get overviewLiveNow;

  /// No description provided for @overviewTodayPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay, '**
  String get overviewTodayPrefix;

  /// No description provided for @overviewUpdatedAt.
  ///
  /// In vi, this message translates to:
  /// **' · Cập nhật {time}'**
  String overviewUpdatedAt(String time);

  /// No description provided for @overviewCollectedAmount.
  ///
  /// In vi, this message translates to:
  /// **'Tiền đã thu'**
  String get overviewCollectedAmount;

  /// No description provided for @overviewSuccessfulPayments.
  ///
  /// In vi, this message translates to:
  /// **'{count} giao dịch thành công'**
  String overviewSuccessfulPayments(int count);

  /// No description provided for @overviewCompletedOrders.
  ///
  /// In vi, this message translates to:
  /// **'Đơn hoàn tất'**
  String get overviewCompletedOrders;

  /// No description provided for @overviewOrderUnit.
  ///
  /// In vi, this message translates to:
  /// **'đơn'**
  String get overviewOrderUnit;

  /// No description provided for @overviewCreatedOrders.
  ///
  /// In vi, this message translates to:
  /// **'Đã tạo {count} đơn'**
  String overviewCreatedOrders(int count);

  /// No description provided for @overviewAvgOrderValue.
  ///
  /// In vi, this message translates to:
  /// **'Giá trị TB / đơn'**
  String get overviewAvgOrderValue;

  /// No description provided for @overviewCancelledOrders.
  ///
  /// In vi, this message translates to:
  /// **'Đơn đã hủy'**
  String get overviewCancelledOrders;

  /// No description provided for @overviewRevenueLoadFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được doanh thu. {message}'**
  String overviewRevenueLoadFailed(String message);

  /// No description provided for @overviewLoadingValue.
  ///
  /// In vi, this message translates to:
  /// **'đang tải'**
  String get overviewLoadingValue;

  /// No description provided for @overviewServingTables.
  ///
  /// In vi, this message translates to:
  /// **'Bàn đang phục vụ'**
  String get overviewServingTables;

  /// No description provided for @overviewNoPermission.
  ///
  /// In vi, this message translates to:
  /// **'Không có quyền'**
  String get overviewNoPermission;

  /// No description provided for @overviewOpenOrderMap.
  ///
  /// In vi, this message translates to:
  /// **'Mở sơ đồ gọi món'**
  String get overviewOpenOrderMap;

  /// No description provided for @overviewTakeawayWaiting.
  ///
  /// In vi, this message translates to:
  /// **'Đơn mang đi đang chờ'**
  String get overviewTakeawayWaiting;

  /// No description provided for @overviewOpenTakeawayBoard.
  ///
  /// In vi, this message translates to:
  /// **'Mở bảng đơn mang đi'**
  String get overviewOpenTakeawayBoard;

  /// No description provided for @overviewQrPending.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu QR chờ duyệt'**
  String get overviewQrPending;

  /// No description provided for @overviewNotSynced.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đồng bộ được'**
  String get overviewNotSynced;

  /// No description provided for @overviewApproveInOrder.
  ///
  /// In vi, this message translates to:
  /// **'Duyệt tại Gọi món'**
  String get overviewApproveInOrder;

  /// No description provided for @overviewLowStockIngredients.
  ///
  /// In vi, this message translates to:
  /// **'Nguyên liệu sắp hết'**
  String get overviewLowStockIngredients;

  /// No description provided for @overviewOpenLowStockList.
  ///
  /// In vi, this message translates to:
  /// **'Mở danh sách tồn kho thấp'**
  String get overviewOpenLowStockList;

  /// No description provided for @qrErrRejectReasonLength.
  ///
  /// In vi, this message translates to:
  /// **'Nhập lý do từ chối từ 1 đến 1000 ký tự.'**
  String get qrErrRejectReasonLength;

  /// No description provided for @qrErrInvalidResponse.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác minh được kết quả xử lý QR. Hãy tải lại yêu cầu trước khi tiếp tục.'**
  String get qrErrInvalidResponse;

  /// No description provided for @qrSelectItemsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chọn món nhận · {accepted}/{total} món'**
  String qrSelectItemsTitle(int accepted, int total);

  /// No description provided for @qrSelectItemsHint.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ tick món nhà hàng không làm được. Khách sẽ thấy lý do bạn ghi.'**
  String get qrSelectItemsHint;

  /// No description provided for @qrAcceptAllAvailable.
  ///
  /// In vi, this message translates to:
  /// **'Nhận tất cả món còn bán'**
  String get qrAcceptAllAvailable;

  /// No description provided for @qrAcceptedSubtotal.
  ///
  /// In vi, this message translates to:
  /// **'Tạm tính món nhận'**
  String get qrAcceptedSubtotal;

  /// No description provided for @qrGuestSubmittedPrice.
  ///
  /// In vi, this message translates to:
  /// **'Giá lúc khách gửi'**
  String get qrGuestSubmittedPrice;

  /// No description provided for @qrExcludedSummary.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ {count} món · khách sẽ nhận lý do'**
  String qrExcludedSummary(int count);

  /// No description provided for @qrAcceptDish.
  ///
  /// In vi, this message translates to:
  /// **'Nhận món'**
  String get qrAcceptDish;

  /// No description provided for @qrRejectDish.
  ///
  /// In vi, this message translates to:
  /// **'Không nhận món'**
  String get qrRejectDish;

  /// No description provided for @qrRejectDishReasonLabel.
  ///
  /// In vi, this message translates to:
  /// **'Lý do không nhận {name}'**
  String qrRejectDishReasonLabel(String name);

  /// No description provided for @qrGuestWillSeeReason.
  ///
  /// In vi, this message translates to:
  /// **'Khách sẽ thấy lý do này'**
  String get qrGuestWillSeeReason;

  /// No description provided for @qrGuestPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Khách · {id}'**
  String qrGuestPrefix(String id);

  /// No description provided for @qrTablePrefix.
  ///
  /// In vi, this message translates to:
  /// **'Bàn {id}'**
  String qrTablePrefix(String id);

  /// No description provided for @qrInboxAllTitle.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu QR'**
  String get qrInboxAllTitle;

  /// No description provided for @qrInboxTakeawayTitle.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu QR mang đi'**
  String get qrInboxTakeawayTitle;

  /// No description provided for @qrInboxTableTitle.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu QR tại bàn'**
  String get qrInboxTableTitle;

  /// No description provided for @qrInboxFilterWithCount.
  ///
  /// In vi, this message translates to:
  /// **'{label} ({count})'**
  String qrInboxFilterWithCount(String label, int count);

  /// No description provided for @qrInboxTableNamedTitle.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu QR · {name}'**
  String qrInboxTableNamedTitle(String name);

  /// No description provided for @qrInboxCloseTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Đóng yêu cầu QR'**
  String get qrInboxCloseTooltip;

  /// No description provided for @qrInboxTakeawayDesc.
  ///
  /// In vi, this message translates to:
  /// **'Khách đang chờ nhà hàng duyệt. Món chưa gửi bếp.'**
  String get qrInboxTakeawayDesc;

  /// No description provided for @qrInboxTableDesc.
  ///
  /// In vi, this message translates to:
  /// **'Khách đang chờ nhà hàng duyệt. Món chưa được tính vào hóa đơn hoặc gửi bếp.'**
  String get qrInboxTableDesc;

  /// No description provided for @qrInboxPendingCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} yêu cầu chờ duyệt'**
  String qrInboxPendingCount(int count);

  /// No description provided for @qrInboxReload.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại yêu cầu'**
  String get qrInboxReload;

  /// No description provided for @qrInboxOpenTable.
  ///
  /// In vi, this message translates to:
  /// **'Vào bàn / Xem đơn'**
  String get qrInboxOpenTable;

  /// No description provided for @qrInboxStaleNotice.
  ///
  /// In vi, this message translates to:
  /// **'Danh sách đang giữ dữ liệu lần tải trước. Hãy tải lại trước khi đối chiếu.'**
  String get qrInboxStaleNotice;

  /// No description provided for @qrInboxEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không có yêu cầu QR chờ duyệt.'**
  String get qrInboxEmpty;

  /// No description provided for @qrStatusPending.
  ///
  /// In vi, this message translates to:
  /// **'Chờ duyệt'**
  String get qrStatusPending;

  /// No description provided for @qrStatusApproved.
  ///
  /// In vi, this message translates to:
  /// **'Đã duyệt'**
  String get qrStatusApproved;

  /// No description provided for @qrStatusRejected.
  ///
  /// In vi, this message translates to:
  /// **'Đã từ chối'**
  String get qrStatusRejected;

  /// No description provided for @qrStatusCancelled.
  ///
  /// In vi, this message translates to:
  /// **'Đã hủy'**
  String get qrStatusCancelled;

  /// No description provided for @qrSentAt.
  ///
  /// In vi, this message translates to:
  /// **'Gửi lúc {time}'**
  String qrSentAt(String time);

  /// No description provided for @qrTakeawayPhone.
  ///
  /// In vi, this message translates to:
  /// **'Mang đi · SĐT {phone}'**
  String qrTakeawayPhone(String phone);

  /// No description provided for @qrEstimatedSubtotal.
  ///
  /// In vi, this message translates to:
  /// **'Tạm tính yêu cầu: {amount}'**
  String qrEstimatedSubtotal(String amount);

  /// No description provided for @qrViewAndApprove.
  ///
  /// In vi, this message translates to:
  /// **'Xem và duyệt'**
  String get qrViewAndApprove;

  /// No description provided for @qrTakeawayBannerCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} yêu cầu QR chờ duyệt'**
  String qrTakeawayBannerCount(int count);

  /// No description provided for @qrBadgeNew.
  ///
  /// In vi, this message translates to:
  /// **'Mới'**
  String get qrBadgeNew;

  /// No description provided for @qrTakeawayWaitingConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Khách đang chờ nhà hàng xác nhận'**
  String get qrTakeawayWaitingConfirm;

  /// No description provided for @qrTakeawayLoadFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được yêu cầu QR mang đi.'**
  String get qrTakeawayLoadFailed;

  /// No description provided for @qrViewAction.
  ///
  /// In vi, this message translates to:
  /// **'Xem'**
  String get qrViewAction;

  /// No description provided for @qrTakeawayReloadTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại yêu cầu QR mang đi'**
  String get qrTakeawayReloadTooltip;

  /// No description provided for @qrReviewTakeawayTitle.
  ///
  /// In vi, this message translates to:
  /// **'QR mang đi'**
  String get qrReviewTakeawayTitle;

  /// No description provided for @qrReviewTakeawayNamedTitle.
  ///
  /// In vi, this message translates to:
  /// **'QR mang đi · {name}'**
  String qrReviewTakeawayNamedTitle(String name);

  /// No description provided for @qrReviewTableTitle.
  ///
  /// In vi, this message translates to:
  /// **'QR · {table}'**
  String qrReviewTableTitle(String table);

  /// No description provided for @qrReviewCloseTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Đóng chi tiết QR'**
  String get qrReviewCloseTooltip;

  /// No description provided for @qrReviewInfoTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin yêu cầu'**
  String get qrReviewInfoTitle;

  /// No description provided for @qrReviewCodeLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mã'**
  String get qrReviewCodeLabel;

  /// No description provided for @qrReviewSentAtLabel.
  ///
  /// In vi, this message translates to:
  /// **'Gửi lúc'**
  String get qrReviewSentAtLabel;

  /// No description provided for @qrReviewExpiresLabel.
  ///
  /// In vi, this message translates to:
  /// **'Hạn duyệt'**
  String get qrReviewExpiresLabel;

  /// No description provided for @qrReviewPickupNameLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tên nhận'**
  String get qrReviewPickupNameLabel;

  /// No description provided for @qrReviewGuestLabel.
  ///
  /// In vi, this message translates to:
  /// **'Khách'**
  String get qrReviewGuestLabel;

  /// No description provided for @qrReviewPhoneLabel.
  ///
  /// In vi, this message translates to:
  /// **'SĐT'**
  String get qrReviewPhoneLabel;

  /// No description provided for @qrReviewNoteLabel.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú'**
  String get qrReviewNoteLabel;

  /// No description provided for @qrReviewPriceChanged.
  ///
  /// In vi, this message translates to:
  /// **'Giá đã thay đổi so với lúc khách gửi. Hãy đối chiếu với khách trước khi duyệt.'**
  String get qrReviewPriceChanged;

  /// No description provided for @qrReviewRequestedItemsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Món khách yêu cầu ({count})'**
  String qrReviewRequestedItemsTitle(int count);

  /// No description provided for @qrReviewSubmittedPriceLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giá lúc gửi'**
  String get qrReviewSubmittedPriceLabel;

  /// No description provided for @qrReviewApprovedAmountLabel.
  ///
  /// In vi, this message translates to:
  /// **'Đã duyệt'**
  String get qrReviewApprovedAmountLabel;

  /// No description provided for @qrReviewActionSectionTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác khi duyệt'**
  String get qrReviewActionSectionTitle;

  /// No description provided for @qrReviewActionLabel.
  ///
  /// In vi, this message translates to:
  /// **'Hành động'**
  String get qrReviewActionLabel;

  /// No description provided for @qrReviewActionNewTakeaway.
  ///
  /// In vi, this message translates to:
  /// **'Tạo đơn mang đi mới và gửi bếp'**
  String get qrReviewActionNewTakeaway;

  /// No description provided for @qrReviewActionOpenSession.
  ///
  /// In vi, this message translates to:
  /// **'Mở phiên bàn mới và tạo đơn'**
  String get qrReviewActionOpenSession;

  /// No description provided for @qrReviewActionNewOrder.
  ///
  /// In vi, this message translates to:
  /// **'Tạo đơn cho phiên bàn hiện tại'**
  String get qrReviewActionNewOrder;

  /// No description provided for @qrReviewActionAppendOrder.
  ///
  /// In vi, this message translates to:
  /// **'Thêm món vào đơn hiện tại (giữ món cũ)'**
  String get qrReviewActionAppendOrder;

  /// No description provided for @qrReviewSessionLabel.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bàn'**
  String get qrReviewSessionLabel;

  /// No description provided for @qrReviewCurrentOrderLabel.
  ///
  /// In vi, this message translates to:
  /// **'Đơn hiện tại'**
  String get qrReviewCurrentOrderLabel;

  /// No description provided for @qrReviewNoPriorSessionWarn.
  ///
  /// In vi, this message translates to:
  /// **'Khi khách gửi chưa có phiên bàn. Cần xác nhận yêu cầu này thuộc đúng lượt khách hiện tại.'**
  String get qrReviewNoPriorSessionWarn;

  /// No description provided for @qrReviewExpiredWarn.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu đã hết hạn, không thể duyệt.'**
  String get qrReviewExpiredWarn;

  /// No description provided for @qrReviewLocalBlockedWarn.
  ///
  /// In vi, this message translates to:
  /// **'Đơn hoặc phiên bàn đang có thao tác khác cần xử lý. Hãy kiểm tra lại sau.'**
  String get qrReviewLocalBlockedWarn;

  /// No description provided for @qrReviewNoPermissionWarn.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có đủ quyền hoặc tính năng để duyệt yêu cầu này.'**
  String get qrReviewNoPermissionWarn;

  /// No description provided for @qrReviewConfirmPartialTakeaway.
  ///
  /// In vi, this message translates to:
  /// **'Đã kiểm tra món nhận, giá và tên khách nhận'**
  String get qrReviewConfirmPartialTakeaway;

  /// No description provided for @qrReviewConfirmFullTakeaway.
  ///
  /// In vi, this message translates to:
  /// **'Đã kiểm tra món, giá và tên khách nhận'**
  String get qrReviewConfirmFullTakeaway;

  /// No description provided for @qrReviewConfirmPartialOpenSession.
  ///
  /// In vi, this message translates to:
  /// **'Đã kiểm tra món nhận, giá và đúng khách; đồng ý mở phiên'**
  String get qrReviewConfirmPartialOpenSession;

  /// No description provided for @qrReviewConfirmFullOpenSession.
  ///
  /// In vi, this message translates to:
  /// **'Đã kiểm tra món, giá và đúng khách; đồng ý mở phiên'**
  String get qrReviewConfirmFullOpenSession;

  /// No description provided for @qrReviewConfirmPartialSession.
  ///
  /// In vi, this message translates to:
  /// **'Đã kiểm tra món nhận, giá và đúng phiên bàn'**
  String get qrReviewConfirmPartialSession;

  /// No description provided for @qrReviewConfirmFullSession.
  ///
  /// In vi, this message translates to:
  /// **'Đã kiểm tra món, giá và đúng phiên bàn'**
  String get qrReviewConfirmFullSession;

  /// No description provided for @qrReviewRejectReasonLabel.
  ///
  /// In vi, this message translates to:
  /// **'Lý do từ chối'**
  String get qrReviewRejectReasonLabel;

  /// No description provided for @qrReviewRejectReasonHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: Nhà hàng tạm hết món, xin lỗi bạn'**
  String get qrReviewRejectReasonHint;

  /// No description provided for @qrReviewRejectReasonPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Lý do từ chối: {reason}'**
  String qrReviewRejectReasonPrefix(String reason);

  /// No description provided for @qrReviewUncertainWarn.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định kết quả. Tải lại đúng yêu cầu này để kiểm tra; không gửi lại hoặc tạo đơn thay thế.'**
  String get qrReviewUncertainWarn;

  /// No description provided for @qrReviewNeedsReloadWarn.
  ///
  /// In vi, this message translates to:
  /// **'Hãy tải lại yêu cầu, kiểm tra thay đổi rồi xác nhận lại trước khi gửi.'**
  String get qrReviewNeedsReloadWarn;

  /// No description provided for @qrReviewReloadBtn.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại yêu cầu QR'**
  String get qrReviewReloadBtn;

  /// No description provided for @qrReviewConfirmRejectBtn.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận từ chối'**
  String get qrReviewConfirmRejectBtn;

  /// No description provided for @qrReviewRejectBtn.
  ///
  /// In vi, this message translates to:
  /// **'Từ chối yêu cầu'**
  String get qrReviewRejectBtn;

  /// No description provided for @qrReviewApprovedPartialSnack.
  ///
  /// In vi, this message translates to:
  /// **'Đã duyệt một phần yêu cầu QR; khách sẽ thấy lý do món không nhận.'**
  String get qrReviewApprovedPartialSnack;

  /// No description provided for @qrReviewApprovedTakeawaySnack.
  ///
  /// In vi, this message translates to:
  /// **'Đã duyệt và tạo đơn mang đi.'**
  String get qrReviewApprovedTakeawaySnack;

  /// No description provided for @qrReviewApprovedTableSnack.
  ///
  /// In vi, this message translates to:
  /// **'Đã duyệt yêu cầu QR và cập nhật đơn.'**
  String get qrReviewApprovedTableSnack;

  /// No description provided for @qrReviewApprovePartialBtn.
  ///
  /// In vi, this message translates to:
  /// **'Duyệt {accepted}/{total} món'**
  String qrReviewApprovePartialBtn(int accepted, int total);

  /// No description provided for @qrReviewApproveBtn.
  ///
  /// In vi, this message translates to:
  /// **'Duyệt yêu cầu'**
  String get qrReviewApproveBtn;

  /// No description provided for @qrReviewExcludedPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Không nhận: {reason}'**
  String qrReviewExcludedPrefix(String reason);

  /// No description provided for @qrMsgDraftNotSubmitted.
  ///
  /// In vi, this message translates to:
  /// **'Đơn tại bàn chưa xác nhận. Hãy xác nhận đơn bằng luồng nhân viên rồi tải lại yêu cầu QR.'**
  String get qrMsgDraftNotSubmitted;

  /// No description provided for @qrMsgExpired.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu QR đã hết hạn.'**
  String get qrMsgExpired;

  /// No description provided for @qrMsgSessionChanged.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bàn đã thay đổi. Không gắn yêu cầu cũ vào lượt khách mới.'**
  String get qrMsgSessionChanged;

  /// No description provided for @qrMsgCheckoutInProgress.
  ///
  /// In vi, this message translates to:
  /// **'Bàn đang thanh toán; không nhận thêm món.'**
  String get qrMsgCheckoutInProgress;

  /// No description provided for @qrMsgUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'QR của bàn hoặc quyền lợi gọi món hiện không còn hợp lệ.'**
  String get qrMsgUnavailable;

  /// No description provided for @qrMsgContextChanged.
  ///
  /// In vi, this message translates to:
  /// **'Giá, món còn bán hoặc ngữ cảnh bàn đã thay đổi. Hãy tải lại và xác nhận lại.'**
  String get qrMsgContextChanged;

  /// No description provided for @qrMsgLineUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'Có món vừa hết. Đã tải lại; hãy kiểm tra các món được bỏ rồi duyệt lại.'**
  String get qrMsgLineUnavailable;

  /// No description provided for @qrMsgApprovalEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Đã bỏ hết món. Hãy từ chối yêu cầu thay vì duyệt.'**
  String get qrMsgApprovalEmpty;

  /// No description provided for @qrMsgExcludedInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Danh sách món bỏ không khớp yêu cầu. Hãy tải lại rồi chọn lại.'**
  String get qrMsgExcludedInvalid;

  /// No description provided for @qrMsgConcurrentUpdate.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu QR đã được cập nhật. Hãy tải lại để kiểm tra.'**
  String get qrMsgConcurrentUpdate;

  /// No description provided for @qrMsgNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy yêu cầu QR hoặc bạn không có quyền xem.'**
  String get qrMsgNotFound;

  /// No description provided for @qrMsgInvalidTransition.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu QR đã được xử lý hoặc không còn ở trạng thái chờ duyệt. Hãy tải lại để kiểm tra.'**
  String get qrMsgInvalidTransition;

  /// No description provided for @qrMsgForbidden.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có đủ quyền để duyệt yêu cầu này.'**
  String get qrMsgForbidden;

  /// No description provided for @qrMsgOrderingDisabled.
  ///
  /// In vi, this message translates to:
  /// **'Nhà hàng đã tắt gọi món qua QR.'**
  String get qrMsgOrderingDisabled;

  /// No description provided for @qrMsgFinancialObligations.
  ///
  /// In vi, this message translates to:
  /// **'Bàn đang thanh toán hoặc đã có nghĩa vụ thanh toán; không nhận thêm món.'**
  String get qrMsgFinancialObligations;

  /// No description provided for @qrMsgAllUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả món đều đã hết hoặc ngừng bán, chỉ có thể từ chối.'**
  String get qrMsgAllUnavailable;

  /// No description provided for @qrMsgNotEligible.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu hiện chưa đủ điều kiện duyệt.'**
  String get qrMsgNotEligible;

  /// No description provided for @qrMsgUnhandledCode.
  ///
  /// In vi, this message translates to:
  /// **'Chưa thể xử lý yêu cầu ({code}).'**
  String qrMsgUnhandledCode(String code);

  /// No description provided for @qrUnavailNotInMenu.
  ///
  /// In vi, this message translates to:
  /// **'Không còn trong thực đơn'**
  String get qrUnavailNotInMenu;

  /// No description provided for @qrUnavailNotForSale.
  ///
  /// In vi, this message translates to:
  /// **'Không còn bán'**
  String get qrUnavailNotForSale;

  /// No description provided for @staffErrNoCreatePermission.
  ///
  /// In vi, this message translates to:
  /// **'Không có quyền tạo nhân viên với vai trò này.'**
  String get staffErrNoCreatePermission;

  /// No description provided for @staffErrInvalidInfo.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin nhân viên không hợp lệ.'**
  String get staffErrInvalidInfo;

  /// No description provided for @staffErrSessionChanged.
  ///
  /// In vi, this message translates to:
  /// **'Phiên làm việc đã thay đổi.'**
  String get staffErrSessionChanged;

  /// No description provided for @staffErrUnknown.
  ///
  /// In vi, this message translates to:
  /// **'Lỗi không xác định'**
  String get staffErrUnknown;

  /// No description provided for @staffErrNoUpdatePermission.
  ///
  /// In vi, this message translates to:
  /// **'Không có quyền sửa nhân viên này.'**
  String get staffErrNoUpdatePermission;

  /// No description provided for @staffErrInvalidRole.
  ///
  /// In vi, this message translates to:
  /// **'Vai trò không hợp lệ.'**
  String get staffErrInvalidRole;

  /// No description provided for @staffErrNoChanges.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có thay đổi để lưu.'**
  String get staffErrNoChanges;

  /// No description provided for @staffErrNoStatusPermission.
  ///
  /// In vi, this message translates to:
  /// **'Không có quyền đổi trạng thái nhân viên này.'**
  String get staffErrNoStatusPermission;

  /// No description provided for @staffErrReasonRequired.
  ///
  /// In vi, this message translates to:
  /// **'Lý do bắt buộc, tối đa 500 ký tự.'**
  String get staffErrReasonRequired;

  /// No description provided for @staffErrDeleteNotReady.
  ///
  /// In vi, this message translates to:
  /// **'Chức năng xóa nhân viên chưa sẵn sàng.'**
  String get staffErrDeleteNotReady;

  /// No description provided for @staffErrNoDeletePermission.
  ///
  /// In vi, this message translates to:
  /// **'Không có quyền xóa nhân viên này.'**
  String get staffErrNoDeletePermission;

  /// No description provided for @staffErrReasonMax.
  ///
  /// In vi, this message translates to:
  /// **'Lý do tối đa 500 ký tự.'**
  String get staffErrReasonMax;

  /// No description provided for @staffErrNoPermManage.
  ///
  /// In vi, this message translates to:
  /// **'Không có quyền phân quyền nhân viên.'**
  String get staffErrNoPermManage;

  /// No description provided for @staffErrInvalidPermTarget.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu hoặc đối tượng phân quyền không hợp lệ.'**
  String get staffErrInvalidPermTarget;

  /// No description provided for @staffErrPermNotReady.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải xong cấu hình đúng nhân viên hoặc không còn quyền lưu.'**
  String get staffErrPermNotReady;

  /// No description provided for @staffErrPermMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu phản hồi không đúng nhân viên.'**
  String get staffErrPermMismatch;

  /// No description provided for @staffPermSaveSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật phân quyền thành công!'**
  String get staffPermSaveSuccess;

  /// No description provided for @staffSaveSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu thay đổi nhân viên.'**
  String get staffSaveSuccess;

  /// No description provided for @staffDeleteSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã xóa vĩnh viễn nhân viên \"{name}\".'**
  String staffDeleteSuccess(String name);

  /// No description provided for @staffProtectedSelf.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản của bạn: không tự đổi vai trò, trạng thái hay quyền.'**
  String get staffProtectedSelf;

  /// No description provided for @staffProtectedOwner.
  ///
  /// In vi, this message translates to:
  /// **'Chủ nhà hàng: tài khoản được bảo vệ.'**
  String get staffProtectedOwner;

  /// No description provided for @staffProtectedSuperAdmin.
  ///
  /// In vi, this message translates to:
  /// **'Quản trị hệ thống: tài khoản được bảo vệ.'**
  String get staffProtectedSuperAdmin;

  /// No description provided for @staffProtectedManager.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ chủ nhà hàng mới quản lý được tài khoản quản lý.'**
  String get staffProtectedManager;

  /// No description provided for @staffProtectedNoRight.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa được cấp quyền thao tác với tài khoản này.'**
  String get staffProtectedNoRight;

  /// No description provided for @staffProtectedCustomRole.
  ///
  /// In vi, this message translates to:
  /// **'Vai trò tùy chỉnh: không chỉnh sửa tại đây.'**
  String get staffProtectedCustomRole;

  /// No description provided for @staffErrLoadDetail.
  ///
  /// In vi, this message translates to:
  /// **'Không thể tải chi tiết nhân viên.'**
  String get staffErrLoadDetail;

  /// No description provided for @staffNoAccess.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không có quyền truy cập quản lý nhân viên.'**
  String get staffNoAccess;

  /// No description provided for @staffNoAccessHint.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ chủ quán hoặc người được cấp quyền mới xem được màn này.'**
  String get staffNoAccessHint;

  /// No description provided for @staffAdd.
  ///
  /// In vi, this message translates to:
  /// **'Thêm nhân viên'**
  String get staffAdd;

  /// No description provided for @staffSearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm tên, email hoặc số điện thoại'**
  String get staffSearchHint;

  /// No description provided for @staffLimitUnlimited.
  ///
  /// In vi, this message translates to:
  /// **'Không giới hạn'**
  String get staffLimitUnlimited;

  /// No description provided for @staffActiveLimitNotice.
  ///
  /// In vi, this message translates to:
  /// **'Giới hạn nhân viên hoạt động: {limit} (không tính chủ nhà hàng).'**
  String staffActiveLimitNotice(String limit);

  /// No description provided for @staffReloadRoles.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại vai trò'**
  String get staffReloadRoles;

  /// No description provided for @staffListTitle.
  ///
  /// In vi, this message translates to:
  /// **'Danh sách nhân viên'**
  String get staffListTitle;

  /// No description provided for @staffResultsCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} kết quả'**
  String staffResultsCount(int count);

  /// No description provided for @staffEmptyFilter.
  ///
  /// In vi, this message translates to:
  /// **'Không có nhân viên phù hợp bộ lọc.'**
  String get staffEmptyFilter;

  /// No description provided for @staffEmptySearch.
  ///
  /// In vi, this message translates to:
  /// **'Không có nhân viên khớp “{query}”.'**
  String staffEmptySearch(String query);

  /// No description provided for @staffEmptyFilterHint.
  ///
  /// In vi, this message translates to:
  /// **'Thử từ khóa khác, hoặc xóa bộ lọc.'**
  String get staffEmptyFilterHint;

  /// No description provided for @staffClearSearchAndFilter.
  ///
  /// In vi, this message translates to:
  /// **'Xóa tìm kiếm và bộ lọc'**
  String get staffClearSearchAndFilter;

  /// No description provided for @staffEmptyList.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có nhân viên nào.'**
  String get staffEmptyList;

  /// No description provided for @staffEmptyListHint.
  ///
  /// In vi, this message translates to:
  /// **'Thêm nhân viên để họ đăng nhập và làm việc theo vai trò.'**
  String get staffEmptyListHint;

  /// No description provided for @staffShowingAll.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị tất cả {count} nhân viên'**
  String staffShowingAll(int count);

  /// No description provided for @staffActionsTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác cho {name}'**
  String staffActionsTooltip(String name);

  /// No description provided for @staffActionDetail.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết'**
  String get staffActionDetail;

  /// No description provided for @staffWaitingRoles.
  ///
  /// In vi, this message translates to:
  /// **'Đang chờ tải vai trò'**
  String get staffWaitingRoles;

  /// No description provided for @staffActionPermissions.
  ///
  /// In vi, this message translates to:
  /// **'Phân quyền'**
  String get staffActionPermissions;

  /// No description provided for @staffActionDisable.
  ///
  /// In vi, this message translates to:
  /// **'Vô hiệu hóa'**
  String get staffActionDisable;

  /// No description provided for @staffActionEnable.
  ///
  /// In vi, this message translates to:
  /// **'Kích hoạt lại'**
  String get staffActionEnable;

  /// No description provided for @staffActionDeletePermanent.
  ///
  /// In vi, this message translates to:
  /// **'Xóa vĩnh viễn'**
  String get staffActionDeletePermanent;

  /// No description provided for @staffActionDeleteSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Xóa hẳn thông tin cá nhân, không thể khôi phục'**
  String get staffActionDeleteSubtitle;

  /// No description provided for @staffInfoSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin nhân viên'**
  String get staffInfoSubtitle;

  /// No description provided for @staffNoPhone.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có số điện thoại'**
  String get staffNoPhone;

  /// No description provided for @staffLastLoginLabel.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập cuối'**
  String get staffLastLoginLabel;

  /// No description provided for @staffCreatedAtLabel.
  ///
  /// In vi, this message translates to:
  /// **'Ngày tạo'**
  String get staffCreatedAtLabel;

  /// No description provided for @staffUpdatedAtLabel.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật'**
  String get staffUpdatedAtLabel;

  /// No description provided for @staffNeverLoggedIn.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đăng nhập'**
  String get staffNeverLoggedIn;

  /// No description provided for @staffStatusActive.
  ///
  /// In vi, this message translates to:
  /// **'Hoạt động'**
  String get staffStatusActive;

  /// No description provided for @staffStatusDisabled.
  ///
  /// In vi, this message translates to:
  /// **'Đã vô hiệu hóa'**
  String get staffStatusDisabled;

  /// No description provided for @staffLastLoginPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập cuối {date}'**
  String staffLastLoginPrefix(String date);

  /// No description provided for @staffFilterTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc và sắp xếp'**
  String get staffFilterTitle;

  /// No description provided for @staffRoleLabel.
  ///
  /// In vi, this message translates to:
  /// **'Vai trò'**
  String get staffRoleLabel;

  /// No description provided for @staffAllRoles.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả vai trò'**
  String get staffAllRoles;

  /// No description provided for @staffStatusLabel.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái'**
  String get staffStatusLabel;

  /// No description provided for @staffAllStatuses.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả trạng thái'**
  String get staffAllStatuses;

  /// No description provided for @staffSortName.
  ///
  /// In vi, this message translates to:
  /// **'Tên'**
  String get staffSortName;

  /// No description provided for @staffCreateTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thêm nhân viên mới'**
  String get staffCreateTitle;

  /// No description provided for @staffSelectRoleError.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng chọn vai trò'**
  String get staffSelectRoleError;

  /// No description provided for @staffFullNameRequiredLabel.
  ///
  /// In vi, this message translates to:
  /// **'Họ và tên *'**
  String get staffFullNameRequiredLabel;

  /// No description provided for @staffFullNameHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập tên nhân viên'**
  String get staffFullNameHint;

  /// No description provided for @staffFullNameEmptyError.
  ///
  /// In vi, this message translates to:
  /// **'Họ và tên không được để trống'**
  String get staffFullNameEmptyError;

  /// No description provided for @staffEmailRequiredLabel.
  ///
  /// In vi, this message translates to:
  /// **'Email *'**
  String get staffEmailRequiredLabel;

  /// No description provided for @staffEmailEmptyError.
  ///
  /// In vi, this message translates to:
  /// **'Email không được để trống'**
  String get staffEmailEmptyError;

  /// No description provided for @staffEmailInvalidError.
  ///
  /// In vi, this message translates to:
  /// **'Email không hợp lệ'**
  String get staffEmailInvalidError;

  /// No description provided for @staffPhoneHintOptional.
  ///
  /// In vi, this message translates to:
  /// **'0900000000 (Tùy chọn)'**
  String get staffPhoneHintOptional;

  /// No description provided for @staffRoleRequiredLabel.
  ///
  /// In vi, this message translates to:
  /// **'Vai trò *'**
  String get staffRoleRequiredLabel;

  /// No description provided for @staffRoleHelper.
  ///
  /// In vi, this message translates to:
  /// **'Quyền mặc định lấy theo vai trò; có thể chỉnh riêng trong Phân quyền.'**
  String get staffRoleHelper;

  /// No description provided for @staffInitPasswordRequiredLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu khởi tạo *'**
  String get staffInitPasswordRequiredLabel;

  /// No description provided for @staffInitPasswordHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mật khẩu (8-100 ký tự)'**
  String get staffInitPasswordHint;

  /// No description provided for @staffPasswordEmptyError.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu không được để trống'**
  String get staffPasswordEmptyError;

  /// No description provided for @staffPasswordLengthError.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu phải từ 8 đến 100 ký tự'**
  String get staffPasswordLengthError;

  /// No description provided for @staffCreateSubmitBtn.
  ///
  /// In vi, this message translates to:
  /// **'Tạo nhân viên'**
  String get staffCreateSubmitBtn;

  /// No description provided for @staffEditTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật nhân viên'**
  String get staffEditTitle;

  /// No description provided for @staffPhoneClearHint.
  ///
  /// In vi, this message translates to:
  /// **'Xóa để bỏ số điện thoại'**
  String get staffPhoneClearHint;

  /// No description provided for @staffRoleChangeWarning.
  ///
  /// In vi, this message translates to:
  /// **'Đổi vai trò sẽ xóa các quyền đã chỉnh riêng cho nhân viên này.'**
  String get staffRoleChangeWarning;

  /// No description provided for @staffSessionLogoutWarning.
  ///
  /// In vi, this message translates to:
  /// **'Đổi email hoặc vai trò sẽ đăng xuất nhân viên khỏi các thiết bị.'**
  String get staffSessionLogoutWarning;

  /// No description provided for @staffSaveChangesBtn.
  ///
  /// In vi, this message translates to:
  /// **'Lưu thay đổi'**
  String get staffSaveChangesBtn;

  /// No description provided for @staffToggleDisableTitle.
  ///
  /// In vi, this message translates to:
  /// **'Vô hiệu hóa nhân viên'**
  String get staffToggleDisableTitle;

  /// No description provided for @staffToggleEnableTitle.
  ///
  /// In vi, this message translates to:
  /// **'Kích hoạt lại nhân viên'**
  String get staffToggleEnableTitle;

  /// No description provided for @staffToggleDisableConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Bạn có chắc chắn muốn vô hiệu hóa tài khoản của \"{name}\"?'**
  String staffToggleDisableConfirm(String name);

  /// No description provided for @staffToggleEnableConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Kích hoạt lại tài khoản cho \"{name}\" để cho phép truy cập lại hệ thống.'**
  String staffToggleEnableConfirm(String name);

  /// No description provided for @staffDisableReasonLabel.
  ///
  /// In vi, this message translates to:
  /// **'Lý do vô hiệu hóa *'**
  String get staffDisableReasonLabel;

  /// No description provided for @staffDisableReasonHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập lý do (ví dụ: Nhân viên đã nghỉ việc)'**
  String get staffDisableReasonHint;

  /// No description provided for @staffDisableReasonEmptyError.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập lý do vô hiệu hóa'**
  String get staffDisableReasonEmptyError;

  /// No description provided for @staffDisableReasonMaxError.
  ///
  /// In vi, this message translates to:
  /// **'Lý do không quá 500 ký tự'**
  String get staffDisableReasonMaxError;

  /// No description provided for @staffDeleteTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xóa vĩnh viễn nhân viên'**
  String get staffDeleteTitle;

  /// No description provided for @staffDeleteWarningMain.
  ///
  /// In vi, this message translates to:
  /// **'Hành động này xóa vĩnh viễn thông tin cá nhân và quyền truy cập của nhân viên, không thể khôi phục. Lịch sử đơn hàng và thu chi vẫn được giữ lại.'**
  String get staffDeleteWarningMain;

  /// No description provided for @staffDeleteWarningSub.
  ///
  /// In vi, this message translates to:
  /// **'Email và 1 suất nhân viên sẽ được giải phóng ngay. Nếu chỉ muốn tạm ngưng để mở lại sau, hãy chọn Vô hiệu hóa.'**
  String get staffDeleteWarningSub;

  /// No description provided for @staffDeleteReasonLabel.
  ///
  /// In vi, this message translates to:
  /// **'Lý do xóa (không bắt buộc)'**
  String get staffDeleteReasonLabel;

  /// No description provided for @staffDeleteReasonHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: Nhân viên đã nghỉ việc'**
  String get staffDeleteReasonHint;

  /// No description provided for @staffDeleting.
  ///
  /// In vi, this message translates to:
  /// **'Đang xóa…'**
  String get staffDeleting;

  /// No description provided for @staffPermDiscardTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ thay đổi chưa lưu?'**
  String get staffPermDiscardTitle;

  /// No description provided for @staffPermDiscardBody.
  ///
  /// In vi, this message translates to:
  /// **'Các quyền vừa bật hoặc tắt sẽ không được áp dụng.'**
  String get staffPermDiscardBody;

  /// No description provided for @staffPermKeepEditing.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục sửa'**
  String get staffPermKeepEditing;

  /// No description provided for @staffPermHeaderCount.
  ///
  /// In vi, this message translates to:
  /// **'{role} · Đang có {enabled}/{total} quyền'**
  String staffPermHeaderCount(String role, int enabled, int total);

  /// No description provided for @staffPermLoadError.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được danh sách quyền.'**
  String get staffPermLoadError;

  /// No description provided for @staffPermDefaultNotice.
  ///
  /// In vi, this message translates to:
  /// **'Quyền mặc định lấy theo vai trò {role}. Bật hoặc tắt bên dưới để điều chỉnh riêng cho nhân viên này.'**
  String staffPermDefaultNotice(String role);

  /// No description provided for @staffPermSearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm quyền, ví dụ: hủy đơn'**
  String get staffPermSearchHint;

  /// No description provided for @staffPermSearchEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy quyền phù hợp.'**
  String get staffPermSearchEmpty;

  /// No description provided for @staffPermUnsavedCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} thay đổi chưa lưu'**
  String staffPermUnsavedCount(int count);

  /// No description provided for @staffPermResetToRole.
  ///
  /// In vi, this message translates to:
  /// **'Khôi phục theo vai trò'**
  String get staffPermResetToRole;

  /// No description provided for @staffPermSaving.
  ///
  /// In vi, this message translates to:
  /// **'Đang lưu…'**
  String get staffPermSaving;

  /// No description provided for @staffPermSaveCount.
  ///
  /// In vi, this message translates to:
  /// **'Lưu {count} thay đổi'**
  String staffPermSaveCount(int count);

  /// No description provided for @staffPermGroupAll.
  ///
  /// In vi, this message translates to:
  /// **'Có tất cả {total} quyền'**
  String staffPermGroupAll(int total);

  /// No description provided for @staffPermGroupNone.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có quyền nào trong {total} quyền'**
  String staffPermGroupNone(int total);

  /// No description provided for @staffPermGroupSome.
  ///
  /// In vi, this message translates to:
  /// **'Có {enabled}/{total} quyền'**
  String staffPermGroupSome(int enabled, int total);

  /// No description provided for @staffPermEnableGroup.
  ///
  /// In vi, this message translates to:
  /// **'Bật cả nhóm'**
  String get staffPermEnableGroup;

  /// No description provided for @staffPermDisableGroup.
  ///
  /// In vi, this message translates to:
  /// **'Tắt cả nhóm'**
  String get staffPermDisableGroup;

  /// No description provided for @staffPermCustomGrant.
  ///
  /// In vi, this message translates to:
  /// **'Thêm riêng cho nhân viên này'**
  String get staffPermCustomGrant;

  /// No description provided for @staffPermCustomDeny.
  ///
  /// In vi, this message translates to:
  /// **'Đã tắt riêng cho nhân viên này'**
  String get staffPermCustomDeny;

  /// No description provided for @staffPermUnsavedBadge.
  ///
  /// In vi, this message translates to:
  /// **'Chưa lưu'**
  String get staffPermUnsavedBadge;

  /// No description provided for @staffPermCannotGrant.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có quyền này nên không thể cấp cho người khác.'**
  String get staffPermCannotGrant;

  /// No description provided for @commonDiscardChanges.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ thay đổi'**
  String get commonDiscardChanges;

  /// No description provided for @authPhoneLabel.
  ///
  /// In vi, this message translates to:
  /// **'Số điện thoại'**
  String get authPhoneLabel;

  /// No description provided for @commonSortBy.
  ///
  /// In vi, this message translates to:
  /// **'Sắp xếp theo'**
  String get commonSortBy;

  /// No description provided for @commonOrder.
  ///
  /// In vi, this message translates to:
  /// **'Thứ tự'**
  String get commonOrder;

  /// No description provided for @commonAscending.
  ///
  /// In vi, this message translates to:
  /// **'Tăng dần'**
  String get commonAscending;

  /// No description provided for @commonDescending.
  ///
  /// In vi, this message translates to:
  /// **'Giảm dần'**
  String get commonDescending;

  /// No description provided for @commonAll.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả'**
  String get commonAll;

  /// No description provided for @commonReset.
  ///
  /// In vi, this message translates to:
  /// **'Đặt lại'**
  String get commonReset;

  /// No description provided for @commonApply.
  ///
  /// In vi, this message translates to:
  /// **'Áp dụng'**
  String get commonApply;

  /// No description provided for @reportGranularityDay.
  ///
  /// In vi, this message translates to:
  /// **'Theo ngày'**
  String get reportGranularityDay;

  /// No description provided for @reportGranularityMonth.
  ///
  /// In vi, this message translates to:
  /// **'Theo tháng'**
  String get reportGranularityMonth;

  /// No description provided for @reportSourceCashier.
  ///
  /// In vi, this message translates to:
  /// **'Thu ngân'**
  String get reportSourceCashier;

  /// No description provided for @reportSourceWaiter.
  ///
  /// In vi, this message translates to:
  /// **'Nhân viên'**
  String get reportSourceWaiter;

  /// No description provided for @reportSourceQrStatic.
  ///
  /// In vi, this message translates to:
  /// **'QR tĩnh'**
  String get reportSourceQrStatic;

  /// No description provided for @reportSourceQrTable.
  ///
  /// In vi, this message translates to:
  /// **'QR tại bàn'**
  String get reportSourceQrTable;

  /// No description provided for @reportPresetToday.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay'**
  String get reportPresetToday;

  /// No description provided for @reportPresetYesterday.
  ///
  /// In vi, this message translates to:
  /// **'Hôm qua'**
  String get reportPresetYesterday;

  /// No description provided for @reportPresetLast7Days.
  ///
  /// In vi, this message translates to:
  /// **'7 ngày qua'**
  String get reportPresetLast7Days;

  /// No description provided for @reportPresetLast30Days.
  ///
  /// In vi, this message translates to:
  /// **'30 ngày qua'**
  String get reportPresetLast30Days;

  /// No description provided for @reportPresetThisMonth.
  ///
  /// In vi, this message translates to:
  /// **'Tháng này'**
  String get reportPresetThisMonth;

  /// No description provided for @reportQuickSelect.
  ///
  /// In vi, this message translates to:
  /// **'Chọn nhanh'**
  String get reportQuickSelect;

  /// No description provided for @marginErrLoadReport.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được báo cáo. Vui lòng thử lại.'**
  String get marginErrLoadReport;

  /// No description provided for @marginNoAccessTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có quyền xem giá vốn và lãi tham chiếu.'**
  String get marginNoAccessTitle;

  /// No description provided for @marginNoAccessHint.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản cần quyền xem đơn, xem báo cáo chi tiết và nhà hàng cần các tính năng tương ứng trong gói đang hiệu lực.'**
  String get marginNoAccessHint;

  /// No description provided for @marginAccessDeniedDefault.
  ///
  /// In vi, this message translates to:
  /// **'Chưa thể truy cập báo cáo giá vốn.'**
  String get marginAccessDeniedDefault;

  /// No description provided for @marginRetryAccess.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra lại quyền truy cập'**
  String get marginRetryAccess;

  /// No description provided for @marginTabOverview.
  ///
  /// In vi, this message translates to:
  /// **'Tổng quan'**
  String get marginTabOverview;

  /// No description provided for @marginTabOrders.
  ///
  /// In vi, this message translates to:
  /// **'Đơn đối chiếu'**
  String get marginTabOrders;

  /// No description provided for @marginDisclaimer.
  ///
  /// In vi, this message translates to:
  /// **'Lãi tham chiếu dựa trên giá đã chốt khi nhận món, chưa phản ánh đầy đủ hao hụt, hoàn tiền và chi phí vận hành. Đây không phải giá vốn thực tế hay lợi nhuận ròng.'**
  String get marginDisclaimer;

  /// No description provided for @marginHeaderTimezone.
  ///
  /// In vi, this message translates to:
  /// **'Múi giờ: {tz}'**
  String marginHeaderTimezone(String tz);

  /// No description provided for @marginHeaderCurrency.
  ///
  /// In vi, this message translates to:
  /// **'Tiền tệ: {currency}'**
  String marginHeaderCurrency(String currency);

  /// No description provided for @marginHeaderGeneratedAt.
  ///
  /// In vi, this message translates to:
  /// **'Tạo lúc: {time}'**
  String marginHeaderGeneratedAt(String time);

  /// No description provided for @marginStaleNotice.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu lần tải trước. Cần cập nhật để đối soát kết quả mới nhất.'**
  String get marginStaleNotice;

  /// No description provided for @marginLoading.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải báo cáo…'**
  String get marginLoading;

  /// No description provided for @marginUnknownAmount.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định'**
  String get marginUnknownAmount;

  /// No description provided for @marginNotApplicable.
  ///
  /// In vi, this message translates to:
  /// **'Không áp dụng'**
  String get marginNotApplicable;

  /// No description provided for @marginCoverageComplete.
  ///
  /// In vi, this message translates to:
  /// **'Đủ giá vốn'**
  String get marginCoverageComplete;

  /// No description provided for @marginCoveragePartial.
  ///
  /// In vi, this message translates to:
  /// **'Một phần đủ giá vốn'**
  String get marginCoveragePartial;

  /// No description provided for @marginCoverageUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đủ giá vốn'**
  String get marginCoverageUnavailable;

  /// No description provided for @marginCoverageNoData.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có đơn hoàn tất'**
  String get marginCoverageNoData;

  /// No description provided for @marginFilterAllOrders.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả đơn'**
  String get marginFilterAllOrders;

  /// No description provided for @marginFilterMissingCost.
  ///
  /// In vi, this message translates to:
  /// **'Thiếu giá vốn'**
  String get marginFilterMissingCost;

  /// No description provided for @marginSortCompletedAt.
  ///
  /// In vi, this message translates to:
  /// **'Thời điểm hoàn tất'**
  String get marginSortCompletedAt;

  /// No description provided for @marginSortNetSales.
  ///
  /// In vi, this message translates to:
  /// **'Doanh số thuần'**
  String get marginSortNetSales;

  /// No description provided for @marginSortRefCost.
  ///
  /// In vi, this message translates to:
  /// **'Giá vốn tham chiếu'**
  String get marginSortRefCost;

  /// No description provided for @marginSortRefMargin.
  ///
  /// In vi, this message translates to:
  /// **'Lãi tham chiếu'**
  String get marginSortRefMargin;

  /// No description provided for @marginIssueIncomplete.
  ///
  /// In vi, this message translates to:
  /// **'Chưa cấu hình đủ giá vốn'**
  String get marginIssueIncomplete;

  /// No description provided for @marginIssueUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có nguồn giá vốn'**
  String get marginIssueUnavailable;

  /// No description provided for @marginIssueLegacy.
  ///
  /// In vi, this message translates to:
  /// **'Đơn cũ chưa có snapshot giá vốn'**
  String get marginIssueLegacy;

  /// No description provided for @marginIssueNoEligible.
  ///
  /// In vi, this message translates to:
  /// **'Không có dòng món được xét'**
  String get marginIssueNoEligible;

  /// No description provided for @marginIssueOther.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu giá vốn cần đối soát ({code})'**
  String marginIssueOther(String code);

  /// No description provided for @marginCoverageLevelTitle.
  ///
  /// In vi, this message translates to:
  /// **'Mức độ đủ giá vốn'**
  String get marginCoverageLevelTitle;

  /// No description provided for @marginCoveragePercentSemantics.
  ///
  /// In vi, this message translates to:
  /// **'Tỷ lệ đơn đủ giá vốn'**
  String get marginCoveragePercentSemantics;

  /// No description provided for @marginCoveragePercentLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tỷ lệ đơn đủ giá vốn: {percent}'**
  String marginCoveragePercentLabel(String percent);

  /// No description provided for @marginCoverageCounts.
  ///
  /// In vi, this message translates to:
  /// **'Đủ giá vốn: {costed} · Bị loại: {excluded}'**
  String marginCoverageCounts(int costed, int excluded);

  /// No description provided for @marginCoveragePartialNote.
  ///
  /// In vi, this message translates to:
  /// **'Đơn thiếu giá vốn vẫn thuộc tổng toàn bộ đơn, nhưng không được tính vào lãi tham chiếu.'**
  String get marginCoveragePartialNote;

  /// No description provided for @marginCoverageNoDataNote.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có đơn hoàn tất trong bộ lọc này. Các tổng bằng 0 và tỷ lệ không áp dụng.'**
  String get marginCoverageNoDataNote;

  /// No description provided for @marginIssueChipText.
  ///
  /// In vi, this message translates to:
  /// **'{label} · {orders} đơn · {items} dòng'**
  String marginIssueChipText(String label, int orders, int items);

  /// No description provided for @marginMultipleIssuesNote.
  ///
  /// In vi, this message translates to:
  /// **'Một đơn có thể có nhiều nguyên nhân; không cộng số đơn ở các nguyên nhân với nhau.'**
  String get marginMultipleIssuesNote;

  /// No description provided for @marginViewMissingCostBtn.
  ///
  /// In vi, this message translates to:
  /// **'Xem đơn thiếu giá vốn'**
  String get marginViewMissingCostBtn;

  /// No description provided for @marginDateRangeHelp.
  ///
  /// In vi, this message translates to:
  /// **'Chọn khoảng ngày hoàn tất (tối đa 366 ngày)'**
  String get marginDateRangeHelp;

  /// No description provided for @marginDateRangeDisplay.
  ///
  /// In vi, this message translates to:
  /// **'{from} – {to} ({days} ngày)'**
  String marginDateRangeDisplay(String from, String to, int days);

  /// No description provided for @marginCurrencyLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mã tiền tệ'**
  String get marginCurrencyLabel;

  /// No description provided for @marginCurrencyHint.
  ///
  /// In vi, this message translates to:
  /// **'Mặc định nhà hàng'**
  String get marginCurrencyHint;

  /// No description provided for @marginServiceTypeLabel.
  ///
  /// In vi, this message translates to:
  /// **'Loại phục vụ'**
  String get marginServiceTypeLabel;

  /// No description provided for @marginSourceChannelLabel.
  ///
  /// In vi, this message translates to:
  /// **'Kênh tạo đơn'**
  String get marginSourceChannelLabel;

  /// No description provided for @marginMoreFilters.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc khác'**
  String get marginMoreFilters;

  /// No description provided for @marginMoreFiltersCount.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc khác ({count} đang chọn)'**
  String marginMoreFiltersCount(int count);

  /// No description provided for @marginDirtyFilters.
  ///
  /// In vi, this message translates to:
  /// **'Có thay đổi chưa áp dụng'**
  String get marginDirtyFilters;

  /// No description provided for @marginDirectionDescTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Đang giảm dần · bấm để tăng dần'**
  String get marginDirectionDescTooltip;

  /// No description provided for @marginDirectionAscTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Đang tăng dần · bấm để giảm dần'**
  String get marginDirectionAscTooltip;

  /// No description provided for @marginOrdersCardTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đơn đối chiếu ({currency})'**
  String marginOrdersCardTitle(String currency);

  /// No description provided for @marginOrdersCountRange.
  ///
  /// In vi, this message translates to:
  /// **'{count} đơn · {from} – {to}'**
  String marginOrdersCountRange(int count, String from, String to);

  /// No description provided for @marginOrdersEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không có đơn phù hợp với bộ lọc này.'**
  String get marginOrdersEmpty;

  /// No description provided for @marginOrdersShowingAll.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị tất cả {count} đơn'**
  String marginOrdersShowingAll(int count);

  /// No description provided for @marginColOrderCompleted.
  ///
  /// In vi, this message translates to:
  /// **'Đơn / Hoàn tất'**
  String get marginColOrderCompleted;

  /// No description provided for @marginColServiceSource.
  ///
  /// In vi, this message translates to:
  /// **'Phục vụ / Nguồn'**
  String get marginColServiceSource;

  /// No description provided for @marginColCost.
  ///
  /// In vi, this message translates to:
  /// **'Giá vốn'**
  String get marginColCost;

  /// No description provided for @marginColMarginRate.
  ///
  /// In vi, this message translates to:
  /// **'Tỷ lệ lãi'**
  String get marginColMarginRate;

  /// No description provided for @marginColCoverage.
  ///
  /// In vi, this message translates to:
  /// **'Độ đủ giá vốn'**
  String get marginColCoverage;

  /// No description provided for @marginReconcileDetailBtn.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết đối chiếu'**
  String get marginReconcileDetailBtn;

  /// No description provided for @marginDetailTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đối chiếu {code}'**
  String marginDetailTitle(String code);

  /// No description provided for @marginDetailCompletedAt.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn tất: {time}'**
  String marginDetailCompletedAt(String time);

  /// No description provided for @marginDetailCostedLines.
  ///
  /// In vi, this message translates to:
  /// **'Dòng đủ giá vốn: {costed}/{eligible} dòng được xét.'**
  String marginDetailCostedLines(int costed, int eligible);

  /// No description provided for @marginDetailSalesStructure.
  ///
  /// In vi, this message translates to:
  /// **'Cơ cấu doanh số'**
  String get marginDetailSalesStructure;

  /// No description provided for @marginDetailCostAndMargin.
  ///
  /// In vi, this message translates to:
  /// **'Giá vốn & lãi tham chiếu'**
  String get marginDetailCostAndMargin;

  /// No description provided for @marginDetailMinusRefCost.
  ///
  /// In vi, this message translates to:
  /// **'− Giá vốn tham chiếu'**
  String get marginDetailMinusRefCost;

  /// No description provided for @marginDetailEqRefMargin.
  ///
  /// In vi, this message translates to:
  /// **'= Lãi tham chiếu'**
  String get marginDetailEqRefMargin;

  /// No description provided for @marginDetailMissingCauses.
  ///
  /// In vi, this message translates to:
  /// **'Nguyên nhân thiếu giá vốn'**
  String get marginDetailMissingCauses;

  /// No description provided for @marginDetailIssueLines.
  ///
  /// In vi, this message translates to:
  /// **'{code} · {items} dòng'**
  String marginDetailIssueLines(String code, int items);

  /// No description provided for @marginDetailSnapshotNote.
  ///
  /// In vi, this message translates to:
  /// **'Giá tham chiếu được chốt khi nhận món. Thay đổi giá hiện tại không bổ sung lại dữ liệu giá vốn cho đơn cũ.'**
  String get marginDetailSnapshotNote;

  /// No description provided for @marginSeriesTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xu hướng nhóm đủ giá vốn ({currency})'**
  String marginSeriesTitle(String currency);

  /// No description provided for @marginSeriesViewChart.
  ///
  /// In vi, this message translates to:
  /// **'Xem biểu đồ'**
  String get marginSeriesViewChart;

  /// No description provided for @marginSeriesViewTable.
  ///
  /// In vi, this message translates to:
  /// **'Xem bảng'**
  String get marginSeriesViewTable;

  /// No description provided for @marginSeriesEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có dữ liệu xu hướng trong kỳ này.'**
  String get marginSeriesEmpty;

  /// No description provided for @marginSeriesFooterNote.
  ///
  /// In vi, this message translates to:
  /// **'Tỷ lệ tổng nằm ở phần Tổng quan; không lấy trung bình tỷ lệ các kỳ.'**
  String get marginSeriesFooterNote;

  /// No description provided for @marginSeriesChartSemantics.
  ///
  /// In vi, this message translates to:
  /// **'Biểu đồ giá vốn và lãi tham chiếu. Chọn Xem bảng để đọc từng kỳ.'**
  String get marginSeriesChartSemantics;

  /// No description provided for @marginSeriesTouchHint.
  ///
  /// In vi, this message translates to:
  /// **'Chạm hoặc rê chuột lên biểu đồ để xem từng kỳ.'**
  String get marginSeriesTouchHint;

  /// No description provided for @marginSeriesMonthLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tháng {bucket}'**
  String marginSeriesMonthLabel(String bucket);

  /// No description provided for @marginSeriesDayLabel.
  ///
  /// In vi, this message translates to:
  /// **'Ngày {date}'**
  String marginSeriesDayLabel(String date);

  /// No description provided for @marginSeriesDetailCounts.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn tất: {completed} đơn · Đủ giá vốn: {costed} đơn'**
  String marginSeriesDetailCounts(int completed, int costed);

  /// No description provided for @marginSeriesPeriodRate.
  ///
  /// In vi, this message translates to:
  /// **'Tỷ lệ lãi của kỳ'**
  String get marginSeriesPeriodRate;

  /// No description provided for @marginSeriesColPeriod.
  ///
  /// In vi, this message translates to:
  /// **'Kỳ'**
  String get marginSeriesColPeriod;

  /// No description provided for @marginSeriesColCostedCompleted.
  ///
  /// In vi, this message translates to:
  /// **'Đủ giá / hoàn tất'**
  String get marginSeriesColCostedCompleted;

  /// No description provided for @marginSummaryCoveredTitle.
  ///
  /// In vi, this message translates to:
  /// **'Các đơn đủ giá vốn'**
  String get marginSummaryCoveredTitle;

  /// No description provided for @marginSummaryCoveredSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ tính những đơn có đủ giá vốn của mọi dòng món không hủy.'**
  String get marginSummaryCoveredSubtitle;

  /// No description provided for @marginSummaryCoveredNetSales.
  ///
  /// In vi, this message translates to:
  /// **'Doanh số thuần đủ giá vốn'**
  String get marginSummaryCoveredNetSales;

  /// No description provided for @marginSummaryCoveredOrderCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} đơn đủ giá vốn'**
  String marginSummaryCoveredOrderCount(int count);

  /// No description provided for @marginSummaryCoveredNetSalesTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tiền hàng trừ giảm giá của các đơn đủ giá vốn, chưa gồm thuế và phí phục vụ.'**
  String get marginSummaryCoveredNetSalesTooltip;

  /// No description provided for @marginSummaryRefCostTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tổng giá vốn đã chốt khi nhận món, không tính lại theo giá hiện tại.'**
  String get marginSummaryRefCostTooltip;

  /// No description provided for @marginSummaryRefMarginTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Doanh số thuần đủ giá vốn trừ giá vốn tham chiếu.'**
  String get marginSummaryRefMarginTooltip;

  /// No description provided for @marginSummaryRefMarginRateTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tỷ lệ lãi tham chiếu'**
  String get marginSummaryRefMarginRateTitle;

  /// No description provided for @marginSummaryRefMarginRateTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Lãi chia doanh số thuần của cùng nhóm đơn đủ giá vốn, do máy chủ tính.'**
  String get marginSummaryRefMarginRateTooltip;

  /// No description provided for @marginSummaryAllCompletedTitle.
  ///
  /// In vi, this message translates to:
  /// **'Toàn bộ đơn hoàn tất'**
  String get marginSummaryAllCompletedTitle;

  /// No description provided for @marginSummaryAllCompletedSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Gồm cả đơn thiếu giá vốn; dùng để đối chiếu doanh số.'**
  String get marginSummaryAllCompletedSubtitle;

  /// No description provided for @marginSummaryNetSalesTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tiền hàng trừ giảm giá, chưa gồm thuế và phí phục vụ.'**
  String get marginSummaryNetSalesTooltip;

  /// No description provided for @marginSummaryGrossSalesTitle.
  ///
  /// In vi, this message translates to:
  /// **'Doanh số gồm thuế/phí'**
  String get marginSummaryGrossSalesTitle;

  /// No description provided for @marginSummaryGrossSalesTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Doanh số thuần cộng thuế và phí phục vụ.'**
  String get marginSummaryGrossSalesTooltip;

  /// No description provided for @marginSummarySalesBreakdownTile.
  ///
  /// In vi, this message translates to:
  /// **'Cơ cấu doanh số toàn bộ đơn'**
  String get marginSummarySalesBreakdownTile;

  /// No description provided for @marginBreakdownSubtotal.
  ///
  /// In vi, this message translates to:
  /// **'Tiền hàng'**
  String get marginBreakdownSubtotal;

  /// No description provided for @marginBreakdownMinusDiscount.
  ///
  /// In vi, this message translates to:
  /// **'− Giảm giá'**
  String get marginBreakdownMinusDiscount;

  /// No description provided for @marginBreakdownEqNetSales.
  ///
  /// In vi, this message translates to:
  /// **'= Doanh số thuần'**
  String get marginBreakdownEqNetSales;

  /// No description provided for @marginBreakdownPlusTax.
  ///
  /// In vi, this message translates to:
  /// **'+ Thuế'**
  String get marginBreakdownPlusTax;

  /// No description provided for @marginBreakdownPlusServiceCharge.
  ///
  /// In vi, this message translates to:
  /// **'+ Phí phục vụ'**
  String get marginBreakdownPlusServiceCharge;

  /// No description provided for @marginBreakdownEqGrossSales.
  ///
  /// In vi, this message translates to:
  /// **'= Doanh số gồm thuế/phí'**
  String get marginBreakdownEqGrossSales;

  /// No description provided for @reportDailySubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Theo dõi tình hình thu tiền và doanh số theo từng ngày lịch'**
  String get reportDailySubtitle;

  /// No description provided for @reportGeneratedAt.
  ///
  /// In vi, this message translates to:
  /// **'Tạo lúc {time}'**
  String reportGeneratedAt(String time);

  /// No description provided for @reportCollectedTooltipDaily.
  ///
  /// In vi, this message translates to:
  /// **'Tổng tiền các giao dịch thanh toán SUCCESS theo thời điểm thu (paidAt) trong ngày.'**
  String get reportCollectedTooltipDaily;

  /// No description provided for @reportCollectedTooltipRange.
  ///
  /// In vi, this message translates to:
  /// **'Tổng tiền các giao dịch thanh toán SUCCESS theo thời điểm thu (paidAt) trong khoảng.'**
  String get reportCollectedTooltipRange;

  /// No description provided for @reportCompletedSalesTitle.
  ///
  /// In vi, this message translates to:
  /// **'Doanh số đơn hoàn tất'**
  String get reportCompletedSalesTitle;

  /// No description provided for @reportCompletedSalesTooltipDaily.
  ///
  /// In vi, this message translates to:
  /// **'Tổng giá trị các đơn COMPLETED theo thời điểm hoàn tất (completedAt) trong ngày.'**
  String get reportCompletedSalesTooltipDaily;

  /// No description provided for @reportCompletedSalesTooltipRange.
  ///
  /// In vi, this message translates to:
  /// **'Tổng giá trị các đơn COMPLETED theo thời điểm hoàn tất (completedAt) trong khoảng.'**
  String get reportCompletedSalesTooltipRange;

  /// No description provided for @reportCompletedCountText.
  ///
  /// In vi, this message translates to:
  /// **'{count} đơn hoàn tất'**
  String reportCompletedCountText(int count);

  /// No description provided for @reportCompletedOrdersTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Số lượng đơn COMPLETED theo completedAt.'**
  String get reportCompletedOrdersTooltip;

  /// No description provided for @reportCreatedCancelledDaily.
  ///
  /// In vi, this message translates to:
  /// **'Khởi tạo: {created} | Đã hủy: {cancelled}'**
  String reportCreatedCancelledDaily(int created, int cancelled);

  /// No description provided for @reportCreatedCancelledRange.
  ///
  /// In vi, this message translates to:
  /// **'Khởi tạo: {created} · Đã hủy: {cancelled}'**
  String reportCreatedCancelledRange(int created, int cancelled);

  /// No description provided for @reportAvgCompletedOrderTitle.
  ///
  /// In vi, this message translates to:
  /// **'Giá trị TB / đơn hoàn tất'**
  String get reportAvgCompletedOrderTitle;

  /// No description provided for @reportAvgCompletedOrderTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Giá trị trung bình của mỗi đơn hoàn tất do backend tính toán.'**
  String get reportAvgCompletedOrderTooltip;

  /// No description provided for @reportPaidOrdersCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} đơn có phát sinh thu tiền'**
  String reportPaidOrdersCount(int count);

  /// No description provided for @reportDailyLoadFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không thể tải báo cáo doanh thu ngày'**
  String get reportDailyLoadFailed;

  /// No description provided for @reportTabTopItems.
  ///
  /// In vi, this message translates to:
  /// **'Món bán chạy'**
  String get reportTabTopItems;

  /// No description provided for @reportDaysCountDot.
  ///
  /// In vi, this message translates to:
  /// **' · {days} ngày'**
  String reportDaysCountDot(int days);

  /// No description provided for @reportAllServiceTypes.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả loại phục vụ'**
  String get reportAllServiceTypes;

  /// No description provided for @reportAllChannels.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả kênh'**
  String get reportAllChannels;

  /// No description provided for @reportFilterBtn.
  ///
  /// In vi, this message translates to:
  /// **'Lọc'**
  String get reportFilterBtn;

  /// No description provided for @reportErrLoadSummary.
  ///
  /// In vi, this message translates to:
  /// **'Lỗi tải tổng quan doanh thu'**
  String get reportErrLoadSummary;

  /// No description provided for @reportErrLoadSeries.
  ///
  /// In vi, this message translates to:
  /// **'Lỗi tải biểu đồ xu hướng'**
  String get reportErrLoadSeries;

  /// No description provided for @reportErrLoadPayments.
  ///
  /// In vi, this message translates to:
  /// **'Lỗi tải phương thức thanh toán'**
  String get reportErrLoadPayments;

  /// No description provided for @reportErrLoadTopItems.
  ///
  /// In vi, this message translates to:
  /// **'Lỗi tải danh sách món bán chạy'**
  String get reportErrLoadTopItems;

  /// No description provided for @reportErrLoadOrders.
  ///
  /// In vi, this message translates to:
  /// **'Lỗi tải danh sách đơn đối chiếu'**
  String get reportErrLoadOrders;

  /// No description provided for @reportBreakdownTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cấu thành doanh số đơn hoàn tất'**
  String get reportBreakdownTitle;

  /// No description provided for @reportBreakdownDiscount.
  ///
  /// In vi, this message translates to:
  /// **'Giảm giá'**
  String get reportBreakdownDiscount;

  /// No description provided for @reportBreakdownTax.
  ///
  /// In vi, this message translates to:
  /// **'Thuế'**
  String get reportBreakdownTax;

  /// No description provided for @reportBreakdownServiceCharge.
  ///
  /// In vi, this message translates to:
  /// **'Phí dịch vụ'**
  String get reportBreakdownServiceCharge;

  /// No description provided for @reportBreakdownAvgTitle.
  ///
  /// In vi, this message translates to:
  /// **'Giá trị trung bình / đơn hoàn tất'**
  String get reportBreakdownAvgTitle;

  /// No description provided for @reportBreakdownAvgFormula.
  ///
  /// In vi, this message translates to:
  /// **'= Doanh số đơn hoàn tất ÷ {count} đơn'**
  String reportBreakdownAvgFormula(int count);

  /// No description provided for @reportPaymentsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tiền đã thu theo phương thức'**
  String get reportPaymentsTitle;

  /// No description provided for @reportPaymentsEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có phát sinh thu tiền'**
  String get reportPaymentsEmpty;

  /// No description provided for @reportPaymentCash.
  ///
  /// In vi, this message translates to:
  /// **'Tiền mặt'**
  String get reportPaymentCash;

  /// No description provided for @reportPaymentTransfer.
  ///
  /// In vi, this message translates to:
  /// **'Chuyển khoản'**
  String get reportPaymentTransfer;

  /// No description provided for @reportDailyDefaultToday.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay (mặc định)'**
  String get reportDailyDefaultToday;

  /// No description provided for @reportServiceTypeAll.
  ///
  /// In vi, this message translates to:
  /// **'Loại phục vụ: Tất cả'**
  String get reportServiceTypeAll;

  /// No description provided for @reportServiceDineInFull.
  ///
  /// In vi, this message translates to:
  /// **'Ăn tại bàn'**
  String get reportServiceDineInFull;

  /// No description provided for @reportSourceChannelAll.
  ///
  /// In vi, this message translates to:
  /// **'Kênh tạo: Tất cả'**
  String get reportSourceChannelAll;

  /// No description provided for @reportSourceWaiterAlt.
  ///
  /// In vi, this message translates to:
  /// **'Phục vụ'**
  String get reportSourceWaiterAlt;

  /// No description provided for @reportSourceQrTableAlt.
  ///
  /// In vi, this message translates to:
  /// **'QR bàn'**
  String get reportSourceQrTableAlt;

  /// No description provided for @reportReloadTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại'**
  String get reportReloadTooltip;

  /// No description provided for @reportFilterTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc báo cáo'**
  String get reportFilterTitle;

  /// No description provided for @reportFilterCloseBarrier.
  ///
  /// In vi, this message translates to:
  /// **'Đóng bộ lọc'**
  String get reportFilterCloseBarrier;

  /// No description provided for @reportFilterDateRange.
  ///
  /// In vi, this message translates to:
  /// **'Khoảng thời gian'**
  String get reportFilterDateRange;

  /// No description provided for @reportFilterDateRangeValue.
  ///
  /// In vi, this message translates to:
  /// **'{from} - {to} ({days} ngày)'**
  String reportFilterDateRangeValue(String from, String to, int days);

  /// No description provided for @reportFilterChannelLabel.
  ///
  /// In vi, this message translates to:
  /// **'Kênh tạo'**
  String get reportFilterChannelLabel;

  /// No description provided for @reportFilterMaxDaysError.
  ///
  /// In vi, this message translates to:
  /// **'Khoảng ngày không được vượt quá 366 ngày.'**
  String get reportFilterMaxDaysError;

  /// No description provided for @reportBasisCreated.
  ///
  /// In vi, this message translates to:
  /// **'Cơ sở: Ngày tạo đơn'**
  String get reportBasisCreated;

  /// No description provided for @reportBasisCompleted.
  ///
  /// In vi, this message translates to:
  /// **'Cơ sở: Ngày hoàn tất'**
  String get reportBasisCompleted;

  /// No description provided for @reportBasisCancelled.
  ///
  /// In vi, this message translates to:
  /// **'Cơ sở: Ngày hủy đơn'**
  String get reportBasisCancelled;

  /// No description provided for @reportBasisPaid.
  ///
  /// In vi, this message translates to:
  /// **'Cơ sở: Ngày thu tiền'**
  String get reportBasisPaid;

  /// No description provided for @reportOrderStatusAll.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái đơn: Tất cả'**
  String get reportOrderStatusAll;

  /// No description provided for @reportPaymentStatusAll.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán: Tất cả'**
  String get reportPaymentStatusAll;

  /// No description provided for @reportPaymentUnpaid.
  ///
  /// In vi, this message translates to:
  /// **'Chưa thanh toán'**
  String get reportPaymentUnpaid;

  /// No description provided for @reportPaymentPartial.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán 1 phần'**
  String get reportPaymentPartial;

  /// No description provided for @reportPaymentPaidFull.
  ///
  /// In vi, this message translates to:
  /// **'Đã thanh toán đủ'**
  String get reportPaymentPaidFull;

  /// No description provided for @reportPaymentPartialRefund.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn tiền 1 phần'**
  String get reportPaymentPartialRefund;

  /// No description provided for @reportPaymentRefunded.
  ///
  /// In vi, this message translates to:
  /// **'Đã hoàn tiền'**
  String get reportPaymentRefunded;

  /// No description provided for @reportSortEventAt.
  ///
  /// In vi, this message translates to:
  /// **'Sắp: Mốc sự kiện'**
  String get reportSortEventAt;

  /// No description provided for @reportSortTotalAmount.
  ///
  /// In vi, this message translates to:
  /// **'Sắp: Tổng giá trị'**
  String get reportSortTotalAmount;

  /// No description provided for @reportSortDescTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Mới nhất / Lớn nhất trước'**
  String get reportSortDescTooltip;

  /// No description provided for @reportSortAscTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Cũ nhất / Nhỏ nhất trước'**
  String get reportSortAscTooltip;

  /// No description provided for @reportOrdersEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không có đơn đối chiếu nào thỏa mãn điều kiện lọc.'**
  String get reportOrdersEmpty;

  /// No description provided for @reportStatusOnlyCompleted.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái: Hoàn tất'**
  String get reportStatusOnlyCompleted;

  /// No description provided for @reportStatusOnlyCancelled.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái: Đã hủy'**
  String get reportStatusOnlyCancelled;

  /// No description provided for @reportStatusOpenFull.
  ///
  /// In vi, this message translates to:
  /// **'Mới tạo (Open)'**
  String get reportStatusOpenFull;

  /// No description provided for @reportStatusOpen.
  ///
  /// In vi, this message translates to:
  /// **'Mới tạo'**
  String get reportStatusOpen;

  /// No description provided for @reportStatusConfirmed.
  ///
  /// In vi, this message translates to:
  /// **'Đã xác nhận'**
  String get reportStatusConfirmed;

  /// No description provided for @reportStatusPreparing.
  ///
  /// In vi, this message translates to:
  /// **'Đang chế biến'**
  String get reportStatusPreparing;

  /// No description provided for @reportStatusReady.
  ///
  /// In vi, this message translates to:
  /// **'Sẵn sàng'**
  String get reportStatusReady;

  /// No description provided for @reportStatusServed.
  ///
  /// In vi, this message translates to:
  /// **'Đã phục vụ'**
  String get reportStatusServed;

  /// No description provided for @reportStatusCompleted.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn tất'**
  String get reportStatusCompleted;

  /// No description provided for @reportStatusCancelled.
  ///
  /// In vi, this message translates to:
  /// **'Đã hủy'**
  String get reportStatusCancelled;

  /// No description provided for @reportColOrderCode.
  ///
  /// In vi, this message translates to:
  /// **'Mã đơn'**
  String get reportColOrderCode;

  /// No description provided for @reportColType.
  ///
  /// In vi, this message translates to:
  /// **'Loại'**
  String get reportColType;

  /// No description provided for @reportColChannel.
  ///
  /// In vi, this message translates to:
  /// **'Kênh'**
  String get reportColChannel;

  /// No description provided for @reportColPayment.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán'**
  String get reportColPayment;

  /// No description provided for @reportColTotalAmount.
  ///
  /// In vi, this message translates to:
  /// **'Tổng giá trị'**
  String get reportColTotalAmount;

  /// No description provided for @reportColCollectedInRange.
  ///
  /// In vi, this message translates to:
  /// **'Tiền thu trong kỳ'**
  String get reportColCollectedInRange;

  /// No description provided for @reportColActions.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác'**
  String get reportColActions;

  /// No description provided for @reportViewOrderDetailTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Xem chi tiết đơn'**
  String get reportViewOrderDetailTooltip;

  /// No description provided for @reportMobileTotalOrder.
  ///
  /// In vi, this message translates to:
  /// **'Tổng đơn: {amount}'**
  String reportMobileTotalOrder(String amount);

  /// No description provided for @reportMobileCollectedInRange.
  ///
  /// In vi, this message translates to:
  /// **'Thu trong kỳ: {amount}'**
  String reportMobileCollectedInRange(String amount);

  /// No description provided for @reportPayBadgePartial.
  ///
  /// In vi, this message translates to:
  /// **'Một phần'**
  String get reportPayBadgePartial;

  /// No description provided for @reportPayBadgePaid.
  ///
  /// In vi, this message translates to:
  /// **'Đã thanh toán'**
  String get reportPayBadgePaid;

  /// No description provided for @reportPayBadgePartialRefund.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn một phần'**
  String get reportPayBadgePartialRefund;

  /// No description provided for @reportEventCreated.
  ///
  /// In vi, this message translates to:
  /// **'Thời điểm tạo'**
  String get reportEventCreated;

  /// No description provided for @reportEventCompleted.
  ///
  /// In vi, this message translates to:
  /// **'Thời điểm hoàn tất'**
  String get reportEventCompleted;

  /// No description provided for @reportEventCancelled.
  ///
  /// In vi, this message translates to:
  /// **'Thời điểm hủy'**
  String get reportEventCancelled;

  /// No description provided for @reportEventPaid.
  ///
  /// In vi, this message translates to:
  /// **'Thu tiền gần nhất'**
  String get reportEventPaid;

  /// No description provided for @reportSeriesTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xu hướng doanh thu ({currency})'**
  String reportSeriesTitle(String currency);

  /// No description provided for @reportSeriesViewTableTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Xem dạng bảng'**
  String get reportSeriesViewTableTooltip;

  /// No description provided for @reportSeriesCompletedSales.
  ///
  /// In vi, this message translates to:
  /// **'Doanh số hoàn tất'**
  String get reportSeriesCompletedSales;

  /// No description provided for @reportSeriesEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không có dữ liệu trong khoảng thời gian này.'**
  String get reportSeriesEmpty;

  /// No description provided for @reportSeriesCollectedColon.
  ///
  /// In vi, this message translates to:
  /// **'Tiền đã thu: '**
  String get reportSeriesCollectedColon;

  /// No description provided for @reportSeriesCompletedColon.
  ///
  /// In vi, this message translates to:
  /// **'Doanh số hoàn tất: '**
  String get reportSeriesCompletedColon;

  /// No description provided for @reportSeriesColTime.
  ///
  /// In vi, this message translates to:
  /// **'Mốc thời gian'**
  String get reportSeriesColTime;

  /// No description provided for @reportSeriesColPayments.
  ///
  /// In vi, this message translates to:
  /// **'Giao dịch'**
  String get reportSeriesColPayments;

  /// No description provided for @reportTopItemsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Món bán chạy ({currency})'**
  String reportTopItemsTitle(String currency);

  /// No description provided for @reportTopItemsSortSales.
  ///
  /// In vi, this message translates to:
  /// **'Sắp theo: Tiền bán món'**
  String get reportTopItemsSortSales;

  /// No description provided for @reportTopItemsSortQty.
  ///
  /// In vi, this message translates to:
  /// **'Sắp theo: Số lượng'**
  String get reportTopItemsSortQty;

  /// No description provided for @reportTopItemsDescTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Giảm dần (Cao -> Thấp)'**
  String get reportTopItemsDescTooltip;

  /// No description provided for @reportTopItemsAscTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tăng dần (Thấp -> Cao)'**
  String get reportTopItemsAscTooltip;

  /// No description provided for @reportTopItemsEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không có món nào bán được trong khoảng này.'**
  String get reportTopItemsEmpty;

  /// No description provided for @reportTopItemsShowingAll.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị tất cả {count} món'**
  String reportTopItemsShowingAll(int count);

  /// No description provided for @reportTopItemsDisclaimer.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ tính món trong các đơn hoàn tất. Tiền bán món không phải lợi nhuận.'**
  String get reportTopItemsDisclaimer;

  /// No description provided for @reportTopItemsColName.
  ///
  /// In vi, this message translates to:
  /// **'Tên món'**
  String get reportTopItemsColName;

  /// No description provided for @reportTopItemsColUnit.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị'**
  String get reportTopItemsColUnit;

  /// No description provided for @reportTopItemsColQty.
  ///
  /// In vi, this message translates to:
  /// **'Số lượng bán'**
  String get reportTopItemsColQty;

  /// No description provided for @reportTopItemsColSales.
  ///
  /// In vi, this message translates to:
  /// **'Tiền bán món'**
  String get reportTopItemsColSales;

  /// No description provided for @reportTopItemsColOrderCount.
  ///
  /// In vi, this message translates to:
  /// **'Số đơn có món'**
  String get reportTopItemsColOrderCount;

  /// No description provided for @reportTopItemsOrderCountVal.
  ///
  /// In vi, this message translates to:
  /// **'{count} đơn'**
  String reportTopItemsOrderCountVal(int count);

  /// No description provided for @reportTopItemsMobileSold.
  ///
  /// In vi, this message translates to:
  /// **'Đã bán: {qty} {unit} ({orders} đơn)'**
  String reportTopItemsMobileSold(String qty, String unit, int orders);

  /// No description provided for @cashbookErrLoad.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được sổ thu chi. Vui lòng thử lại.'**
  String get cashbookErrLoad;

  /// No description provided for @cashbookNoAccess.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có quyền xem sổ thu chi. Tài khoản cần quyền xem sổ thu chi và gói đang hiệu lực có báo cáo chi tiết.'**
  String get cashbookNoAccess;

  /// No description provided for @cashbookRecordExpenseTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ghi nhận khoản chi'**
  String get cashbookRecordExpenseTitle;

  /// No description provided for @cashbookTimezonePrefix.
  ///
  /// In vi, this message translates to:
  /// **'Giờ {tz}'**
  String cashbookTimezonePrefix(String tz);

  /// No description provided for @cashbookEntryIncome.
  ///
  /// In vi, this message translates to:
  /// **'Thu'**
  String get cashbookEntryIncome;

  /// No description provided for @cashbookEntryExpense.
  ///
  /// In vi, this message translates to:
  /// **'Chi'**
  String get cashbookEntryExpense;

  /// No description provided for @cashbookStatusPosted.
  ///
  /// In vi, this message translates to:
  /// **'Hiệu lực'**
  String get cashbookStatusPosted;

  /// No description provided for @cashbookStatusVoided.
  ///
  /// In vi, this message translates to:
  /// **'Đã hủy'**
  String get cashbookStatusVoided;

  /// No description provided for @cashbookUnknownCurrencyBadge.
  ///
  /// In vi, this message translates to:
  /// **'Chưa rõ tiền tệ'**
  String get cashbookUnknownCurrencyBadge;

  /// No description provided for @cashbookPagerRowsHint.
  ///
  /// In vi, this message translates to:
  /// **'Số dòng'**
  String get cashbookPagerRowsHint;

  /// No description provided for @cashbookPagerRowsItem.
  ///
  /// In vi, this message translates to:
  /// **'{size} dòng'**
  String cashbookPagerRowsItem(int size);

  /// No description provided for @cashbookPagerPrev.
  ///
  /// In vi, this message translates to:
  /// **'Trang trước'**
  String get cashbookPagerPrev;

  /// No description provided for @cashbookPagerNext.
  ///
  /// In vi, this message translates to:
  /// **'Trang sau'**
  String get cashbookPagerNext;

  /// No description provided for @cashbookClearSearch.
  ///
  /// In vi, this message translates to:
  /// **'Xóa tìm kiếm'**
  String get cashbookClearSearch;

  /// No description provided for @cashbookFilterTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc sổ thu chi'**
  String get cashbookFilterTitle;

  /// No description provided for @cashbookPresetLastMonth.
  ///
  /// In vi, this message translates to:
  /// **'Tháng trước'**
  String get cashbookPresetLastMonth;

  /// No description provided for @cashbookRangeWithDays.
  ///
  /// In vi, this message translates to:
  /// **'{range} ({days} ngày)'**
  String cashbookRangeWithDays(String range, int days);

  /// No description provided for @cashbookDateRangeHelper.
  ///
  /// In vi, this message translates to:
  /// **'Theo ngày của nhà hàng, tối đa 366 ngày.'**
  String get cashbookDateRangeHelper;

  /// No description provided for @cashbookCurrencySection.
  ///
  /// In vi, this message translates to:
  /// **'Tiền tệ'**
  String get cashbookCurrencySection;

  /// No description provided for @cashbookCurrencyHelper.
  ///
  /// In vi, this message translates to:
  /// **'Để trống để dùng tiền tệ hiện tại của nhà hàng.'**
  String get cashbookCurrencyHelper;

  /// No description provided for @cashbookEntriesCardTitle.
  ///
  /// In vi, this message translates to:
  /// **'Giao dịch thu chi'**
  String get cashbookEntriesCardTitle;

  /// No description provided for @cashbookEntriesCardSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Thu từ thanh toán thành công và phiếu chi còn hiệu lực'**
  String get cashbookEntriesCardSubtitle;

  /// No description provided for @cashbookEntriesShowingAll.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị tất cả {count} giao dịch'**
  String cashbookEntriesShowingAll(int count);

  /// No description provided for @cashbookSourceOrderFallback.
  ///
  /// In vi, this message translates to:
  /// **'Đơn hàng'**
  String get cashbookSourceOrderFallback;

  /// No description provided for @cashbookSourceReceiptFallback.
  ///
  /// In vi, this message translates to:
  /// **'Phiếu nhập'**
  String get cashbookSourceReceiptFallback;

  /// No description provided for @cashbookCategoryLabel.
  ///
  /// In vi, this message translates to:
  /// **'Danh mục'**
  String get cashbookCategoryLabel;

  /// No description provided for @cashbookAllCategories.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả danh mục'**
  String get cashbookAllCategories;

  /// No description provided for @cashbookMethodLabel.
  ///
  /// In vi, this message translates to:
  /// **'Phương thức'**
  String get cashbookMethodLabel;

  /// No description provided for @cashbookSearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm mã (OD, PG, PC), người nhận, ghi chú…'**
  String get cashbookSearchHint;

  /// No description provided for @cashbookClearFilterBtn.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ lọc'**
  String get cashbookClearFilterBtn;

  /// No description provided for @cashbookFilterEntriesTitle.
  ///
  /// In vi, this message translates to:
  /// **'Lọc giao dịch'**
  String get cashbookFilterEntriesTitle;

  /// No description provided for @cashbookDoneBtn.
  ///
  /// In vi, this message translates to:
  /// **'Xong'**
  String get cashbookDoneBtn;

  /// No description provided for @cashbookSearchEntriesTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tìm giao dịch'**
  String get cashbookSearchEntriesTooltip;

  /// No description provided for @cashbookSummaryIncomeTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tổng thu'**
  String get cashbookSummaryIncomeTitle;

  /// No description provided for @cashbookSummaryIncomeCaption.
  ///
  /// In vi, this message translates to:
  /// **'{count} giao dịch thu'**
  String cashbookSummaryIncomeCaption(int count);

  /// No description provided for @cashbookSummarySaleIncome.
  ///
  /// In vi, this message translates to:
  /// **'Thu bán hàng'**
  String get cashbookSummarySaleIncome;

  /// No description provided for @cashbookSummaryExpenseTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tổng chi'**
  String get cashbookSummaryExpenseTitle;

  /// No description provided for @cashbookSummaryExpenseCaption.
  ///
  /// In vi, this message translates to:
  /// **'{count} phiếu chi hiệu lực'**
  String cashbookSummaryExpenseCaption(int count);

  /// No description provided for @cashbookSummaryReceiptExpense.
  ///
  /// In vi, this message translates to:
  /// **'Chi nhập hàng (có phiếu nhập)'**
  String get cashbookSummaryReceiptExpense;

  /// No description provided for @cashbookSummaryOtherExpense.
  ///
  /// In vi, this message translates to:
  /// **'Chi khác'**
  String get cashbookSummaryOtherExpense;

  /// No description provided for @cashbookSummaryNetTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chênh lệch thu chi'**
  String get cashbookSummaryNetTitle;

  /// No description provided for @cashbookSummaryNetCaption.
  ///
  /// In vi, this message translates to:
  /// **'Tổng thu trừ tổng chi trong kỳ'**
  String get cashbookSummaryNetCaption;

  /// No description provided for @cashbookSummaryNetTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ là dòng tiền vào trừ dòng tiền ra đã ghi sổ. Không phải lợi nhuận hay số dư quỹ.'**
  String get cashbookSummaryNetTooltip;

  /// No description provided for @cashbookGranularityDay.
  ///
  /// In vi, this message translates to:
  /// **'Ngày'**
  String get cashbookGranularityDay;

  /// No description provided for @cashbookGranularityMonth.
  ///
  /// In vi, this message translates to:
  /// **'Tháng'**
  String get cashbookGranularityMonth;

  /// No description provided for @cashbookSeriesNetLabel.
  ///
  /// In vi, this message translates to:
  /// **'Chênh lệch'**
  String get cashbookSeriesNetLabel;

  /// No description provided for @cashbookSeriesTitleByDay.
  ///
  /// In vi, this message translates to:
  /// **'Dòng tiền theo ngày'**
  String get cashbookSeriesTitleByDay;

  /// No description provided for @cashbookSeriesTitleByMonth.
  ///
  /// In vi, this message translates to:
  /// **'Dòng tiền theo tháng'**
  String get cashbookSeriesTitleByMonth;

  /// No description provided for @cashbookSeriesUnitPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị: {currency}'**
  String cashbookSeriesUnitPrefix(String currency);

  /// No description provided for @cashbookSeriesViewTableTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Xem bảng số liệu'**
  String get cashbookSeriesViewTableTooltip;

  /// No description provided for @cashbookSeriesEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có giao dịch thu chi trong kỳ này.'**
  String get cashbookSeriesEmpty;

  /// No description provided for @cashbookSeriesChartSemantics.
  ///
  /// In vi, this message translates to:
  /// **'Biểu đồ thu chi theo kỳ. Chọn Xem bảng số liệu để đọc số.'**
  String get cashbookSeriesChartSemantics;

  /// No description provided for @cashbookSeriesTouchHint.
  ///
  /// In vi, this message translates to:
  /// **'Chạm hoặc rê chuột lên cột để xem chi tiết kỳ.'**
  String get cashbookSeriesTouchHint;

  /// No description provided for @cashbookSeriesIncomeCount.
  ///
  /// In vi, this message translates to:
  /// **'Thu ({count})'**
  String cashbookSeriesIncomeCount(int count);

  /// No description provided for @cashbookSeriesExpenseCount.
  ///
  /// In vi, this message translates to:
  /// **'Chi ({count})'**
  String cashbookSeriesExpenseCount(int count);

  /// No description provided for @cashbookSeriesColTxCount.
  ///
  /// In vi, this message translates to:
  /// **'Số giao dịch'**
  String get cashbookSeriesColTxCount;

  /// No description provided for @cashbookEntriesEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không có giao dịch nào khớp bộ lọc trong kỳ này.'**
  String get cashbookEntriesEmpty;

  /// No description provided for @cashbookColTime.
  ///
  /// In vi, this message translates to:
  /// **'Thời điểm'**
  String get cashbookColTime;

  /// No description provided for @cashbookColSource.
  ///
  /// In vi, this message translates to:
  /// **'Nguồn'**
  String get cashbookColSource;

  /// No description provided for @cashbookColAmount.
  ///
  /// In vi, this message translates to:
  /// **'Số tiền'**
  String get cashbookColAmount;

  /// No description provided for @cashbookVoidSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã hủy phiếu chi {code}.'**
  String cashbookVoidSuccess(String code);

  /// No description provided for @cashbookExpenseTitleFallback.
  ///
  /// In vi, this message translates to:
  /// **'Phiếu chi'**
  String get cashbookExpenseTitleFallback;

  /// No description provided for @cashbookVoidAction.
  ///
  /// In vi, this message translates to:
  /// **'Hủy phiếu ghi nhầm'**
  String get cashbookVoidAction;

  /// No description provided for @cashbookPersonYou.
  ///
  /// In vi, this message translates to:
  /// **'Bạn'**
  String get cashbookPersonYou;

  /// No description provided for @cashbookPersonStaff.
  ///
  /// In vi, this message translates to:
  /// **'Nhân viên {id}'**
  String cashbookPersonStaff(String id);

  /// No description provided for @cashbookDetailPaidAt.
  ///
  /// In vi, this message translates to:
  /// **'Ngày thực chi'**
  String get cashbookDetailPaidAt;

  /// No description provided for @cashbookDetailPayee.
  ///
  /// In vi, this message translates to:
  /// **'Người nhận'**
  String get cashbookDetailPayee;

  /// No description provided for @cashbookDetailRefNo.
  ///
  /// In vi, this message translates to:
  /// **'Mã tham chiếu'**
  String get cashbookDetailRefNo;

  /// No description provided for @cashbookDetailLinkedSource.
  ///
  /// In vi, this message translates to:
  /// **'Nguồn liên kết'**
  String get cashbookDetailLinkedSource;

  /// No description provided for @cashbookDetailReceiptCurrency.
  ///
  /// In vi, this message translates to:
  /// **'Tiền tệ phiếu nhập'**
  String get cashbookDetailReceiptCurrency;

  /// No description provided for @cashbookDetailUnknownShort.
  ///
  /// In vi, this message translates to:
  /// **'Chưa rõ'**
  String get cashbookDetailUnknownShort;

  /// No description provided for @cashbookDetailOpenReceipt.
  ///
  /// In vi, this message translates to:
  /// **'Mở phiếu nhập'**
  String get cashbookDetailOpenReceipt;

  /// No description provided for @cashbookDetailBookkeeping.
  ///
  /// In vi, this message translates to:
  /// **'Ghi sổ'**
  String get cashbookDetailBookkeeping;

  /// No description provided for @cashbookDetailRecordedBy.
  ///
  /// In vi, this message translates to:
  /// **'Người ghi'**
  String get cashbookDetailRecordedBy;

  /// No description provided for @cashbookDetailRecordedAt.
  ///
  /// In vi, this message translates to:
  /// **'Thời điểm ghi sổ'**
  String get cashbookDetailRecordedAt;

  /// No description provided for @cashbookDetailVoidedBy.
  ///
  /// In vi, this message translates to:
  /// **'Người hủy'**
  String get cashbookDetailVoidedBy;

  /// No description provided for @cashbookDetailVoidedAt.
  ///
  /// In vi, this message translates to:
  /// **'Thời điểm hủy'**
  String get cashbookDetailVoidedAt;

  /// No description provided for @cashbookDetailReason.
  ///
  /// In vi, this message translates to:
  /// **'Lý do'**
  String get cashbookDetailReason;

  /// No description provided for @cashbookVoidWarning.
  ///
  /// In vi, this message translates to:
  /// **'Phiếu giữ nguyên lịch sử nhưng không còn tính vào tổng chi. Không hoàn tiền, không thay đổi tồn kho. Báo cáo các kỳ trước có thể thay đổi. Nếu ghi sai, hãy lập phiếu thay thế sau khi hủy.'**
  String get cashbookVoidWarning;

  /// No description provided for @cashbookVoidReasonLabel.
  ///
  /// In vi, this message translates to:
  /// **'Lý do hủy *'**
  String get cashbookVoidReasonLabel;

  /// No description provided for @cashbookVoidReasonHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: ghi nhầm số tiền, sẽ lập phiếu thay thế'**
  String get cashbookVoidReasonHint;

  /// No description provided for @cashbookVoidDismissBtn.
  ///
  /// In vi, this message translates to:
  /// **'Thôi'**
  String get cashbookVoidDismissBtn;

  /// No description provided for @cashbookVoidConfirmBtn.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận hủy'**
  String get cashbookVoidConfirmBtn;

  /// No description provided for @cashbookCreateReplayed.
  ///
  /// In vi, this message translates to:
  /// **'Phiếu chi {code} đã được ghi nhận trước đó, không tạo trùng.'**
  String cashbookCreateReplayed(String code);

  /// No description provided for @cashbookCreateSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã ghi nhận phiếu chi {code}.'**
  String cashbookCreateSuccess(String code);

  /// No description provided for @cashbookCreateReplayedVoided.
  ///
  /// In vi, this message translates to:
  /// **'Khoản chi này đã được ghi nhận trước đó ({code}) và đã bị hủy. Không tạo phiếu mới; hãy đổi nội dung nếu cần ghi lại.'**
  String cashbookCreateReplayedVoided(String code);

  /// No description provided for @cashbookPickDateHelp.
  ///
  /// In vi, this message translates to:
  /// **'Ngày đã chi tiền'**
  String get cashbookPickDateHelp;

  /// No description provided for @cashbookPickTimeHelp.
  ///
  /// In vi, this message translates to:
  /// **'Giờ đã chi tiền'**
  String get cashbookPickTimeHelp;

  /// No description provided for @cashbookRecordExpenseSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Ghi sổ khoản tiền đã trả cho nhà cung cấp, lương, điện nước…'**
  String get cashbookRecordExpenseSubtitle;

  /// No description provided for @cashbookRecordSubmitBtn.
  ///
  /// In vi, this message translates to:
  /// **'Ghi nhận'**
  String get cashbookRecordSubmitBtn;

  /// No description provided for @cashbookRecordNotice.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ ghi nhận sau khi đã trả tiền. Hệ thống không thực hiện chuyển khoản.'**
  String get cashbookRecordNotice;

  /// No description provided for @cashbookNetworkRetrySuffix.
  ///
  /// In vi, this message translates to:
  /// **'{message} Bấm Ghi nhận để thử lại; hệ thống sẽ không tạo trùng.'**
  String cashbookNetworkRetrySuffix(String message);

  /// No description provided for @cashbookCategoryRequiredLabel.
  ///
  /// In vi, this message translates to:
  /// **'Danh mục chi *'**
  String get cashbookCategoryRequiredLabel;

  /// No description provided for @cashbookCategoryLoadError.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được danh mục. Đóng và mở lại form.'**
  String get cashbookCategoryLoadError;

  /// No description provided for @cashbookAmountRequiredLabel.
  ///
  /// In vi, this message translates to:
  /// **'Số tiền đã chi *'**
  String get cashbookAmountRequiredLabel;

  /// No description provided for @cashbookAmountHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ 1.250.000'**
  String get cashbookAmountHint;

  /// No description provided for @cashbookRestaurantCurrencySuffix.
  ///
  /// In vi, this message translates to:
  /// **'tiền tệ nhà hàng'**
  String get cashbookRestaurantCurrencySuffix;

  /// No description provided for @cashbookBankTxLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mã giao dịch ngân hàng'**
  String get cashbookBankTxLabel;

  /// No description provided for @cashbookBankTxHelper.
  ///
  /// In vi, this message translates to:
  /// **'Nên nhập để đối soát sao kê.'**
  String get cashbookBankTxHelper;

  /// No description provided for @cashbookRefNoHelper.
  ///
  /// In vi, this message translates to:
  /// **'Số hóa đơn, biên nhận… (không bắt buộc)'**
  String get cashbookRefNoHelper;

  /// No description provided for @cashbookPayeeHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhà cung cấp, nhân viên…'**
  String get cashbookPayeeHint;

  /// No description provided for @cashbookPaidAtRequiredLabel.
  ///
  /// In vi, this message translates to:
  /// **'Thời điểm đã chi *'**
  String get cashbookPaidAtRequiredLabel;

  /// No description provided for @cashbookPaidAtHelper.
  ///
  /// In vi, this message translates to:
  /// **'Giờ {zone}. Có thể chọn ngày trước nếu ghi sổ muộn.'**
  String cashbookPaidAtHelper(String zone);

  /// No description provided for @cashbookDeviceTimezone.
  ///
  /// In vi, this message translates to:
  /// **'thiết bị'**
  String get cashbookDeviceTimezone;

  /// No description provided for @cashbookLinkedReceiptLabel.
  ///
  /// In vi, this message translates to:
  /// **'Phiếu nhập liên kết'**
  String get cashbookLinkedReceiptLabel;

  /// No description provided for @cashbookLinkedReceiptHelper.
  ///
  /// In vi, this message translates to:
  /// **'Không bắt buộc. Tổng các phiếu chi Đã ghi không vượt quá giá trị phiếu nhập; nếu nhập nhầm cần Hủy (VOID) phiếu chi cũ trước để giải phóng hạn mức.'**
  String get cashbookLinkedReceiptHelper;

  /// No description provided for @cashbookPickReceiptBtn.
  ///
  /// In vi, this message translates to:
  /// **'Chọn phiếu nhập'**
  String get cashbookPickReceiptBtn;

  /// No description provided for @cashbookUnlinkReceiptTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ liên kết'**
  String get cashbookUnlinkReceiptTooltip;

  /// No description provided for @cashbookReceiptSummaryLine.
  ///
  /// In vi, this message translates to:
  /// **'Giá trị phiếu: {value} · Đã ghi chi: {recorded}'**
  String cashbookReceiptSummaryLine(String value, String recorded);

  /// No description provided for @cashbookLegacyReceiptCurrencyNote.
  ///
  /// In vi, this message translates to:
  /// **'Phiếu cũ chưa rõ tiền tệ; khoản chi dùng tiền tệ hiện tại của nhà hàng.'**
  String get cashbookLegacyReceiptCurrencyNote;

  /// No description provided for @cashbookUseReceiptValueBtn.
  ///
  /// In vi, this message translates to:
  /// **'Dùng giá trị phiếu làm số tiền'**
  String get cashbookUseReceiptValueBtn;

  /// No description provided for @cashbookUseRemainingValueBtn.
  ///
  /// In vi, this message translates to:
  /// **'Dùng số tiền còn được chi'**
  String get cashbookUseRemainingValueBtn;

  /// No description provided for @cashbookReceiptRemainingPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Còn được chi: {remaining}'**
  String cashbookReceiptRemainingPrefix(String remaining);

  /// No description provided for @cashbookReceiptZeroTotalNote.
  ///
  /// In vi, this message translates to:
  /// **'Phiếu nhập 0đ không thể tạo phiếu chi'**
  String get cashbookReceiptZeroTotalNote;

  /// No description provided for @cashbookReceiptLimitReachedNote.
  ///
  /// In vi, this message translates to:
  /// **'Đã chi đủ hạn mức — cần Hủy (VOID) phiếu chi cũ trước nếu muốn ghi lại'**
  String get cashbookReceiptLimitReachedNote;

  /// No description provided for @cashbookReceiptFullyPaidBadge.
  ///
  /// In vi, this message translates to:
  /// **'Đã chi đủ'**
  String get cashbookReceiptFullyPaidBadge;

  /// No description provided for @cashbookPaymentStatusUnpaid.
  ///
  /// In vi, this message translates to:
  /// **'Chưa chi'**
  String get cashbookPaymentStatusUnpaid;

  /// No description provided for @cashbookPaymentStatusPartial.
  ///
  /// In vi, this message translates to:
  /// **'Chi một phần'**
  String get cashbookPaymentStatusPartial;

  /// No description provided for @cashbookPaidOfTotal.
  ///
  /// In vi, this message translates to:
  /// **'Đã chi {paid} / {total}'**
  String cashbookPaidOfTotal(String paid, String total);

  /// No description provided for @cashbookReceiptPaymentsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán (Sổ quỹ)'**
  String get cashbookReceiptPaymentsTitle;

  /// No description provided for @cashbookReceiptPaymentsEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có khoản chi nào được ghi cho phiếu nhập này.'**
  String get cashbookReceiptPaymentsEmpty;

  /// No description provided for @cashbookRecordExpenseAction.
  ///
  /// In vi, this message translates to:
  /// **'Ghi khoản chi'**
  String get cashbookRecordExpenseAction;

  /// No description provided for @cashbookReceiptTotalLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tổng phiếu'**
  String get cashbookReceiptTotalLabel;

  /// No description provided for @cashbookReceiptPaidLabel.
  ///
  /// In vi, this message translates to:
  /// **'Đã chi'**
  String get cashbookReceiptPaidLabel;

  /// No description provided for @cashbookReceiptRemainingLabel.
  ///
  /// In vi, this message translates to:
  /// **'Còn lại'**
  String get cashbookReceiptRemainingLabel;

  /// No description provided for @cashbookReceiptHistoryLabel.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử các lần chi ({count})'**
  String cashbookReceiptHistoryLabel(int count);

  /// No description provided for @cashbookCategoryLoading.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải danh mục chi…'**
  String get cashbookCategoryLoading;

  /// No description provided for @cashbookReceiptsEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không có phiếu nhập đã xác nhận nào trong kỳ này.'**
  String get cashbookReceiptsEmpty;

  /// No description provided for @cashbookReceiptConfirmedLine.
  ///
  /// In vi, this message translates to:
  /// **'{warehouse} · Xác nhận {date}'**
  String cashbookReceiptConfirmedLine(String warehouse, String date);

  /// No description provided for @cashbookReceiptValuePrefix.
  ///
  /// In vi, this message translates to:
  /// **'Giá trị phiếu: {value}'**
  String cashbookReceiptValuePrefix(String value);

  /// No description provided for @cashbookReceiptRecordedPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Đã ghi chi: {recorded} ({count} phiếu)'**
  String cashbookReceiptRecordedPrefix(String recorded, int count);

  /// No description provided for @cashbookPickerSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Phiếu nhập đã xác nhận, lọc theo ngày xác nhận'**
  String get cashbookPickerSubtitle;

  /// No description provided for @cashbookLookbackOneYear.
  ///
  /// In vi, this message translates to:
  /// **'1 năm'**
  String get cashbookLookbackOneYear;

  /// No description provided for @cashbookLookbackDays.
  ///
  /// In vi, this message translates to:
  /// **'{days} ngày'**
  String cashbookLookbackDays(int days);

  /// No description provided for @cashbookPickerSearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm mã phiếu nhập'**
  String get cashbookPickerSearchHint;

  /// No description provided for @menuIngredientScopeChanged.
  ///
  /// In vi, this message translates to:
  /// **'Phiên làm việc hoặc quyền truy cập nguyên liệu đã thay đổi.'**
  String get menuIngredientScopeChanged;

  /// No description provided for @menuScopeChanged.
  ///
  /// In vi, this message translates to:
  /// **'Phiên làm việc hoặc quyền truy cập thực đơn đã thay đổi.'**
  String get menuScopeChanged;

  /// No description provided for @menuEmptyUpdate.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có thay đổi để lưu.'**
  String get menuEmptyUpdate;

  /// No description provided for @menuValidationError.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng kiểm tra thông tin đã nhập.'**
  String get menuValidationError;

  /// No description provided for @menuInvalidFilterQuery.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc hoặc từ khóa không hợp lệ (tối đa 100 ký tự).'**
  String get menuInvalidFilterQuery;

  /// No description provided for @menuActionBusy.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác đang được xử lý. Vui lòng chờ.'**
  String get menuActionBusy;

  /// No description provided for @menuMutationOutcomeUnknown.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định thao tác đã được lưu hay chưa. Hãy tải lại để kiểm tra trước khi gửi lại.'**
  String get menuMutationOutcomeUnknown;

  /// No description provided for @menuSelectActiveGroupOnly.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ được chọn nhóm đang hoạt động.'**
  String get menuSelectActiveGroupOnly;

  /// No description provided for @menuEnableItemBeforeAvailability.
  ///
  /// In vi, this message translates to:
  /// **'Món đang ngừng bán. Hãy bật món trước khi đổi tình trạng có hàng.'**
  String get menuEnableItemBeforeAvailability;

  /// No description provided for @menuCannotMoveToInactiveGroup.
  ///
  /// In vi, this message translates to:
  /// **'Không thể chuyển món vào nhóm đã ngừng hoạt động.'**
  String get menuCannotMoveToInactiveGroup;

  /// No description provided for @menuDeleteItemTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xóa món?'**
  String get menuDeleteItemTitle;

  /// No description provided for @menuDeleteItemLabel.
  ///
  /// In vi, this message translates to:
  /// **'Xóa món'**
  String get menuDeleteItemLabel;

  /// No description provided for @menuDeleteItemMessage.
  ///
  /// In vi, this message translates to:
  /// **'Xóa \"{name}\" khỏi danh mục thực đơn? SKU vẫn được giữ và không thể dùng lại cho món khác. Hiện chưa hỗ trợ khôi phục món đã xóa.'**
  String menuDeleteItemMessage(String name);

  /// No description provided for @menuEnableItemTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bật kinh doanh món?'**
  String get menuEnableItemTitle;

  /// No description provided for @menuDisableItemTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ngừng kinh doanh món?'**
  String get menuDisableItemTitle;

  /// No description provided for @menuEnableItemMessage.
  ///
  /// In vi, this message translates to:
  /// **'Bật kinh doanh \"{name}\"? Tình trạng còn hàng / hết hàng sẽ được giữ nguyên.'**
  String menuEnableItemMessage(String name);

  /// No description provided for @menuDisableItemMessage.
  ///
  /// In vi, this message translates to:
  /// **'Ngừng kinh doanh \"{name}\"? Tình trạng còn hàng / hết hàng sẽ được giữ nguyên.'**
  String menuDisableItemMessage(String name);

  /// No description provided for @menuChangeAvailabilityTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đổi tình trạng có hàng?'**
  String get menuChangeAvailabilityTitle;

  /// No description provided for @menuMarkAvailableMessage.
  ///
  /// In vi, this message translates to:
  /// **'Đánh dấu thủ công \"{name}\" thành còn hàng? Thao tác này không dựa trên số lượng tồn kho.'**
  String menuMarkAvailableMessage(String name);

  /// No description provided for @menuMarkOutOfStockMessage.
  ///
  /// In vi, this message translates to:
  /// **'Đánh dấu thủ công \"{name}\" thành hết hàng? Thao tác này không dựa trên số lượng tồn kho.'**
  String menuMarkOutOfStockMessage(String name);

  /// No description provided for @menuDeleteGroupTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xóa nhóm món?'**
  String get menuDeleteGroupTitle;

  /// No description provided for @menuDeleteGroupLabel.
  ///
  /// In vi, this message translates to:
  /// **'Xóa nhóm'**
  String get menuDeleteGroupLabel;

  /// No description provided for @menuDeleteGroupMessage.
  ///
  /// In vi, this message translates to:
  /// **'Xóa nhóm \"{name}\"? Chỉ xóa được nhóm không còn món, kể cả món đang ngừng kinh doanh. Hãy chuyển hoặc xóa các món trong nhóm trước.'**
  String menuDeleteGroupMessage(String name);

  /// No description provided for @menuEnableGroupTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bật nhóm món?'**
  String get menuEnableGroupTitle;

  /// No description provided for @menuDisableGroupTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ngừng hoạt động nhóm?'**
  String get menuDisableGroupTitle;

  /// No description provided for @menuEnableGroupMessage.
  ///
  /// In vi, this message translates to:
  /// **'Bật nhóm \"{name}\"? Các món đủ điều kiện sẽ có thể bán trở lại.'**
  String menuEnableGroupMessage(String name);

  /// No description provided for @menuDisableGroupMessage.
  ///
  /// In vi, this message translates to:
  /// **'Ngừng hoạt động nhóm \"{name}\"? Tất cả món thuộc nhóm sẽ không thể bán, dù món đang kinh doanh và còn hàng.'**
  String menuDisableGroupMessage(String name);

  /// No description provided for @menuDeleteIngredientTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xóa nguyên liệu?'**
  String get menuDeleteIngredientTitle;

  /// No description provided for @menuDeleteIngredientLabel.
  ///
  /// In vi, this message translates to:
  /// **'Xóa nguyên liệu'**
  String get menuDeleteIngredientLabel;

  /// No description provided for @menuDeleteIngredientMessage.
  ///
  /// In vi, this message translates to:
  /// **'Xóa nguyên liệu \"{name}\"? SKU vẫn được giữ chỗ sau xóa mềm. Hiện chưa hỗ trợ khôi phục nguyên liệu đã xóa.'**
  String menuDeleteIngredientMessage(String name);

  /// No description provided for @menuEnableIngredientTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bật sử dụng nguyên liệu?'**
  String get menuEnableIngredientTitle;

  /// No description provided for @menuDisableIngredientTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ngừng sử dụng nguyên liệu?'**
  String get menuDisableIngredientTitle;

  /// No description provided for @menuEnableIngredientMessage.
  ///
  /// In vi, this message translates to:
  /// **'Bật sử dụng \"{name}\"?'**
  String menuEnableIngredientMessage(String name);

  /// No description provided for @menuDisableIngredientMessage.
  ///
  /// In vi, this message translates to:
  /// **'Ngừng sử dụng \"{name}\"?'**
  String menuDisableIngredientMessage(String name);

  /// No description provided for @menuNoAccessMessage.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có quyền truy cập thực đơn hoặc nguyên liệu.'**
  String get menuNoAccessMessage;

  /// No description provided for @menuTabItems.
  ///
  /// In vi, this message translates to:
  /// **'Món bán'**
  String get menuTabItems;

  /// No description provided for @menuTabGroups.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm món'**
  String get menuTabGroups;

  /// No description provided for @menuTabIngredients.
  ///
  /// In vi, this message translates to:
  /// **'Nguyên liệu'**
  String get menuTabIngredients;

  /// No description provided for @menuSearchIngredientHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm tên nguyên liệu hoặc SKU'**
  String get menuSearchIngredientHint;

  /// No description provided for @menuSearchGroupHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm tên nhóm'**
  String get menuSearchGroupHint;

  /// No description provided for @menuSearchItemHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm tên món hoặc SKU'**
  String get menuSearchItemHint;

  /// No description provided for @menuAllIngredientsShown.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị tất cả {count} nguyên liệu'**
  String menuAllIngredientsShown(int count);

  /// No description provided for @menuAllGroupsShown.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị tất cả {count} nhóm'**
  String menuAllGroupsShown(int count);

  /// No description provided for @menuAllItemsShown.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị tất cả {count} món'**
  String menuAllItemsShown(int count);

  /// No description provided for @menuNoFilterResults.
  ///
  /// In vi, this message translates to:
  /// **'Không có kết quả phù hợp với bộ lọc.'**
  String get menuNoFilterResults;

  /// No description provided for @menuNoGroups.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có nhóm món.'**
  String get menuNoGroups;

  /// No description provided for @menuNoItems.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có món ăn.'**
  String get menuNoItems;

  /// No description provided for @menuNoIngredients.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có nguyên liệu.'**
  String get menuNoIngredients;

  /// No description provided for @menuAddFabHint.
  ///
  /// In vi, this message translates to:
  /// **'Dùng nút + ở góc dưới bên phải để bắt đầu.'**
  String get menuAddFabHint;

  /// No description provided for @menuActionRecipe.
  ///
  /// In vi, this message translates to:
  /// **'Công thức'**
  String get menuActionRecipe;

  /// No description provided for @menuActionEditInfo.
  ///
  /// In vi, this message translates to:
  /// **'Sửa thông tin'**
  String get menuActionEditInfo;

  /// No description provided for @menuStatusActive.
  ///
  /// In vi, this message translates to:
  /// **'Đang kinh doanh'**
  String get menuStatusActive;

  /// No description provided for @menuStatusInactive.
  ///
  /// In vi, this message translates to:
  /// **'Ngừng kinh doanh'**
  String get menuStatusInactive;

  /// No description provided for @menuActionEnableItem.
  ///
  /// In vi, this message translates to:
  /// **'Bật kinh doanh'**
  String get menuActionEnableItem;

  /// No description provided for @menuEnableToChangeAvailability.
  ///
  /// In vi, this message translates to:
  /// **'Bật món để đổi có hàng'**
  String get menuEnableToChangeAvailability;

  /// No description provided for @menuActionMarkOutOfStock.
  ///
  /// In vi, this message translates to:
  /// **'Báo hết hàng'**
  String get menuActionMarkOutOfStock;

  /// No description provided for @menuActionMarkAvailable.
  ///
  /// In vi, this message translates to:
  /// **'Báo còn hàng'**
  String get menuActionMarkAvailable;

  /// No description provided for @menuActionMoveGroup.
  ///
  /// In vi, this message translates to:
  /// **'Chuyển nhóm'**
  String get menuActionMoveGroup;

  /// No description provided for @menuDisplayOrderLabel.
  ///
  /// In vi, this message translates to:
  /// **'Thứ tự hiển thị: {order}'**
  String menuDisplayOrderLabel(int order);

  /// No description provided for @menuGroupActive.
  ///
  /// In vi, this message translates to:
  /// **'Đang hoạt động'**
  String get menuGroupActive;

  /// No description provided for @menuGroupInactive.
  ///
  /// In vi, this message translates to:
  /// **'Ngừng hoạt động'**
  String get menuGroupInactive;

  /// No description provided for @menuActionEnableGroup.
  ///
  /// In vi, this message translates to:
  /// **'Bật nhóm'**
  String get menuActionEnableGroup;

  /// No description provided for @menuActionTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác'**
  String get menuActionTooltip;

  /// No description provided for @menuIngredientCostConfigured.
  ///
  /// In vi, this message translates to:
  /// **'Giá vốn tham chiếu: {price} / {unit} · Đã cấu hình'**
  String menuIngredientCostConfigured(String price, String unit);

  /// No description provided for @menuIngredientRefCost.
  ///
  /// In vi, this message translates to:
  /// **'Giá vốn tham chiếu: {price} / {unit}'**
  String menuIngredientRefCost(String price, String unit);

  /// No description provided for @menuCostNotConfigured.
  ///
  /// In vi, this message translates to:
  /// **'Chưa cấu hình giá vốn'**
  String get menuCostNotConfigured;

  /// No description provided for @menuIngredientActive.
  ///
  /// In vi, this message translates to:
  /// **'Đang sử dụng'**
  String get menuIngredientActive;

  /// No description provided for @menuIngredientInactive.
  ///
  /// In vi, this message translates to:
  /// **'Ngừng sử dụng'**
  String get menuIngredientInactive;

  /// No description provided for @menuTrackInventory.
  ///
  /// In vi, this message translates to:
  /// **'Theo dõi tồn kho'**
  String get menuTrackInventory;

  /// No description provided for @menuNoTrackInventory.
  ///
  /// In vi, this message translates to:
  /// **'Không theo dõi tồn kho'**
  String get menuNoTrackInventory;

  /// No description provided for @menuSkuLine.
  ///
  /// In vi, this message translates to:
  /// **'SKU: {sku}'**
  String menuSkuLine(String sku);

  /// No description provided for @menuNotSet.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có'**
  String get menuNotSet;

  /// No description provided for @menuBaseUnitLine.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị cơ sở: {unit}'**
  String menuBaseUnitLine(String unit);

  /// No description provided for @menuDescriptionLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mô tả'**
  String get menuDescriptionLabel;

  /// No description provided for @menuIngredientMetadata.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản: {version} · Tạo: {createdAt} · Cập nhật: {updatedAt}'**
  String menuIngredientMetadata(
    int version,
    String createdAt,
    String updatedAt,
  );

  /// No description provided for @menuReplaceDraftTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thay thế bản đang sửa?'**
  String get menuReplaceDraftTitle;

  /// No description provided for @menuReplaceDraftMessage.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại sẽ thay nội dung bạn đang sửa bằng dữ liệu mới nhất từ máy chủ.'**
  String get menuReplaceDraftMessage;

  /// No description provided for @menuKeepDraft.
  ///
  /// In vi, this message translates to:
  /// **'Giữ bản nháp'**
  String get menuKeepDraft;

  /// No description provided for @menuReplaceDraftConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Thay thế bản nháp'**
  String get menuReplaceDraftConfirm;

  /// No description provided for @menuSkuExistsHint.
  ///
  /// In vi, this message translates to:
  /// **'SKU có thể đang được món bán, nguyên liệu hoặc bản ghi đã xóa sử dụng.'**
  String get menuSkuExistsHint;

  /// No description provided for @menuAddIngredientTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thêm nguyên liệu'**
  String get menuAddIngredientTitle;

  /// No description provided for @menuEditIngredientTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sửa thông tin nguyên liệu'**
  String get menuEditIngredientTitle;

  /// No description provided for @menuCreateIngredientSubmit.
  ///
  /// In vi, this message translates to:
  /// **'Tạo nguyên liệu'**
  String get menuCreateIngredientSubmit;

  /// No description provided for @menuSaveChanges.
  ///
  /// In vi, this message translates to:
  /// **'Lưu thay đổi'**
  String get menuSaveChanges;

  /// No description provided for @menuStatusPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái: '**
  String get menuStatusPrefix;

  /// No description provided for @menuStatusSeparateActionHint.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái được đổi bằng thao tác riêng.'**
  String get menuStatusSeparateActionHint;

  /// No description provided for @menuSectionBasicInfo.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin cơ bản'**
  String get menuSectionBasicInfo;

  /// No description provided for @menuIngredientNameField.
  ///
  /// In vi, this message translates to:
  /// **'Tên nguyên liệu *'**
  String get menuIngredientNameField;

  /// No description provided for @menuSkuLabel.
  ///
  /// In vi, this message translates to:
  /// **'SKU'**
  String get menuSkuLabel;

  /// No description provided for @menuSkuHelper.
  ///
  /// In vi, this message translates to:
  /// **'Tối đa 80 ký tự, tự động viết hoa.'**
  String get menuSkuHelper;

  /// No description provided for @menuBaseUnitField.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị cơ sở *'**
  String get menuBaseUnitField;

  /// No description provided for @menuIngredientBaseUnitHelper.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: g, kg, ml, lít, cái.'**
  String get menuIngredientBaseUnitHelper;

  /// No description provided for @menuSectionCostAndTracking.
  ///
  /// In vi, this message translates to:
  /// **'Giá vốn và theo dõi'**
  String get menuSectionCostAndTracking;

  /// No description provided for @menuIngredientTrackInventorySubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Đánh dấu nguyên liệu cần theo dõi tồn kho'**
  String get menuIngredientTrackInventorySubtitle;

  /// No description provided for @menuDescriptionOptionalHelper.
  ///
  /// In vi, this message translates to:
  /// **'Tùy chọn, tối đa 10.000 ký tự.'**
  String get menuDescriptionOptionalHelper;

  /// No description provided for @menuIngredientActionsTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác nguyên liệu'**
  String get menuIngredientActionsTooltip;

  /// No description provided for @menuActionDetails.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết'**
  String get menuActionDetails;

  /// No description provided for @menuActionEnableIngredient.
  ///
  /// In vi, this message translates to:
  /// **'Bật sử dụng'**
  String get menuActionEnableIngredient;

  /// No description provided for @menuColIngredientName.
  ///
  /// In vi, this message translates to:
  /// **'Tên nguyên liệu'**
  String get menuColIngredientName;

  /// No description provided for @menuColBaseUnit.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị cơ sở'**
  String get menuColBaseUnit;

  /// No description provided for @menuColCostPerUnit.
  ///
  /// In vi, this message translates to:
  /// **'Giá vốn / đơn vị'**
  String get menuColCostPerUnit;

  /// No description provided for @menuStatusLabel.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái'**
  String get menuStatusLabel;

  /// No description provided for @menuYes.
  ///
  /// In vi, this message translates to:
  /// **'Có'**
  String get menuYes;

  /// No description provided for @menuNo.
  ///
  /// In vi, this message translates to:
  /// **'Không'**
  String get menuNo;

  /// No description provided for @menuInventoryNoneFromRecipeHint.
  ///
  /// In vi, this message translates to:
  /// **'Tắt sử dụng vẫn giữ công thức và các phiên bản đã lưu.'**
  String get menuInventoryNoneFromRecipeHint;

  /// No description provided for @menuInventoryNoneFromDirectHint.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ đổi được khi món hết tồn, không còn giữ chỗ hoặc phiếu kho nháp.'**
  String get menuInventoryNoneFromDirectHint;

  /// No description provided for @menuInventoryNoneHint.
  ///
  /// In vi, this message translates to:
  /// **'Bán bình thường, không giữ hoặc trừ kho.'**
  String get menuInventoryNoneHint;

  /// No description provided for @menuInventoryDirectFeatureRequired.
  ///
  /// In vi, this message translates to:
  /// **'Cần tính năng quản lý kho để bật.'**
  String get menuInventoryDirectFeatureRequired;

  /// No description provided for @menuInventoryDirectFromRecipeHint.
  ///
  /// In vi, this message translates to:
  /// **'Công thức được giữ lại nhưng không áp dụng. Nhập tồn qua phiếu nhập kho.'**
  String get menuInventoryDirectFromRecipeHint;

  /// No description provided for @menuInventoryDirectHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập tồn qua phiếu nhập kho; gửi món sẽ giữ rồi trừ tồn của chính món. Khả năng bán không tự đổi theo tồn.'**
  String get menuInventoryDirectHint;

  /// No description provided for @menuInventoryRecipeCreateHint.
  ///
  /// In vi, this message translates to:
  /// **'Lưu món xong sẽ chuyển sang chọn nguyên liệu cho công thức.'**
  String get menuInventoryRecipeCreateHint;

  /// No description provided for @menuInventoryRecipeCreatePermissionRequired.
  ///
  /// In vi, this message translates to:
  /// **'Cần quyền tạo công thức và tính năng quản lý công thức.'**
  String get menuInventoryRecipeCreatePermissionRequired;

  /// No description provided for @menuInventoryRecipeFeatureRequired.
  ///
  /// In vi, this message translates to:
  /// **'Cần tính năng quản lý công thức để bật sử dụng.'**
  String get menuInventoryRecipeFeatureRequired;

  /// No description provided for @menuInventoryRecipeFromDirectHint.
  ///
  /// In vi, this message translates to:
  /// **'Cần công thức hiện hành hợp lệ. Món phải hết tồn, không còn giữ chỗ hoặc phiếu kho nháp.'**
  String get menuInventoryRecipeFromDirectHint;

  /// No description provided for @menuInventoryRecipeHint.
  ///
  /// In vi, this message translates to:
  /// **'Sẽ dùng công thức cho các lần gửi món tiếp theo.'**
  String get menuInventoryRecipeHint;

  /// No description provided for @menuInventoryModeNone.
  ///
  /// In vi, this message translates to:
  /// **'Không theo dõi'**
  String get menuInventoryModeNone;

  /// No description provided for @menuInventoryModeDirect.
  ///
  /// In vi, this message translates to:
  /// **'Trừ tồn trực tiếp'**
  String get menuInventoryModeDirect;

  /// No description provided for @menuInventoryModeRecipe.
  ///
  /// In vi, this message translates to:
  /// **'Sử dụng công thức'**
  String get menuInventoryModeRecipe;

  /// No description provided for @menuUpdatePermissionRequired.
  ///
  /// In vi, this message translates to:
  /// **'Cần quyền cập nhật món để thay đổi lựa chọn này.'**
  String get menuUpdatePermissionRequired;

  /// No description provided for @menuMoveGroupTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chuyển nhóm món'**
  String get menuMoveGroupTitle;

  /// No description provided for @menuMoveGroupHint.
  ///
  /// In vi, this message translates to:
  /// **'Chọn nhóm đang hoạt động hoặc “Chưa phân nhóm”. Việc chuyển nhóm có thể thay đổi khả năng bán của món.'**
  String get menuMoveGroupHint;

  /// No description provided for @menuAddItemTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thêm món'**
  String get menuAddItemTitle;

  /// No description provided for @menuAddGroupTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thêm nhóm món'**
  String get menuAddGroupTitle;

  /// No description provided for @menuAvailabilityAvailable.
  ///
  /// In vi, this message translates to:
  /// **'Còn hàng'**
  String get menuAvailabilityAvailable;

  /// No description provided for @menuAvailabilityOutOfStock.
  ///
  /// In vi, this message translates to:
  /// **'Hết hàng'**
  String get menuAvailabilityOutOfStock;

  /// No description provided for @menuSellableYes.
  ///
  /// In vi, this message translates to:
  /// **'Có thể bán'**
  String get menuSellableYes;

  /// No description provided for @menuSellableNo.
  ///
  /// In vi, this message translates to:
  /// **'Chưa thể bán'**
  String get menuSellableNo;

  /// No description provided for @menuItemDetailTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết món'**
  String get menuItemDetailTitle;

  /// No description provided for @menuSalePriceLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giá bán'**
  String get menuSalePriceLabel;

  /// No description provided for @menuCostPriceLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giá vốn'**
  String get menuCostPriceLabel;

  /// No description provided for @menuManualCostLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giá vốn thủ công'**
  String get menuManualCostLabel;

  /// No description provided for @menuDirectStockNote.
  ///
  /// In vi, this message translates to:
  /// **'Tồn của món xem tại mục Kho. Xác nhận phiếu nhập kho sẽ tính lại giá vốn.'**
  String get menuDirectStockNote;

  /// No description provided for @menuSectionInfo.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin'**
  String get menuSectionInfo;

  /// No description provided for @menuGroupLabel.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm'**
  String get menuGroupLabel;

  /// No description provided for @menuUngrouped.
  ///
  /// In vi, this message translates to:
  /// **'Chưa phân nhóm'**
  String get menuUngrouped;

  /// No description provided for @menuGroupInactiveSuffix.
  ///
  /// In vi, this message translates to:
  /// **'{name} (ngừng hoạt động)'**
  String menuGroupInactiveSuffix(String name);

  /// No description provided for @menuUnitLabel.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị tính'**
  String get menuUnitLabel;

  /// No description provided for @menuSortCreatedAt.
  ///
  /// In vi, this message translates to:
  /// **'Ngày tạo'**
  String get menuSortCreatedAt;

  /// No description provided for @menuSortUpdatedAt.
  ///
  /// In vi, this message translates to:
  /// **'Ngày cập nhật'**
  String get menuSortUpdatedAt;

  /// No description provided for @menuUpdatedLabel.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật'**
  String get menuUpdatedLabel;

  /// No description provided for @menuDisplayOrder.
  ///
  /// In vi, this message translates to:
  /// **'Thứ tự hiển thị'**
  String get menuDisplayOrder;

  /// No description provided for @menuGroupTimestamps.
  ///
  /// In vi, this message translates to:
  /// **'Tạo: {createdAt}\nCập nhật: {updatedAt}'**
  String menuGroupTimestamps(String createdAt, String updatedAt);

  /// No description provided for @menuSaving.
  ///
  /// In vi, this message translates to:
  /// **'Đang lưu…'**
  String get menuSaving;

  /// No description provided for @menuReloadData.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại dữ liệu'**
  String get menuReloadData;

  /// No description provided for @menuFilterGroupsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc nhóm món'**
  String get menuFilterGroupsTitle;

  /// No description provided for @menuFilterItemsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc món bán'**
  String get menuFilterItemsTitle;

  /// No description provided for @menuFilterAllStatus.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả trạng thái'**
  String get menuFilterAllStatus;

  /// No description provided for @menuFilterAvailability.
  ///
  /// In vi, this message translates to:
  /// **'Có hàng'**
  String get menuFilterAvailability;

  /// No description provided for @menuFilterAllAvailability.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả tình trạng'**
  String get menuFilterAllAvailability;

  /// No description provided for @menuFilterSellable.
  ///
  /// In vi, this message translates to:
  /// **'Khả năng bán'**
  String get menuFilterSellable;

  /// No description provided for @menuSortSection.
  ///
  /// In vi, this message translates to:
  /// **'Sắp xếp'**
  String get menuSortSection;

  /// No description provided for @menuSortName.
  ///
  /// In vi, this message translates to:
  /// **'Tên'**
  String get menuSortName;

  /// No description provided for @menuSortDirection.
  ///
  /// In vi, this message translates to:
  /// **'Chiều sắp xếp'**
  String get menuSortDirection;

  /// No description provided for @menuFilterIngredientsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc nguyên liệu'**
  String get menuFilterIngredientsTitle;

  /// No description provided for @menuFilterTrackYes.
  ///
  /// In vi, this message translates to:
  /// **'Có theo dõi'**
  String get menuFilterTrackYes;

  /// No description provided for @menuFilterDone.
  ///
  /// In vi, this message translates to:
  /// **'Xong'**
  String get menuFilterDone;

  /// No description provided for @menuEditGroupTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sửa nhóm món'**
  String get menuEditGroupTitle;

  /// No description provided for @menuCreateGroupSubmit.
  ///
  /// In vi, this message translates to:
  /// **'Tạo nhóm'**
  String get menuCreateGroupSubmit;

  /// No description provided for @menuGroupNameField.
  ///
  /// In vi, this message translates to:
  /// **'Tên nhóm *'**
  String get menuGroupNameField;

  /// No description provided for @menuDisplayOrderField.
  ///
  /// In vi, this message translates to:
  /// **'Thứ tự hiển thị *'**
  String get menuDisplayOrderField;

  /// No description provided for @menuDisplayOrderHelper.
  ///
  /// In vi, this message translates to:
  /// **'Số nguyên từ 0 trở lên.'**
  String get menuDisplayOrderHelper;

  /// No description provided for @menuGroupActiveSwitch.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm đang hoạt động'**
  String get menuGroupActiveSwitch;

  /// No description provided for @menuAllGroups.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả nhóm'**
  String get menuAllGroups;

  /// No description provided for @menuGroupInactiveWarning.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm đang ngừng hoạt động'**
  String get menuGroupInactiveWarning;

  /// No description provided for @menuSelectGroupTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chọn nhóm món'**
  String get menuSelectGroupTitle;

  /// No description provided for @menuCurrentGroupLine.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm hiện tại: {name}'**
  String menuCurrentGroupLine(String name);

  /// No description provided for @menuCurrentGroupInactiveLine.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm hiện tại: {name} (ngừng hoạt động)'**
  String menuCurrentGroupInactiveLine(String name);

  /// No description provided for @menuSearchGroupLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tìm nhóm'**
  String get menuSearchGroupLabel;

  /// No description provided for @menuNoMatchingGroup.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy nhóm phù hợp.'**
  String get menuNoMatchingGroup;

  /// No description provided for @menuPageSummary.
  ///
  /// In vi, this message translates to:
  /// **'Trang {page}/{total}'**
  String menuPageSummary(int page, int total);

  /// No description provided for @menuGroupPrevPage.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm: trang trước'**
  String get menuGroupPrevPage;

  /// No description provided for @menuGroupNextPage.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm: trang sau'**
  String get menuGroupNextPage;

  /// No description provided for @menuCloseGroupPicker.
  ///
  /// In vi, this message translates to:
  /// **'Đóng lựa chọn nhóm'**
  String get menuCloseGroupPicker;

  /// No description provided for @menuCameraPermissionDenied.
  ///
  /// In vi, this message translates to:
  /// **'Cần cho phép dùng máy ảnh để chụp ảnh món.'**
  String get menuCameraPermissionDenied;

  /// No description provided for @menuCameraPermissionTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cần quyền máy ảnh'**
  String get menuCameraPermissionTitle;

  /// No description provided for @menuCameraPermissionBlockedMessage.
  ///
  /// In vi, this message translates to:
  /// **'Ứng dụng đang bị chặn dùng máy ảnh. Hãy bật lại trong Cài đặt để chụp ảnh món.'**
  String get menuCameraPermissionBlockedMessage;

  /// No description provided for @menuLater.
  ///
  /// In vi, this message translates to:
  /// **'Để sau'**
  String get menuLater;

  /// No description provided for @menuOpenSettings.
  ///
  /// In vi, this message translates to:
  /// **'Mở Cài đặt'**
  String get menuOpenSettings;

  /// No description provided for @menuCameraOpenError.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được máy ảnh. Vui lòng thử lại.'**
  String get menuCameraOpenError;

  /// No description provided for @menuGalleryOpenError.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được thư viện ảnh. Hãy cấp quyền cho ứng dụng trong Cài đặt.'**
  String get menuGalleryOpenError;

  /// No description provided for @menuItemImageLabel.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh món'**
  String get menuItemImageLabel;

  /// No description provided for @menuPickImage.
  ///
  /// In vi, this message translates to:
  /// **'Chọn ảnh'**
  String get menuPickImage;

  /// No description provided for @menuTakePhoto.
  ///
  /// In vi, this message translates to:
  /// **'Chụp ảnh'**
  String get menuTakePhoto;

  /// No description provided for @menuRemoveImage.
  ///
  /// In vi, this message translates to:
  /// **'Xóa ảnh'**
  String get menuRemoveImage;

  /// No description provided for @menuImagePendingUpload.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh sẽ được tải lên khi lưu món.'**
  String get menuImagePendingUpload;

  /// No description provided for @menuImageFormatHelper.
  ///
  /// In vi, this message translates to:
  /// **'JPG, PNG hoặc WebP, tối đa 5 MB.'**
  String get menuImageFormatHelper;

  /// No description provided for @menuGroupInactiveShort.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm ngừng'**
  String get menuGroupInactiveShort;

  /// No description provided for @menuTrackInventoryShort.
  ///
  /// In vi, this message translates to:
  /// **'Trừ tồn'**
  String get menuTrackInventoryShort;

  /// No description provided for @menuStoppedSelling.
  ///
  /// In vi, this message translates to:
  /// **'Ngừng bán'**
  String get menuStoppedSelling;

  /// No description provided for @menuCreatingItem.
  ///
  /// In vi, this message translates to:
  /// **'Đang thêm món…'**
  String get menuCreatingItem;

  /// No description provided for @menuSavingChanges.
  ///
  /// In vi, this message translates to:
  /// **'Đang lưu thay đổi…'**
  String get menuSavingChanges;

  /// No description provided for @menuUploadingImage.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải ảnh lên…'**
  String get menuUploadingImage;

  /// No description provided for @menuReloading.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải lại…'**
  String get menuReloading;

  /// No description provided for @menuEditItemTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sửa thông tin món'**
  String get menuEditItemTitle;

  /// No description provided for @menuSaveAndAddRecipe.
  ///
  /// In vi, this message translates to:
  /// **'Lưu & thêm công thức'**
  String get menuSaveAndAddRecipe;

  /// No description provided for @menuCreateItemSubmit.
  ///
  /// In vi, this message translates to:
  /// **'Tạo món'**
  String get menuCreateItemSubmit;

  /// No description provided for @menuEditItemGroupHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhóm hiện tại: {group}. Trạng thái và nhóm được thay đổi bằng thao tác riêng.'**
  String menuEditItemGroupHint(String group);

  /// No description provided for @menuItemNameField.
  ///
  /// In vi, this message translates to:
  /// **'Tên món *'**
  String get menuItemNameField;

  /// No description provided for @menuItemUnitField.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị *'**
  String get menuItemUnitField;

  /// No description provided for @menuItemUnitDirectHelper.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị nhập và trừ kho, ví dụ: lon, chai. Không quy đổi thùng/lon.'**
  String get menuItemUnitDirectHelper;

  /// No description provided for @menuItemUnitHelper.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: ly, phần, đĩa.'**
  String get menuItemUnitHelper;

  /// No description provided for @menuSalePriceField.
  ///
  /// In vi, this message translates to:
  /// **'Giá bán *'**
  String get menuSalePriceField;

  /// No description provided for @menuSalePriceHelper.
  ///
  /// In vi, this message translates to:
  /// **'Dùng dấu chấm, ví dụ 35000.50. Tối đa 2 chữ số thập phân.'**
  String get menuSalePriceHelper;

  /// No description provided for @menuNewItemAvailableHint.
  ///
  /// In vi, this message translates to:
  /// **'Món mới được khởi tạo ở trạng thái có hàng.'**
  String get menuNewItemAvailableHint;

  /// No description provided for @menuRefCostWillClear.
  ///
  /// In vi, this message translates to:
  /// **'Sẽ xóa cấu hình khi lưu.'**
  String get menuRefCostWillClear;

  /// No description provided for @menuRefCostWillConfirmZero.
  ///
  /// In vi, this message translates to:
  /// **'Sẽ xác nhận giá 0 khi lưu.'**
  String get menuRefCostWillConfirmZero;

  /// No description provided for @menuRefCostWillConfirmInput.
  ///
  /// In vi, this message translates to:
  /// **'Giá nhập sẽ được xác nhận khi lưu.'**
  String get menuRefCostWillConfirmInput;

  /// No description provided for @menuRefCostConfigured.
  ///
  /// In vi, this message translates to:
  /// **'Đã cấu hình giá vốn'**
  String get menuRefCostConfigured;

  /// No description provided for @menuManualRefCostLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giá vốn tham chiếu thủ công / dự phòng'**
  String get menuManualRefCostLabel;

  /// No description provided for @menuRefCostPerUnitLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giá vốn tham chiếu / đơn vị'**
  String get menuRefCostPerUnitLabel;

  /// No description provided for @menuRefCostHelperDefault.
  ///
  /// In vi, this message translates to:
  /// **'Giá cho 1 đơn vị cơ sở. Có thể bỏ trống khi tạo; nhập rõ 0 để xác nhận giá 0.'**
  String get menuRefCostHelperDefault;

  /// No description provided for @menuRefCostHelperWithUnit.
  ///
  /// In vi, this message translates to:
  /// **'Giá cho 1 {unit}. Có thể bỏ trống khi tạo; nhập rõ 0 để xác nhận giá 0.'**
  String menuRefCostHelperWithUnit(String unit);

  /// No description provided for @menuRefCostEnterOrClearError.
  ///
  /// In vi, this message translates to:
  /// **'Nhập giá hoặc chọn “Xóa cấu hình giá vốn”.'**
  String get menuRefCostEnterOrClearError;

  /// No description provided for @menuRefCostManualNote.
  ///
  /// In vi, this message translates to:
  /// **'Giá thủ công này được lưu riêng với giá vốn ước tính từ công thức.'**
  String get menuRefCostManualNote;

  /// No description provided for @menuRefCostReceiptNote.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận phiếu nhập kho sẽ tính lại giá vốn này theo bình quân.'**
  String get menuRefCostReceiptNote;

  /// No description provided for @menuRefCostConfirmZeroAction.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận giá 0'**
  String get menuRefCostConfirmZeroAction;

  /// No description provided for @menuRefCostClearAction.
  ///
  /// In vi, this message translates to:
  /// **'Xóa cấu hình giá vốn'**
  String get menuRefCostClearAction;

  /// No description provided for @menuRefCostClearTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xóa cấu hình giá vốn?'**
  String get menuRefCostClearTitle;

  /// No description provided for @menuRefCostClearMessage.
  ///
  /// In vi, this message translates to:
  /// **'Khi lưu, giá vốn tham chiếu sẽ về 0 và được đánh dấu chưa cấu hình. Công thức và lịch sử đơn vẫn được giữ.'**
  String get menuRefCostClearMessage;

  /// No description provided for @menuRefCostKeepAction.
  ///
  /// In vi, this message translates to:
  /// **'Giữ giá vốn'**
  String get menuRefCostKeepAction;

  /// No description provided for @menuRefCostClearConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Xóa cấu hình'**
  String get menuRefCostClearConfirm;

  /// No description provided for @recipeMenuUpdateScopeChanged.
  ///
  /// In vi, this message translates to:
  /// **'Phiên làm việc hoặc quyền cập nhật món đã thay đổi.'**
  String get recipeMenuUpdateScopeChanged;

  /// No description provided for @recipeMenuBusy.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác với món đang được xử lý. Vui lòng chờ.'**
  String get recipeMenuBusy;

  /// No description provided for @recipeMenuConfigVerifyFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác minh được cấu hình món. Hãy tải lại để kiểm tra.'**
  String get recipeMenuConfigVerifyFailed;

  /// No description provided for @recipeDirectStockConflict.
  ///
  /// In vi, this message translates to:
  /// **'Món đang trừ tồn trực tiếp. Hãy đổi cách theo dõi tồn kho trong “Sửa thông tin” trước khi bật công thức.'**
  String get recipeDirectStockConflict;

  /// No description provided for @recipeSavedNotEnabled.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu công thức, chưa bật sử dụng. {message}'**
  String recipeSavedNotEnabled(String message);

  /// No description provided for @recipeDisabledArchiveFailed.
  ///
  /// In vi, this message translates to:
  /// **'Đã tắt sử dụng công thức; chưa lưu trữ được phiên bản. {message}'**
  String recipeDisabledArchiveFailed(String message);

  /// No description provided for @recipeScopeChanged.
  ///
  /// In vi, this message translates to:
  /// **'Phiên làm việc hoặc quyền truy cập công thức đã thay đổi.'**
  String get recipeScopeChanged;

  /// No description provided for @recipeUnchanged.
  ///
  /// In vi, this message translates to:
  /// **'Công thức chưa có thay đổi thực tế.'**
  String get recipeUnchanged;

  /// No description provided for @recipeBaselineChanged.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản hiện hành đã thay đổi. Hãy tải lại để kiểm tra trước khi lưu; bản nháp vẫn được giữ.'**
  String get recipeBaselineChanged;

  /// No description provided for @recipeValidationError.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng kiểm tra thông tin công thức.'**
  String get recipeValidationError;

  /// No description provided for @recipeInvalidHistoryFilter.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc lịch sử không hợp lệ.'**
  String get recipeInvalidHistoryFilter;

  /// No description provided for @recipeActiveAlreadyExists.
  ///
  /// In vi, this message translates to:
  /// **'Món đã có phiên bản hiện hành. Hãy tải lại để kiểm tra.'**
  String get recipeActiveAlreadyExists;

  /// No description provided for @recipeActionBusy.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác công thức đang được xử lý. Vui lòng chờ.'**
  String get recipeActionBusy;

  /// No description provided for @recipeMutationOutcomeUnknown.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định công thức đã được lưu hay chưa. Hãy kiểm tra phiên bản hiện hành và lịch sử trước khi gửi lại.'**
  String get recipeMutationOutcomeUnknown;

  /// No description provided for @recipeCostLoadFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không thể tải dữ liệu. Vui lòng thử lại.'**
  String get recipeCostLoadFailed;

  /// No description provided for @recipeIngredientAccessRequired.
  ///
  /// In vi, this message translates to:
  /// **'Cần quyền xem danh mục nguyên liệu để tìm, thêm hoặc xác minh nguyên liệu cho công thức.'**
  String get recipeIngredientAccessRequired;

  /// No description provided for @recipeIngredientSearchMaxLength.
  ///
  /// In vi, this message translates to:
  /// **'Từ khóa tìm nguyên liệu có tối đa 100 ký tự.'**
  String get recipeIngredientSearchMaxLength;

  /// No description provided for @recipeSearchKeywordMaxLength.
  ///
  /// In vi, this message translates to:
  /// **'Từ khóa có tối đa 100 ký tự.'**
  String get recipeSearchKeywordMaxLength;

  /// No description provided for @recipeNoAccessMessage.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không có quyền xem công thức hoặc tính năng công thức chưa khả dụng.'**
  String get recipeNoAccessMessage;

  /// No description provided for @recipeLoadActiveFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được phiên bản hiện hành.'**
  String get recipeLoadActiveFailed;

  /// No description provided for @recipeNoCreatePermission.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không có quyền thiết lập công thức theo trạng thái hiện hành hiện tại.'**
  String get recipeNoCreatePermission;

  /// No description provided for @recipeNoUpdatePermission.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không có quyền tạo phiên bản mới theo trạng thái hiện hành hiện tại.'**
  String get recipeNoUpdatePermission;

  /// No description provided for @recipeActiveChangedBeforeArchive.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản hiện hành đã thay đổi. Hãy kiểm tra lại trước khi lưu trữ.'**
  String get recipeActiveChangedBeforeArchive;

  /// No description provided for @recipeMenuConfigUnverified.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác minh được cấu hình món.'**
  String get recipeMenuConfigUnverified;

  /// No description provided for @recipeNeedDisableBeforeArchive.
  ///
  /// In vi, this message translates to:
  /// **'Món đang sử dụng công thức. Cần người có quyền cập nhật món tắt sử dụng trước khi lưu trữ phiên bản.'**
  String get recipeNeedDisableBeforeArchive;

  /// No description provided for @recipeDisableAndArchiveTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tắt sử dụng và lưu trữ công thức?'**
  String get recipeDisableAndArchiveTitle;

  /// No description provided for @recipeArchiveTitle.
  ///
  /// In vi, this message translates to:
  /// **'Lưu trữ công thức?'**
  String get recipeArchiveTitle;

  /// No description provided for @recipeDisableAndArchiveMessage.
  ///
  /// In vi, this message translates to:
  /// **'Tắt sử dụng công thức cho các lượt gửi món tiếp theo, sau đó lưu trữ phiên bản {version}. Dòng món đã chốt và lịch sử vẫn giữ nguyên.'**
  String recipeDisableAndArchiveMessage(int version);

  /// No description provided for @recipeArchiveMessage.
  ///
  /// In vi, this message translates to:
  /// **'Lưu trữ phiên bản {version}? Công thức và lịch sử vẫn được giữ. Nếu món đang bật sử dụng, cần tắt bằng quyền cập nhật món trước.'**
  String recipeArchiveMessage(int version);

  /// No description provided for @recipeDisableAndArchiveConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Tắt và lưu trữ'**
  String get recipeDisableAndArchiveConfirm;

  /// No description provided for @recipeArchiveConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Lưu trữ'**
  String get recipeArchiveConfirm;

  /// No description provided for @recipeArchivedSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu trữ phiên bản {version}.'**
  String recipeArchivedSuccess(int version);

  /// No description provided for @recipeArchivedVerifyFailed.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu trữ phiên bản {version}. Chưa xác minh được phiên bản hiện hành: {error}'**
  String recipeArchivedVerifyFailed(int version, String error);

  /// No description provided for @recipeSavedNoRecipeNotice.
  ///
  /// In vi, this message translates to:
  /// **'Món đã lưu nhưng chưa có công thức, kho sẽ chưa được trừ.'**
  String get recipeSavedNoRecipeNotice;

  /// No description provided for @recipeNoActiveTitle.
  ///
  /// In vi, this message translates to:
  /// **'Món chưa có phiên bản hiện hành'**
  String get recipeNoActiveTitle;

  /// No description provided for @recipeNoActiveSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Thiết lập sản lượng và nguyên liệu cho cả công thức. Bạn vẫn có thể xem các phiên bản trong Lịch sử.'**
  String get recipeNoActiveSubtitle;

  /// No description provided for @recipeSetupAction.
  ///
  /// In vi, this message translates to:
  /// **'Thiết lập công thức'**
  String get recipeSetupAction;

  /// No description provided for @recipeCreateVersionAction.
  ///
  /// In vi, this message translates to:
  /// **'Tạo phiên bản mới'**
  String get recipeCreateVersionAction;

  /// No description provided for @recipeActionsTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác công thức'**
  String get recipeActionsTooltip;

  /// No description provided for @recipeArchiveAction.
  ///
  /// In vi, this message translates to:
  /// **'Lưu trữ công thức'**
  String get recipeArchiveAction;

  /// No description provided for @recipeSortVersion.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản'**
  String get recipeSortVersion;

  /// No description provided for @recipeNoHistory.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có lịch sử công thức.'**
  String get recipeNoHistory;

  /// No description provided for @recipeVersionLabel.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản {version}'**
  String recipeVersionLabel(int version);

  /// No description provided for @recipeActiveStatus.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản hiện hành'**
  String get recipeActiveStatus;

  /// No description provided for @recipeArchivedStatus.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu trữ'**
  String get recipeArchivedStatus;

  /// No description provided for @recipeYieldLine.
  ///
  /// In vi, this message translates to:
  /// **'Sản lượng: {quantity} {unit}'**
  String recipeYieldLine(String quantity, String unit);

  /// No description provided for @recipeIngredientCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} nguyên liệu'**
  String recipeIngredientCount(int count);

  /// No description provided for @recipeUpdatedLine.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật: {date}'**
  String recipeUpdatedLine(String date);

  /// No description provided for @recipeViewDetails.
  ///
  /// In vi, this message translates to:
  /// **'Xem chi tiết'**
  String get recipeViewDetails;

  /// No description provided for @recipeHistoryPrevPage.
  ///
  /// In vi, this message translates to:
  /// **'Trang lịch sử trước'**
  String get recipeHistoryPrevPage;

  /// No description provided for @recipeHistoryPageSummary.
  ///
  /// In vi, this message translates to:
  /// **'Trang {page}/{total} • {count} công thức'**
  String recipeHistoryPageSummary(int page, int total, int count);

  /// No description provided for @recipeHistoryNextPage.
  ///
  /// In vi, this message translates to:
  /// **'Trang lịch sử sau'**
  String get recipeHistoryNextPage;

  /// No description provided for @recipeRefreshTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Làm mới công thức'**
  String get recipeRefreshTooltip;

  /// No description provided for @recipeMenuItemUnitLine.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị món: {unit}'**
  String recipeMenuItemUnitLine(String unit);

  /// No description provided for @recipeMenuLoadFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được thông tin danh mục món: {error}'**
  String recipeMenuLoadFailed(String error);

  /// No description provided for @recipeHistoryTab.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử'**
  String get recipeHistoryTab;

  /// No description provided for @recipeDetailTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết công thức'**
  String get recipeDetailTitle;

  /// No description provided for @recipeReuseForNewVersion.
  ///
  /// In vi, this message translates to:
  /// **'Dùng nội dung này tạo phiên bản mới'**
  String get recipeReuseForNewVersion;

  /// No description provided for @recipeApplicationOnLine.
  ///
  /// In vi, this message translates to:
  /// **'Sử dụng công thức: Đang bật'**
  String get recipeApplicationOnLine;

  /// No description provided for @recipeApplicationOffLine.
  ///
  /// In vi, this message translates to:
  /// **'Sử dụng công thức: Đang tắt'**
  String get recipeApplicationOffLine;

  /// No description provided for @recipeApplicationDirectNotice.
  ///
  /// In vi, this message translates to:
  /// **'Món đang trừ tồn trực tiếp nên chưa dùng công thức. Hãy đổi cách theo dõi tồn kho trong “Sửa thông tin”.'**
  String get recipeApplicationDirectNotice;

  /// No description provided for @recipeMenuConfigNotLoaded.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được cấu hình món.'**
  String get recipeMenuConfigNotLoaded;

  /// No description provided for @recipeApplicationEnabledSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Đang dùng công thức cho những lượt gửi món tiếp theo.'**
  String get recipeApplicationEnabledSubtitle;

  /// No description provided for @recipeApplicationDisabledSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Đang tắt. Các phiên bản công thức vẫn được giữ.'**
  String get recipeApplicationDisabledSubtitle;

  /// No description provided for @recipeApplicationFeatureRequired.
  ///
  /// In vi, this message translates to:
  /// **'Cần tính năng quản lý công thức để bật. Bạn vẫn có thể tắt nếu món đang sử dụng công thức.'**
  String get recipeApplicationFeatureRequired;

  /// No description provided for @recipeReloadMenuConfig.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại cấu hình món'**
  String get recipeReloadMenuConfig;

  /// No description provided for @recipeCostPanelTitle.
  ///
  /// In vi, this message translates to:
  /// **'Giá bán & giá vốn'**
  String get recipeCostPanelTitle;

  /// No description provided for @recipeCostRefreshAction.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật ước tính'**
  String get recipeCostRefreshAction;

  /// No description provided for @recipeCostConfigureIngredient.
  ///
  /// In vi, this message translates to:
  /// **'Cấu hình giá nguyên liệu'**
  String get recipeCostConfigureIngredient;

  /// No description provided for @recipeCostRetryCost.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại giá vốn'**
  String get recipeCostRetryCost;

  /// No description provided for @recipeCostSaleLoadFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được giá bán: {error}'**
  String recipeCostSaleLoadFailed(String error);

  /// No description provided for @recipeCostRetrySale.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại giá bán'**
  String get recipeCostRetrySale;

  /// No description provided for @recipeCostStaleNotice.
  ///
  /// In vi, this message translates to:
  /// **'Kết quả lần tải trước. Cần cập nhật để đối chiếu giá mới nhất.'**
  String get recipeCostStaleNotice;

  /// No description provided for @recipeCostSaleStaleNotice.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin món hoặc giá tham chiếu đã thay đổi. Hãy cập nhật trước khi so sánh.'**
  String get recipeCostSaleStaleNotice;

  /// No description provided for @recipeCostCurrentSaleLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giá bán hiện tại'**
  String get recipeCostCurrentSaleLabel;

  /// No description provided for @recipeCostCurrentSaleUnitLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giá bán hiện tại / {unit}'**
  String recipeCostCurrentSaleUnitLabel(String unit);

  /// No description provided for @recipeCostLoading.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải…'**
  String get recipeCostLoading;

  /// No description provided for @recipeCostNoData.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có dữ liệu'**
  String get recipeCostNoData;

  /// No description provided for @recipeCostNoMenuPermission.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có quyền xem thực đơn.'**
  String get recipeCostNoMenuPermission;

  /// No description provided for @recipeCostCurrencyPending.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định tiền tệ; chờ kết quả ước tính.'**
  String get recipeCostCurrencyPending;

  /// No description provided for @recipeCostManualNote.
  ///
  /// In vi, this message translates to:
  /// **'Lưu riêng trên món; không thay thế ước tính công thức.'**
  String get recipeCostManualNote;

  /// No description provided for @recipeCostEstimatedLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giá vốn ước tính'**
  String get recipeCostEstimatedLabel;

  /// No description provided for @recipeCostEstimatedUnitLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giá vốn ước tính / {unit}'**
  String recipeCostEstimatedUnitLabel(String unit);

  /// No description provided for @recipeCostMarginLabel.
  ///
  /// In vi, this message translates to:
  /// **'Chênh lệch trước chi phí khác'**
  String get recipeCostMarginLabel;

  /// No description provided for @recipeCostNotComparable.
  ///
  /// In vi, this message translates to:
  /// **'Chưa thể so sánh'**
  String get recipeCostNotComparable;

  /// No description provided for @recipeCostRatioLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tỷ lệ giá vốn / giá bán'**
  String get recipeCostRatioLabel;

  /// No description provided for @recipeCostCannotCompute.
  ///
  /// In vi, this message translates to:
  /// **'Chưa thể tính'**
  String get recipeCostCannotCompute;

  /// No description provided for @recipeCostNotApplicable.
  ///
  /// In vi, this message translates to:
  /// **'Không áp dụng'**
  String get recipeCostNotApplicable;

  /// No description provided for @recipeCostRatioFormula.
  ///
  /// In vi, this message translates to:
  /// **'Giá vốn ÷ giá bán × 100%'**
  String get recipeCostRatioFormula;

  /// No description provided for @recipeCostCompareNoSalePrice.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có giá bán hiện tại để đối chiếu.'**
  String get recipeCostCompareNoSalePrice;

  /// No description provided for @recipeCostCompareCurrencyMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định được hai giá cùng loại tiền.'**
  String get recipeCostCompareCurrencyMismatch;

  /// No description provided for @recipeCostCompareUnitMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị bán khác đơn vị sản lượng; không quy đổi tự động.'**
  String get recipeCostCompareUnitMismatch;

  /// No description provided for @recipeCostHigherThanSaleWarning.
  ///
  /// In vi, this message translates to:
  /// **'Giá vốn ước tính cao hơn giá bán.'**
  String get recipeCostHigherThanSaleWarning;

  /// No description provided for @recipeCostExcludesOtherCosts.
  ///
  /// In vi, this message translates to:
  /// **'Chưa bao gồm nhân công, vận hành, thuế, phí và các chi phí khác.'**
  String get recipeCostExcludesOtherCosts;

  /// No description provided for @recipeCostTotalBatch.
  ///
  /// In vi, this message translates to:
  /// **'Tổng giá vốn cả mẻ: {amount}'**
  String recipeCostTotalBatch(String amount);

  /// No description provided for @recipeCostVersionStatus.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản {version} · {status}'**
  String recipeCostVersionStatus(int version, String status);

  /// No description provided for @recipeCostBasisNote.
  ///
  /// In vi, this message translates to:
  /// **'Ước tính theo giá vốn tham chiếu hiện tại của nguyên liệu.'**
  String get recipeCostBasisNote;

  /// No description provided for @recipeCostHistoricalNote.
  ///
  /// In vi, this message translates to:
  /// **'Định lượng thuộc phiên bản đã chọn; giá nguyên liệu là giá hiện tại, không phải giá vốn lịch sử.'**
  String get recipeCostHistoricalNote;

  /// No description provided for @recipeCostEstimatedAt.
  ///
  /// In vi, this message translates to:
  /// **'Thời điểm ước tính: {date}'**
  String recipeCostEstimatedAt(String date);

  /// No description provided for @recipeCostWarningsHeader.
  ///
  /// In vi, this message translates to:
  /// **'Cảnh báo giá tham chiếu:\n{details}'**
  String recipeCostWarningsHeader(String details);

  /// No description provided for @recipeCostBreakdownTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chi phí theo nguyên liệu ({count})'**
  String recipeCostBreakdownTitle(int count);

  /// No description provided for @recipeCostColIngredientSku.
  ///
  /// In vi, this message translates to:
  /// **'Nguyên liệu / SKU'**
  String get recipeCostColIngredientSku;

  /// No description provided for @recipeCostColUnit.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị'**
  String get recipeCostColUnit;

  /// No description provided for @recipeCostColQuantity.
  ///
  /// In vi, this message translates to:
  /// **'Lượng dùng'**
  String get recipeCostColQuantity;

  /// No description provided for @recipeCostColWaste.
  ///
  /// In vi, this message translates to:
  /// **'Hao hụt'**
  String get recipeCostColWaste;

  /// No description provided for @recipeCostColGrossQuantity.
  ///
  /// In vi, this message translates to:
  /// **'Lượng tính giá'**
  String get recipeCostColGrossQuantity;

  /// No description provided for @recipeCostColUnitCost.
  ///
  /// In vi, this message translates to:
  /// **'Giá tham chiếu / đơn vị'**
  String get recipeCostColUnitCost;

  /// No description provided for @recipeCostColLineCost.
  ///
  /// In vi, this message translates to:
  /// **'Thành tiền'**
  String get recipeCostColLineCost;

  /// No description provided for @recipeCostCheckRefPrice.
  ///
  /// In vi, this message translates to:
  /// **'⚠ Giá tham chiếu cần kiểm tra'**
  String get recipeCostCheckRefPrice;

  /// No description provided for @recipeQuantityLine.
  ///
  /// In vi, this message translates to:
  /// **'Lượng dùng: {quantity} {unit}'**
  String recipeQuantityLine(String quantity, String unit);

  /// No description provided for @recipeWasteLine.
  ///
  /// In vi, this message translates to:
  /// **'Hao hụt: {percent}%'**
  String recipeWasteLine(String percent);

  /// No description provided for @recipeCostGrossQuantityLine.
  ///
  /// In vi, this message translates to:
  /// **'Lượng tính giá: {quantity} {unit}'**
  String recipeCostGrossQuantityLine(String quantity, String unit);

  /// No description provided for @recipeCostUnitPriceLine.
  ///
  /// In vi, this message translates to:
  /// **'Giá tham chiếu: {price}/{unit}'**
  String recipeCostUnitPriceLine(String price, String unit);

  /// No description provided for @recipeCostLineTotal.
  ///
  /// In vi, this message translates to:
  /// **'Thành tiền: {amount}'**
  String recipeCostLineTotal(String amount);

  /// No description provided for @recipeYieldHeading.
  ///
  /// In vi, this message translates to:
  /// **'Định lượng bên dưới dùng để tạo ra {quantity} {unit}'**
  String recipeYieldHeading(String quantity, String unit);

  /// No description provided for @recipeReconcilePermissionRequired.
  ///
  /// In vi, this message translates to:
  /// **'Cần quyền xem món và xem nguyên liệu để đối chiếu đơn vị, tình trạng hiện tại trước khi dùng lại lịch sử. Nội dung lịch sử vẫn được giữ để xem.'**
  String get recipeReconcilePermissionRequired;

  /// No description provided for @recipeVerifyMenuUnitFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác minh được đơn vị món: {error}'**
  String recipeVerifyMenuUnitFailed(String error);

  /// No description provided for @recipeMenuUnitChangedHistory.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị món đã đổi. Hãy nhập lại sản lượng theo đơn vị {unit}; số lượng cũ không được quy đổi.'**
  String recipeMenuUnitChangedHistory(String unit);

  /// No description provided for @recipeIngredientInactiveBlocked.
  ///
  /// In vi, this message translates to:
  /// **'Nguyên liệu không còn hoạt động. Hãy thay hoặc bỏ dòng này.'**
  String get recipeIngredientInactiveBlocked;

  /// No description provided for @recipeIngredientUnitChanged.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị đã đổi từ {oldUnit} sang {newUnit}. Hãy nhập lại lượng dùng; không tự quy đổi.'**
  String recipeIngredientUnitChanged(String oldUnit, String newUnit);

  /// No description provided for @recipeIngredientDeletedBlocked.
  ///
  /// In vi, this message translates to:
  /// **'Nguyên liệu đã bị xóa hoặc không còn truy cập được. Hãy thay hoặc bỏ dòng này.'**
  String get recipeIngredientDeletedBlocked;

  /// No description provided for @recipeIngredientVerifyFailed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác minh được nguyên liệu: {error} Hãy thay hoặc bỏ dòng này.'**
  String recipeIngredientVerifyFailed(String error);

  /// No description provided for @recipeDiscardTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ thay đổi công thức?'**
  String get recipeDiscardTitle;

  /// No description provided for @recipeDiscardMessage.
  ///
  /// In vi, this message translates to:
  /// **'Bản nháp chưa lưu sẽ bị bỏ. Phiên bản hiện hành không thay đổi.'**
  String get recipeDiscardMessage;

  /// No description provided for @recipeDiscardConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ bản nháp'**
  String get recipeDiscardConfirm;

  /// No description provided for @recipeEnterReplacementQuantity.
  ///
  /// In vi, this message translates to:
  /// **'Hãy nhập lượng dùng cho nguyên liệu thay thế.'**
  String get recipeEnterReplacementQuantity;

  /// No description provided for @recipeIngredientCountRangeError.
  ///
  /// In vi, this message translates to:
  /// **'Công thức cần từ 1 đến 100 nguyên liệu.'**
  String get recipeIngredientCountRangeError;

  /// No description provided for @recipeDuplicateIngredientError.
  ///
  /// In vi, this message translates to:
  /// **'Nguyên liệu đã có trong công thức.'**
  String get recipeDuplicateIngredientError;

  /// No description provided for @recipeVerifyUnitPermissionRequired.
  ///
  /// In vi, this message translates to:
  /// **'Cần quyền xem món để xác minh đơn vị sản lượng trước khi thiết lập công thức.'**
  String get recipeVerifyUnitPermissionRequired;

  /// No description provided for @recipeMenuUnitChangedSave.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị món đã đổi. Hãy nhập lại sản lượng theo đơn vị {unit}; không tự quy đổi.'**
  String recipeMenuUnitChangedSave(String unit);

  /// No description provided for @recipeVerifyIngredientsPermissionRequired.
  ///
  /// In vi, this message translates to:
  /// **'Cần quyền xem nguyên liệu để xác minh các nguyên liệu mới chọn.'**
  String get recipeVerifyIngredientsPermissionRequired;

  /// No description provided for @recipeCheckedNoActive.
  ///
  /// In vi, this message translates to:
  /// **'Đã kiểm tra dữ liệu mới nhất. Món chưa có phiên bản hiện hành. Bản nháp của bạn được giữ nguyên. Hãy xem lại dữ liệu trước khi quyết định lưu hoặc tải lại bản nháp.'**
  String get recipeCheckedNoActive;

  /// No description provided for @recipeCheckedWithActive.
  ///
  /// In vi, this message translates to:
  /// **'Đã kiểm tra dữ liệu mới nhất. Phiên bản hiện hành phiên bản {version}. Bản nháp của bạn được giữ nguyên. Hãy xem lại dữ liệu trước khi quyết định lưu hoặc tải lại bản nháp.'**
  String recipeCheckedWithActive(int version);

  /// No description provided for @recipeReloadDraftTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại bản nháp từ phiên bản hiện hành?'**
  String get recipeReloadDraftTitle;

  /// No description provided for @recipeReloadDraftMessage.
  ///
  /// In vi, this message translates to:
  /// **'Bản nháp hiện tại sẽ bị thay bằng dữ liệu mới nhất. Bạn cần xem lại trước khi lưu.'**
  String get recipeReloadDraftMessage;

  /// No description provided for @recipeReloadDraftConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Thay bản nháp'**
  String get recipeReloadDraftConfirm;

  /// No description provided for @recipeNoSavePermissionLatest.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không có quyền lưu công thức theo trạng thái mới nhất.'**
  String get recipeNoSavePermissionLatest;

  /// No description provided for @recipeVerifyUnitNeedMenuPermission.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác minh được đơn vị món hiện tại. Cần quyền xem món.'**
  String get recipeVerifyUnitNeedMenuPermission;

  /// No description provided for @recipeVerifyUnitWithError.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác minh được đơn vị món hiện tại. {error}'**
  String recipeVerifyUnitWithError(String error);

  /// No description provided for @recipeIngredientQuantityField.
  ///
  /// In vi, this message translates to:
  /// **'Lượng dùng cho cả công thức'**
  String get recipeIngredientQuantityField;

  /// No description provided for @recipeUnitHelper.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị: {unit}'**
  String recipeUnitHelper(String unit);

  /// No description provided for @recipeWastePercentField.
  ///
  /// In vi, this message translates to:
  /// **'Hao hụt (%)'**
  String get recipeWastePercentField;

  /// No description provided for @recipeWastePercentHelper.
  ///
  /// In vi, this message translates to:
  /// **'Từ 0 đến 100'**
  String get recipeWastePercentHelper;

  /// No description provided for @recipeReplaceIngredient.
  ///
  /// In vi, this message translates to:
  /// **'Thay nguyên liệu'**
  String get recipeReplaceIngredient;

  /// No description provided for @recipeRemoveIngredient.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ khỏi công thức'**
  String get recipeRemoveIngredient;

  /// No description provided for @recipeCheckActiveAndHistory.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra hiện hành và lịch sử'**
  String get recipeCheckActiveAndHistory;

  /// No description provided for @recipeReloadDraft.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại bản nháp'**
  String get recipeReloadDraft;

  /// No description provided for @recipeSavedEnableOnlyNotice.
  ///
  /// In vi, this message translates to:
  /// **'Công thức đã được lưu. Chỉ cần kiểm tra và bật sử dụng; không lưu lại công thức.'**
  String get recipeSavedEnableOnlyNotice;

  /// No description provided for @recipeCheckAndEnable.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra và bật sử dụng'**
  String get recipeCheckAndEnable;

  /// No description provided for @recipeNeedMenuUnitToSetup.
  ///
  /// In vi, this message translates to:
  /// **'Cần quyền xem món và dữ liệu đơn vị món hiện tại để thiết lập công thức.'**
  String get recipeNeedMenuUnitToSetup;

  /// No description provided for @recipeVerifyingHistoryNotice.
  ///
  /// In vi, this message translates to:
  /// **'Đang đối chiếu món và nguyên liệu hiện tại. Bản lịch sử không được kích hoạt trực tiếp.'**
  String get recipeVerifyingHistoryNotice;

  /// No description provided for @recipeYieldSectionTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sản lượng công thức'**
  String get recipeYieldSectionTitle;

  /// No description provided for @recipeYieldField.
  ///
  /// In vi, this message translates to:
  /// **'Sản lượng của cả công thức'**
  String get recipeYieldField;

  /// No description provided for @recipeYieldUnitUnavailableHelper.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị theo món; chưa có dữ liệu danh mục được phép đọc.'**
  String get recipeYieldUnitUnavailableHelper;

  /// No description provided for @recipeYieldUnitReadOnlyHelper.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị: {unit} (chỉ đọc)'**
  String recipeYieldUnitReadOnlyHelper(String unit);

  /// No description provided for @recipeYieldExample.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: công thức tạo ra 10 tô thì lượng nguyên liệu bên dưới là lượng dùng cho cả 10 tô.'**
  String get recipeYieldExample;

  /// No description provided for @recipeIngredientsSectionTitle.
  ///
  /// In vi, this message translates to:
  /// **'Danh sách nguyên liệu ({count}/100)'**
  String recipeIngredientsSectionTitle(int count);

  /// No description provided for @recipeNoIngredientViewNotice.
  ///
  /// In vi, this message translates to:
  /// **'Cần quyền xem nguyên liệu để thêm hoặc thay nguyên liệu. Bạn vẫn có thể chỉnh định lượng các dòng snapshot đang có.'**
  String get recipeNoIngredientViewNotice;

  /// No description provided for @recipeMaxIngredientsReached.
  ///
  /// In vi, this message translates to:
  /// **'Đã đạt giới hạn 100 nguyên liệu.'**
  String get recipeMaxIngredientsReached;

  /// No description provided for @recipeSaveDoesNotEnableNote.
  ///
  /// In vi, this message translates to:
  /// **'Lưu công thức không tự bật sử dụng. Phiên bản hiện hành và lựa chọn sử dụng được quản lý riêng.'**
  String get recipeSaveDoesNotEnableNote;

  /// No description provided for @recipeProcessing.
  ///
  /// In vi, this message translates to:
  /// **'Đang xử lý…'**
  String get recipeProcessing;

  /// No description provided for @recipeSaveAction.
  ///
  /// In vi, this message translates to:
  /// **'Lưu công thức'**
  String get recipeSaveAction;

  /// No description provided for @recipeSaveAndEnableAction.
  ///
  /// In vi, this message translates to:
  /// **'Lưu & sử dụng công thức'**
  String get recipeSaveAndEnableAction;

  /// No description provided for @recipePickerTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chọn nguyên liệu'**
  String get recipePickerTitle;

  /// No description provided for @recipePickerPermissionRequired.
  ///
  /// In vi, this message translates to:
  /// **'Cần quyền xem nguyên liệu để tìm hoặc thay nguyên liệu.'**
  String get recipePickerPermissionRequired;

  /// No description provided for @recipePickerSearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm tên hoặc SKU'**
  String get recipePickerSearchHint;

  /// No description provided for @recipePickerSelectedCount.
  ///
  /// In vi, this message translates to:
  /// **'Đã chọn thêm {selected}/{max} nguyên liệu'**
  String recipePickerSelectedCount(int selected, int max);

  /// No description provided for @recipePickerEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không có nguyên liệu phù hợp.'**
  String get recipePickerEmpty;

  /// No description provided for @recipePickerAlreadyInRecipe.
  ///
  /// In vi, this message translates to:
  /// **'Đã có trong công thức'**
  String get recipePickerAlreadyInRecipe;

  /// No description provided for @recipePickerPrevPage.
  ///
  /// In vi, this message translates to:
  /// **'Trang trước'**
  String get recipePickerPrevPage;

  /// No description provided for @recipePickerNextPage.
  ///
  /// In vi, this message translates to:
  /// **'Trang sau'**
  String get recipePickerNextPage;

  /// No description provided for @recipePickerAddCount.
  ///
  /// In vi, this message translates to:
  /// **'Thêm {count} nguyên liệu'**
  String recipePickerAddCount(int count);

  /// No description provided for @invAlertStatusOpen.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xem'**
  String get invAlertStatusOpen;

  /// No description provided for @invAlertStatusAcknowledged.
  ///
  /// In vi, this message translates to:
  /// **'Đã xem'**
  String get invAlertStatusAcknowledged;

  /// No description provided for @invAlertStatusResolved.
  ///
  /// In vi, this message translates to:
  /// **'Đã kết thúc'**
  String get invAlertStatusResolved;

  /// No description provided for @invAlertResStockRecovered.
  ///
  /// In vi, this message translates to:
  /// **'Tồn đã vượt ngưỡng'**
  String get invAlertResStockRecovered;

  /// No description provided for @invAlertResThresholdDisabled.
  ///
  /// In vi, this message translates to:
  /// **'Đã tắt ngưỡng cảnh báo'**
  String get invAlertResThresholdDisabled;

  /// No description provided for @invAlertResWarehouseInactive.
  ///
  /// In vi, this message translates to:
  /// **'Kho ngừng hoạt động'**
  String get invAlertResWarehouseInactive;

  /// No description provided for @invAlertResWarehouseDeleted.
  ///
  /// In vi, this message translates to:
  /// **'Kho đã xóa'**
  String get invAlertResWarehouseDeleted;

  /// No description provided for @invAlertResIngredientUntracked.
  ///
  /// In vi, this message translates to:
  /// **'Hàng hóa ngừng theo dõi tồn'**
  String get invAlertResIngredientUntracked;

  /// No description provided for @invAlertResIngredientDeleted.
  ///
  /// In vi, this message translates to:
  /// **'Hàng hóa đã xóa'**
  String get invAlertResIngredientDeleted;

  /// No description provided for @invAlertResUnitChanged.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị hàng hóa đã thay đổi'**
  String get invAlertResUnitChanged;

  /// No description provided for @invAuditStatusDraft.
  ///
  /// In vi, this message translates to:
  /// **'Nháp'**
  String get invAuditStatusDraft;

  /// No description provided for @invAuditStatusCounting.
  ///
  /// In vi, this message translates to:
  /// **'Đang kiểm kê'**
  String get invAuditStatusCounting;

  /// No description provided for @invAuditStatusConfirmed.
  ///
  /// In vi, this message translates to:
  /// **'Đã chốt kiểm kê'**
  String get invAuditStatusConfirmed;

  /// No description provided for @invAuditStatusCancelled.
  ///
  /// In vi, this message translates to:
  /// **'Đã hủy'**
  String get invAuditStatusCancelled;

  /// No description provided for @invDocTypeReceipt.
  ///
  /// In vi, this message translates to:
  /// **'Nhập kho'**
  String get invDocTypeReceipt;

  /// No description provided for @invDocTypeIssue.
  ///
  /// In vi, this message translates to:
  /// **'Xuất kho'**
  String get invDocTypeIssue;

  /// No description provided for @invDocTypeAdjustment.
  ///
  /// In vi, this message translates to:
  /// **'Điều chỉnh'**
  String get invDocTypeAdjustment;

  /// No description provided for @invDocStatusDraft.
  ///
  /// In vi, this message translates to:
  /// **'Nháp'**
  String get invDocStatusDraft;

  /// No description provided for @invDocStatusConfirmed.
  ///
  /// In vi, this message translates to:
  /// **'Đã xác nhận'**
  String get invDocStatusConfirmed;

  /// No description provided for @invDocStatusCancelled.
  ///
  /// In vi, this message translates to:
  /// **'Đã hủy'**
  String get invDocStatusCancelled;

  /// No description provided for @invAdjIncrease.
  ///
  /// In vi, this message translates to:
  /// **'Tăng'**
  String get invAdjIncrease;

  /// No description provided for @invAdjDecrease.
  ///
  /// In vi, this message translates to:
  /// **'Giảm'**
  String get invAdjDecrease;

  /// No description provided for @invTxTypeRecipeUse.
  ///
  /// In vi, this message translates to:
  /// **'Tiêu thụ theo món'**
  String get invTxTypeRecipeUse;

  /// No description provided for @invTxTypeDirectUse.
  ///
  /// In vi, this message translates to:
  /// **'Trừ kho trực tiếp'**
  String get invTxTypeDirectUse;

  /// No description provided for @invTxTypeReceipt.
  ///
  /// In vi, this message translates to:
  /// **'Nhập kho'**
  String get invTxTypeReceipt;

  /// No description provided for @invTxTypeIssue.
  ///
  /// In vi, this message translates to:
  /// **'Xuất kho'**
  String get invTxTypeIssue;

  /// No description provided for @invTxTypeAdjIncrease.
  ///
  /// In vi, this message translates to:
  /// **'Điều chỉnh tăng'**
  String get invTxTypeAdjIncrease;

  /// No description provided for @invTxTypeAdjDecrease.
  ///
  /// In vi, this message translates to:
  /// **'Điều chỉnh giảm'**
  String get invTxTypeAdjDecrease;

  /// No description provided for @invTxSourceDocument.
  ///
  /// In vi, this message translates to:
  /// **'Chứng từ kho'**
  String get invTxSourceDocument;

  /// No description provided for @invTxSourceOrderItem.
  ///
  /// In vi, this message translates to:
  /// **'Dòng món'**
  String get invTxSourceOrderItem;

  /// No description provided for @invItemTypeMenuItem.
  ///
  /// In vi, this message translates to:
  /// **'Món bán'**
  String get invItemTypeMenuItem;

  /// No description provided for @invItemTypeIngredient.
  ///
  /// In vi, this message translates to:
  /// **'Nguyên liệu'**
  String get invItemTypeIngredient;

  /// No description provided for @invErrScopeChanged.
  ///
  /// In vi, this message translates to:
  /// **'Phiên làm việc hoặc quyền quản lý kho đã thay đổi.'**
  String get invErrScopeChanged;

  /// No description provided for @invErrBusy.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác trên dữ liệu này đang được xử lý.'**
  String get invErrBusy;

  /// No description provided for @invErrInvalidResponse.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác minh được dữ liệu kho. Hãy tải lại để kiểm tra.'**
  String get invErrInvalidResponse;

  /// No description provided for @invErrValidation.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng kiểm tra thông tin đã nhập.'**
  String get invErrValidation;

  /// No description provided for @invErrAlertFilterInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc chưa hợp lệ. Từ khóa tối đa 100 ký tự; thời gian bắt đầu phải trước kết thúc.'**
  String get invErrAlertFilterInvalid;

  /// No description provided for @invErrAlertPollInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được cập nhật cảnh báo. Hệ thống sẽ thử lại.'**
  String get invErrAlertPollInvalid;

  /// No description provided for @invAlertNoticeMany.
  ///
  /// In vi, this message translates to:
  /// **'Có nhiều cảnh báo tồn thấp mới.'**
  String get invAlertNoticeMany;

  /// No description provided for @invAlertNoticeSingle.
  ///
  /// In vi, this message translates to:
  /// **'Có cảnh báo tồn thấp mới.'**
  String get invAlertNoticeSingle;

  /// No description provided for @invAlertNoticeCount.
  ///
  /// In vi, this message translates to:
  /// **'Có {count} cảnh báo tồn thấp mới.'**
  String invAlertNoticeCount(int count);

  /// No description provided for @invErrFilterKeywordMax.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc không hợp lệ; từ khóa tối đa 100 ký tự.'**
  String get invErrFilterKeywordMax;

  /// No description provided for @invErrKeywordMax.
  ///
  /// In vi, this message translates to:
  /// **'Từ khóa tối đa 100 ký tự.'**
  String get invErrKeywordMax;

  /// No description provided for @invErrConcurrentBalance.
  ///
  /// In vi, this message translates to:
  /// **'Tồn hoặc lượng giữ chỗ vừa thay đổi. Hãy tải lại để đối chiếu trước khi sửa ngưỡng.'**
  String get invErrConcurrentBalance;

  /// No description provided for @invErrBalanceChanged.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu tồn đã thay đổi. Hãy tải lại để kiểm tra.'**
  String get invErrBalanceChanged;

  /// No description provided for @invErrFilterDateRangeInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc hoặc khoảng thời gian không hợp lệ.'**
  String get invErrFilterDateRangeInvalid;

  /// No description provided for @invErrFilterDaysInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc hoặc khoảng ngày không hợp lệ.'**
  String get invErrFilterDaysInvalid;

  /// No description provided for @invErrWarehouseInactiveOrInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Kho đã ngừng hoạt động hoặc không còn hợp lệ.'**
  String get invErrWarehouseInactiveOrInvalid;

  /// No description provided for @invErrAuditCountRequired.
  ///
  /// In vi, this message translates to:
  /// **'Nhập số đếm; ô trống không xóa số đã lưu.'**
  String get invErrAuditCountRequired;

  /// No description provided for @invErrAuditCountFormat.
  ///
  /// In vi, this message translates to:
  /// **'Số không âm, tối đa 11 chữ số nguyên và 3 số lẻ.'**
  String get invErrAuditCountFormat;

  /// No description provided for @invErrLineNoteMax.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú dòng tối đa 1000 ký tự.'**
  String get invErrLineNoteMax;

  /// No description provided for @invErrAuditConcurrent.
  ///
  /// In vi, this message translates to:
  /// **'Phiên đã thay đổi trên máy chủ. Bản nhập được giữ; hãy đối chiếu trước khi lưu.'**
  String get invErrAuditConcurrent;

  /// No description provided for @invErrAuditItemFilterInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc dòng kiểm kê không hợp lệ.'**
  String get invErrAuditItemFilterInvalid;

  /// No description provided for @invErrAuditNoteInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Chưa thể sửa hoặc ghi chú vượt 2000 ký tự.'**
  String get invErrAuditNoteInvalid;

  /// No description provided for @invAuditPartialSaved.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu {saved} dòng; còn {remaining} dòng chưa được xác nhận lưu.'**
  String invAuditPartialSaved(int saved, int remaining);

  /// No description provided for @invAuditSavedCounts.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu {count} dòng số đếm.'**
  String invAuditSavedCounts(int count);

  /// No description provided for @invAuditVerifyConfirmed.
  ///
  /// In vi, this message translates to:
  /// **'Đã đối chiếu và xác nhận kết quả trên máy chủ.'**
  String get invAuditVerifyConfirmed;

  /// No description provided for @invAuditVerifyLoaded.
  ///
  /// In vi, this message translates to:
  /// **'Đã tải dữ liệu mới. Hãy đối chiếu bản nhập trước khi tiếp tục.'**
  String get invAuditVerifyLoaded;

  /// No description provided for @invAuditVerifyUnconfirmed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác nhận yêu cầu đã được áp dụng. Bản nhập và yêu cầu ban đầu được giữ để đối chiếu.'**
  String get invAuditVerifyUnconfirmed;

  /// No description provided for @invErrItemMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Hàng hóa không phù hợp phiếu/kho hiện tại.'**
  String get invErrItemMismatch;

  /// No description provided for @invErrLineNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Dòng không còn tồn tại.'**
  String get invErrLineNotFound;

  /// No description provided for @invErrItemAlreadyInDoc.
  ///
  /// In vi, this message translates to:
  /// **'Hàng hóa đã có trong phiếu.'**
  String get invErrItemAlreadyInDoc;

  /// No description provided for @invErrCreateMaxLines.
  ///
  /// In vi, this message translates to:
  /// **'Tạo mới tối đa 100 dòng.'**
  String get invErrCreateMaxLines;

  /// No description provided for @invErrDocManagedByAudit.
  ///
  /// In vi, this message translates to:
  /// **'Chứng từ do kiểm kê quản lý, chỉ có thể xem.'**
  String get invErrDocManagedByAudit;

  /// No description provided for @invErrDocChanged.
  ///
  /// In vi, this message translates to:
  /// **'Phiếu đã thay đổi. Hãy tải lại để đối chiếu.'**
  String get invErrDocChanged;

  /// No description provided for @invErrNoteMax.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú tối đa 2000 ký tự.'**
  String get invErrNoteMax;

  /// No description provided for @invErrCannotChangeLineItem.
  ///
  /// In vi, this message translates to:
  /// **'Không thể đổi hàng hóa của dòng đã lưu.'**
  String get invErrCannotChangeLineItem;

  /// No description provided for @invErrDocNeedsLineToConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Phiếu cần ít nhất một dòng để xác nhận.'**
  String get invErrDocNeedsLineToConfirm;

  /// No description provided for @invErrWarehouseInactiveConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Kho đã ngừng hoạt động, chưa thể xác nhận. Bạn vẫn có thể sửa/hủy nháp.'**
  String get invErrWarehouseInactiveConfirm;

  /// No description provided for @invErrEditDataChanged.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu đang sửa đã thay đổi.'**
  String get invErrEditDataChanged;

  /// No description provided for @invErrWarehouseActionInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác không khả dụng với trạng thái kho hiện tại.'**
  String get invErrWarehouseActionInvalid;

  /// No description provided for @invErrTxFilterInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc giao dịch không hợp lệ.'**
  String get invErrTxFilterInvalid;

  /// No description provided for @invReload.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại'**
  String get invReload;

  /// No description provided for @invReloadToReconcile.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại để đối chiếu'**
  String get invReloadToReconcile;

  /// No description provided for @invResultsCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} kết quả'**
  String invResultsCount(int count);

  /// No description provided for @invPrevPage.
  ///
  /// In vi, this message translates to:
  /// **'Trang trước'**
  String get invPrevPage;

  /// No description provided for @invNextPage.
  ///
  /// In vi, this message translates to:
  /// **'Trang sau'**
  String get invNextPage;

  /// No description provided for @invPageOf.
  ///
  /// In vi, this message translates to:
  /// **'Trang {current}/{total}'**
  String invPageOf(int current, int total);

  /// No description provided for @invSearchWarehouse.
  ///
  /// In vi, this message translates to:
  /// **'Tìm kho'**
  String get invSearchWarehouse;

  /// No description provided for @invSearchItem.
  ///
  /// In vi, this message translates to:
  /// **'Tìm hàng hóa'**
  String get invSearchItem;

  /// No description provided for @invSearchWarehouseHint.
  ///
  /// In vi, this message translates to:
  /// **'Mã hoặc tên kho'**
  String get invSearchWarehouseHint;

  /// No description provided for @invSearchItemHint.
  ///
  /// In vi, this message translates to:
  /// **'Tên hoặc SKU'**
  String get invSearchItemHint;

  /// No description provided for @invFilterWarehouse.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc kho'**
  String get invFilterWarehouse;

  /// No description provided for @invFilterStock.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc tồn kho'**
  String get invFilterStock;

  /// No description provided for @invStatus.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái'**
  String get invStatus;

  /// No description provided for @invStatusEnabled.
  ///
  /// In vi, this message translates to:
  /// **'Đang bật'**
  String get invStatusEnabled;

  /// No description provided for @invStatusDisabled.
  ///
  /// In vi, this message translates to:
  /// **'Đã tắt'**
  String get invStatusDisabled;

  /// No description provided for @invSort.
  ///
  /// In vi, this message translates to:
  /// **'Sắp xếp'**
  String get invSort;

  /// No description provided for @invDraftReloadTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thay thế bản đang sửa?'**
  String get invDraftReloadTitle;

  /// No description provided for @invDraftReloadMessage.
  ///
  /// In vi, this message translates to:
  /// **'Nội dung đang nhập sẽ được thay bằng dữ liệu mới nhất. Hãy kiểm tra lại trước khi lưu.'**
  String get invDraftReloadMessage;

  /// No description provided for @invKeepDraft.
  ///
  /// In vi, this message translates to:
  /// **'Giữ bản nháp'**
  String get invKeepDraft;

  /// No description provided for @invLoadLatest.
  ///
  /// In vi, this message translates to:
  /// **'Tải dữ liệu mới'**
  String get invLoadLatest;

  /// No description provided for @invNoAccessInventory.
  ///
  /// In vi, this message translates to:
  /// **'Bạn cần quyền xem kho và tính năng quản lý tồn kho để mở màn hình này.'**
  String get invNoAccessInventory;

  /// No description provided for @invNoAccessSection.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có quyền hoặc tính năng cho mục kho này.'**
  String get invNoAccessSection;

  /// No description provided for @invNoAccessFeature.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có quyền mở chức năng này.'**
  String get invNoAccessFeature;

  /// No description provided for @invSectionBalancesDesc.
  ///
  /// In vi, this message translates to:
  /// **'Theo dõi số lượng hàng hóa tại từng kho.'**
  String get invSectionBalancesDesc;

  /// No description provided for @invSectionWarehousesDesc.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý kho hàng và kho mặc định.'**
  String get invSectionWarehousesDesc;

  /// No description provided for @invSectionDocumentsDesc.
  ///
  /// In vi, this message translates to:
  /// **'Theo dõi phiếu nhập, xuất và điều chỉnh tồn kho.'**
  String get invSectionDocumentsDesc;

  /// No description provided for @invSectionTransactionsDesc.
  ///
  /// In vi, this message translates to:
  /// **'Xem lại mọi lần nhập, xuất, điều chỉnh và tiêu thụ hàng hóa.'**
  String get invSectionTransactionsDesc;

  /// No description provided for @invSectionAlertsDesc.
  ///
  /// In vi, this message translates to:
  /// **'Theo dõi và xử lý các đợt cảnh báo tồn kho.'**
  String get invSectionAlertsDesc;

  /// No description provided for @invSectionAuditsDesc.
  ///
  /// In vi, this message translates to:
  /// **'Đối chiếu tồn thực tế và chốt kết quả kiểm kê.'**
  String get invSectionAuditsDesc;

  /// No description provided for @invReloadInventoryTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại kho'**
  String get invReloadInventoryTooltip;

  /// No description provided for @invLowStockOnlyChip.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ tồn thấp'**
  String get invLowStockOnlyChip;

  /// No description provided for @invAllWarehouses.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả kho'**
  String get invAllWarehouses;

  /// No description provided for @invLowStockUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'Tính năng cảnh báo tồn thấp chưa khả dụng.'**
  String get invLowStockUnavailable;

  /// No description provided for @invLoadingWarehouses.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải danh sách kho…'**
  String get invLoadingWarehouses;

  /// No description provided for @invNoWarehousesGuide.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có kho nào. Bấm nút “Quản lý kho” ở trên để tạo kho đầu tiên.'**
  String get invNoWarehousesGuide;

  /// No description provided for @invSelectWarehousePrompt.
  ///
  /// In vi, this message translates to:
  /// **'Bấm “Chọn kho” để xem tồn.'**
  String get invSelectWarehousePrompt;

  /// No description provided for @invAddWarehouse.
  ///
  /// In vi, this message translates to:
  /// **'Thêm kho'**
  String get invAddWarehouse;

  /// No description provided for @invWarehouseCreated.
  ///
  /// In vi, this message translates to:
  /// **'Đã tạo kho.'**
  String get invWarehouseCreated;

  /// No description provided for @invMoreActions.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác khác'**
  String get invMoreActions;

  /// No description provided for @invStockMovements.
  ///
  /// In vi, this message translates to:
  /// **'Biến động kho'**
  String get invStockMovements;

  /// No description provided for @invManageWarehouses.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý kho'**
  String get invManageWarehouses;

  /// No description provided for @invSelectWarehouse.
  ///
  /// In vi, this message translates to:
  /// **'Chọn kho'**
  String get invSelectWarehouse;

  /// No description provided for @invViewingWarehouseSemantics.
  ///
  /// In vi, this message translates to:
  /// **'Kho đang xem: {name}. Đổi kho'**
  String invViewingWarehouseSemantics(String name);

  /// No description provided for @invDefaultBadge.
  ///
  /// In vi, this message translates to:
  /// **'Mặc định'**
  String get invDefaultBadge;

  /// No description provided for @invWarehouseNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy kho phù hợp.'**
  String get invWarehouseNotFound;

  /// No description provided for @invWarehouseCodePrefix.
  ///
  /// In vi, this message translates to:
  /// **'Mã {code}'**
  String invWarehouseCodePrefix(String code);

  /// No description provided for @invInactiveBadge.
  ///
  /// In vi, this message translates to:
  /// **'Ngừng hoạt động'**
  String get invInactiveBadge;

  /// No description provided for @invActiveBadge.
  ///
  /// In vi, this message translates to:
  /// **'Đang hoạt động'**
  String get invActiveBadge;

  /// No description provided for @invWarehouseEnable.
  ///
  /// In vi, this message translates to:
  /// **'Bật kho'**
  String get invWarehouseEnable;

  /// No description provided for @invWarehouseDisable.
  ///
  /// In vi, this message translates to:
  /// **'Tắt kho'**
  String get invWarehouseDisable;

  /// No description provided for @invWarehouseMakeDefault.
  ///
  /// In vi, this message translates to:
  /// **'Đặt mặc định'**
  String get invWarehouseMakeDefault;

  /// No description provided for @invWarehouseDelete.
  ///
  /// In vi, this message translates to:
  /// **'Xóa kho'**
  String get invWarehouseDelete;

  /// No description provided for @invWarehouseDetailTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết kho'**
  String get invWarehouseDetailTitle;

  /// No description provided for @invConfirmAction.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận {action}'**
  String invConfirmAction(String action);

  /// No description provided for @invWarehouseCodeLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mã kho: {code}'**
  String invWarehouseCodeLabel(String code);

  /// No description provided for @invCreatedDateLabel.
  ///
  /// In vi, this message translates to:
  /// **'Ngày tạo: {date}'**
  String invCreatedDateLabel(String date);

  /// No description provided for @invUpdatedDateLabel.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật: {date}'**
  String invUpdatedDateLabel(String date);

  /// No description provided for @invWarehouseDeletePrompt.
  ///
  /// In vi, this message translates to:
  /// **'Xóa mềm kho này? Mã kho vẫn được giữ và không thể dùng để tạo kho khác.'**
  String get invWarehouseDeletePrompt;

  /// No description provided for @invWarehouseDisablePrompt.
  ///
  /// In vi, this message translates to:
  /// **'Ngừng sử dụng kho này? Kho chỉ được tắt khi không còn số lượng tồn khác 0.'**
  String get invWarehouseDisablePrompt;

  /// No description provided for @invWarehouseEnablePrompt.
  ///
  /// In vi, this message translates to:
  /// **'Cho phép kho này hoạt động trở lại?'**
  String get invWarehouseEnablePrompt;

  /// No description provided for @invWarehouseMakeDefaultPrompt.
  ///
  /// In vi, this message translates to:
  /// **'Đặt kho này làm mặc định? Kho mặc định hiện tại sẽ được thay thế.'**
  String get invWarehouseMakeDefaultPrompt;

  /// No description provided for @invReloadBeforeCloseOrRetry.
  ///
  /// In vi, this message translates to:
  /// **'Cần tải lại để xác định kết quả trước khi đóng hoặc gửi tiếp.'**
  String get invReloadBeforeCloseOrRetry;

  /// No description provided for @invEditWarehouse.
  ///
  /// In vi, this message translates to:
  /// **'Sửa kho'**
  String get invEditWarehouse;

  /// No description provided for @invCreateWarehouse.
  ///
  /// In vi, this message translates to:
  /// **'Tạo kho'**
  String get invCreateWarehouse;

  /// No description provided for @invSaveChanges.
  ///
  /// In vi, this message translates to:
  /// **'Lưu thay đổi'**
  String get invSaveChanges;

  /// No description provided for @invWarehouseCodeField.
  ///
  /// In vi, this message translates to:
  /// **'Mã kho'**
  String get invWarehouseCodeField;

  /// No description provided for @invWarehouseCodeHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: KHO-CHINH'**
  String get invWarehouseCodeHint;

  /// No description provided for @invWarehouseNameField.
  ///
  /// In vi, this message translates to:
  /// **'Tên kho'**
  String get invWarehouseNameField;

  /// No description provided for @invWarehouseNameHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: Kho chính'**
  String get invWarehouseNameHint;

  /// No description provided for @invFirstWarehouseDefaultHint.
  ///
  /// In vi, this message translates to:
  /// **'Kho đầu tiên sẽ được hệ thống đặt làm kho mặc định.'**
  String get invFirstWarehouseDefaultHint;

  /// No description provided for @invWarehouseCreateUncertain.
  ///
  /// In vi, this message translates to:
  /// **'Chưa rõ kho đã được lưu hay chưa. Hãy tải lại danh sách kho trước khi gửi lại.'**
  String get invWarehouseCreateUncertain;

  /// No description provided for @invCheckWarehouseByCode.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra kho theo mã'**
  String get invCheckWarehouseByCode;

  /// No description provided for @invWarehouseCodeNotFoundOnServer.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tìm thấy kho có đúng mã này. Hãy kiểm tra lại trước khi gửi mới.'**
  String get invWarehouseCodeNotFoundOnServer;

  /// No description provided for @invWarehouseCodeExistsOnServer.
  ///
  /// In vi, this message translates to:
  /// **'Máy chủ đã có kho cùng mã. Hãy đối chiếu, không tạo thêm kho trùng.'**
  String get invWarehouseCodeExistsOnServer;

  /// No description provided for @invDataReconciled.
  ///
  /// In vi, this message translates to:
  /// **'Đã đối chiếu dữ liệu'**
  String get invDataReconciled;

  /// No description provided for @invWarehouseUpdated.
  ///
  /// In vi, this message translates to:
  /// **'Đã cập nhật kho.'**
  String get invWarehouseUpdated;

  /// No description provided for @invWarehouseActionsTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác kho {name}'**
  String invWarehouseActionsTooltip(String name);

  /// No description provided for @invViewDetails.
  ///
  /// In vi, this message translates to:
  /// **'Xem chi tiết'**
  String get invViewDetails;

  /// No description provided for @invEditInfo.
  ///
  /// In vi, this message translates to:
  /// **'Sửa thông tin'**
  String get invEditInfo;

  /// No description provided for @invSortCreatedAt.
  ///
  /// In vi, this message translates to:
  /// **'Ngày tạo'**
  String get invSortCreatedAt;

  /// No description provided for @invSortUpdatedAt.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật'**
  String get invSortUpdatedAt;

  /// No description provided for @invKeepingPreviousDataReconcile.
  ///
  /// In vi, this message translates to:
  /// **'Đang giữ dữ liệu lần tải trước. Tải lại để đối chiếu.'**
  String get invKeepingPreviousDataReconcile;

  /// No description provided for @invNoMatchingWarehouses.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có kho phù hợp. Bạn có thể đổi bộ lọc hoặc thêm kho mới nếu được cấp quyền.'**
  String get invNoMatchingWarehouses;

  /// No description provided for @invActionsCol.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác'**
  String get invActionsCol;

  /// No description provided for @invEndWarehouses.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị tất cả {count} kho'**
  String invEndWarehouses(int count);

  /// No description provided for @invThresholdUpdated.
  ///
  /// In vi, this message translates to:
  /// **'Đã cập nhật ngưỡng tồn.'**
  String get invThresholdUpdated;

  /// No description provided for @invBadgeLowStock.
  ///
  /// In vi, this message translates to:
  /// **'Tồn thấp'**
  String get invBadgeLowStock;

  /// No description provided for @invBadgeAlertDisabled.
  ///
  /// In vi, this message translates to:
  /// **'Đã tắt cảnh báo'**
  String get invBadgeAlertDisabled;

  /// No description provided for @invBadgeInThreshold.
  ///
  /// In vi, this message translates to:
  /// **'Trong ngưỡng'**
  String get invBadgeInThreshold;

  /// No description provided for @invBadgeNotConfigured.
  ///
  /// In vi, this message translates to:
  /// **'Chưa cấu hình'**
  String get invBadgeNotConfigured;

  /// No description provided for @invBadgeItemInactive.
  ///
  /// In vi, this message translates to:
  /// **'Hàng hóa ngừng hoạt động'**
  String get invBadgeItemInactive;

  /// No description provided for @invDetail.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết'**
  String get invDetail;

  /// No description provided for @invEditThreshold.
  ///
  /// In vi, this message translates to:
  /// **'Sửa ngưỡng'**
  String get invEditThreshold;

  /// No description provided for @invWarehouseInactiveReadOnly.
  ///
  /// In vi, this message translates to:
  /// **'Kho đã ngừng hoạt động. Bạn vẫn có thể xem số dư tồn.'**
  String get invWarehouseInactiveReadOnly;

  /// No description provided for @invSortItemName.
  ///
  /// In vi, this message translates to:
  /// **'Tên hàng hóa'**
  String get invSortItemName;

  /// No description provided for @invSku.
  ///
  /// In vi, this message translates to:
  /// **'SKU'**
  String get invSku;

  /// No description provided for @invQuantity.
  ///
  /// In vi, this message translates to:
  /// **'Số lượng'**
  String get invQuantity;

  /// No description provided for @invThreshold.
  ///
  /// In vi, this message translates to:
  /// **'Ngưỡng'**
  String get invThreshold;

  /// No description provided for @invKeepingPreviousBalance.
  ///
  /// In vi, this message translates to:
  /// **'Đang giữ dữ liệu lần tải trước. Tải lại để kiểm tra số dư mới nhất.'**
  String get invKeepingPreviousBalance;

  /// No description provided for @invEmptyLowStock.
  ///
  /// In vi, this message translates to:
  /// **'Không có dòng tồn thấp phù hợp.'**
  String get invEmptyLowStock;

  /// No description provided for @invEmptyBalances.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có hàng hóa phù hợp đang theo dõi tồn trong kho này.'**
  String get invEmptyBalances;

  /// No description provided for @invItemCol.
  ///
  /// In vi, this message translates to:
  /// **'Hàng hóa'**
  String get invItemCol;

  /// No description provided for @invWarehouseCol.
  ///
  /// In vi, this message translates to:
  /// **'Kho'**
  String get invWarehouseCol;

  /// No description provided for @invInStockCol.
  ///
  /// In vi, this message translates to:
  /// **'Trong kho'**
  String get invInStockCol;

  /// No description provided for @invReservedCol.
  ///
  /// In vi, this message translates to:
  /// **'Đang giữ'**
  String get invReservedCol;

  /// No description provided for @invAvailableCol.
  ///
  /// In vi, this message translates to:
  /// **'Có thể dùng'**
  String get invAvailableCol;

  /// No description provided for @invEndItems.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị tất cả {count} hàng hóa'**
  String invEndItems(int count);

  /// No description provided for @invWarehousePrefix.
  ///
  /// In vi, this message translates to:
  /// **'Kho: {name}'**
  String invWarehousePrefix(String name);

  /// No description provided for @invBalanceSummaryWithThreshold.
  ///
  /// In vi, this message translates to:
  /// **'Trong kho {inStock} · Đang giữ {reserved} · Cảnh báo khi dưới {threshold}'**
  String invBalanceSummaryWithThreshold(
    String inStock,
    String reserved,
    String threshold,
  );

  /// No description provided for @invBalanceSummaryNoThreshold.
  ///
  /// In vi, this message translates to:
  /// **'Trong kho {inStock} · Đang giữ {reserved} · Chưa đặt ngưỡng cảnh báo'**
  String invBalanceSummaryNoThreshold(String inStock, String reserved);

  /// No description provided for @invThresholdDialogEditTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật ngưỡng tồn'**
  String get invThresholdDialogEditTitle;

  /// No description provided for @invThresholdDialogViewTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết tồn kho'**
  String get invThresholdDialogViewTitle;

  /// No description provided for @invViewMovements.
  ///
  /// In vi, this message translates to:
  /// **'Xem biến động'**
  String get invViewMovements;

  /// No description provided for @invSaveThreshold.
  ///
  /// In vi, this message translates to:
  /// **'Lưu ngưỡng'**
  String get invSaveThreshold;

  /// No description provided for @invCurrentThreshold.
  ///
  /// In vi, this message translates to:
  /// **'Ngưỡng hiện tại'**
  String get invCurrentThreshold;

  /// No description provided for @invWarehouseInactiveBalanceOnly.
  ///
  /// In vi, this message translates to:
  /// **'Kho ngừng hoạt động, chỉ có thể xem số dư.'**
  String get invWarehouseInactiveBalanceOnly;

  /// No description provided for @invMinThresholdLabel.
  ///
  /// In vi, this message translates to:
  /// **'Ngưỡng tối thiểu'**
  String get invMinThresholdLabel;

  /// No description provided for @invMinThresholdHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: 10.5'**
  String get invMinThresholdHint;

  /// No description provided for @invMinThresholdHelper.
  ///
  /// In vi, this message translates to:
  /// **'Nhập 0 để tắt cảnh báo. Cảnh báo xuất hiện khi tồn nhỏ hơn hoặc bằng ngưỡng. Dùng dấu chấm cho phần thập phân, tối đa 3 chữ số.'**
  String get invMinThresholdHelper;

  /// No description provided for @invKeepDraftReloadReconcile.
  ///
  /// In vi, this message translates to:
  /// **'Giữ nguyên bản đang nhập. Hãy tải lại và đối chiếu dữ liệu trước khi lưu tiếp.'**
  String get invKeepDraftReloadReconcile;

  /// No description provided for @invDateRangeCreated.
  ///
  /// In vi, this message translates to:
  /// **'Khoảng ngày tạo'**
  String get invDateRangeCreated;

  /// No description provided for @invDateTo.
  ///
  /// In vi, this message translates to:
  /// **'Đến {date}'**
  String invDateTo(String date);

  /// No description provided for @invDateFrom.
  ///
  /// In vi, this message translates to:
  /// **'Từ {date}'**
  String invDateFrom(String date);

  /// No description provided for @invPickCreatedDateRange.
  ///
  /// In vi, this message translates to:
  /// **'Chọn khoảng ngày tạo'**
  String get invPickCreatedDateRange;

  /// No description provided for @invClearDateFilter.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ lọc ngày'**
  String get invClearDateFilter;

  /// No description provided for @invNoViewInventoryPerm.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có quyền xem kho.'**
  String get invNoViewInventoryPerm;

  /// No description provided for @invDocSavedTitle.
  ///
  /// In vi, this message translates to:
  /// **'Phiếu đã được lưu'**
  String get invDocSavedTitle;

  /// No description provided for @invOpenDocDetail.
  ///
  /// In vi, this message translates to:
  /// **'Mở chi tiết chứng từ'**
  String get invOpenDocDetail;

  /// No description provided for @invCreateDocTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tạo chứng từ'**
  String get invCreateDocTitle;

  /// No description provided for @invNeedDocCreatePerm.
  ///
  /// In vi, this message translates to:
  /// **'Bạn cần quyền nhập, xuất hoặc điều chỉnh kho để tạo phiếu.'**
  String get invNeedDocCreatePerm;

  /// No description provided for @invDocSavedSnackbar.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu chứng từ.'**
  String get invDocSavedSnackbar;

  /// No description provided for @invDocUncertainNotice.
  ///
  /// In vi, this message translates to:
  /// **'Chưa rõ phiếu đã được lưu hay chưa. Nội dung được giữ nguyên; bấm thử lại sẽ không tạo trùng phiếu.'**
  String get invDocUncertainNotice;

  /// No description provided for @invReconcileDocList.
  ///
  /// In vi, this message translates to:
  /// **'Đối chiếu danh sách chứng từ'**
  String get invReconcileDocList;

  /// No description provided for @invDocConflictTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đã đối chiếu phiếu?'**
  String get invDocConflictTitle;

  /// No description provided for @invDocConflictMessage.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ bắt đầu yêu cầu khác sau khi đã kiểm tra danh sách và xác định đúng chứng từ. Không dùng thao tác này để thử lại một yêu cầu timeout.'**
  String get invDocConflictMessage;

  /// No description provided for @invCheckedServerData.
  ///
  /// In vi, this message translates to:
  /// **'Đã kiểm tra dữ liệu máy chủ'**
  String get invCheckedServerData;

  /// No description provided for @invDocTypeLabel.
  ///
  /// In vi, this message translates to:
  /// **'Loại chứng từ'**
  String get invDocTypeLabel;

  /// No description provided for @invChangeDocTypeTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đổi loại chứng từ?'**
  String get invChangeDocTypeTitle;

  /// No description provided for @invChangeDocTypeMessage.
  ///
  /// In vi, this message translates to:
  /// **'Các dòng đang nhập sẽ được bỏ để chọn lại đúng loại phiếu.'**
  String get invChangeDocTypeMessage;

  /// No description provided for @invChangeDocTypeConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Đổi loại'**
  String get invChangeDocTypeConfirm;

  /// No description provided for @invWarehouseInactiveNoCreate.
  ///
  /// In vi, this message translates to:
  /// **'Kho ngừng hoạt động, không thể tạo phiếu mới.'**
  String get invWarehouseInactiveNoCreate;

  /// No description provided for @invChangeWarehouseTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đổi kho của phiếu?'**
  String get invChangeWarehouseTitle;

  /// No description provided for @invChangeWarehouseMessage.
  ///
  /// In vi, this message translates to:
  /// **'Các dòng đang nhập sẽ được bỏ. Hãy chọn lại hàng hóa và số dư của kho mới.'**
  String get invChangeWarehouseMessage;

  /// No description provided for @invChangeWarehouseConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Đổi kho'**
  String get invChangeWarehouseConfirm;

  /// No description provided for @invDocNoteField.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú chứng từ'**
  String get invDocNoteField;

  /// No description provided for @invItemLinesCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} dòng hàng hóa'**
  String invItemLinesCount(int count);

  /// No description provided for @invAddItem.
  ///
  /// In vi, this message translates to:
  /// **'Thêm hàng hóa'**
  String get invAddItem;

  /// No description provided for @invDraftNoStockChangeHint.
  ///
  /// In vi, this message translates to:
  /// **'Lưu nháp chưa làm thay đổi tồn kho. Bạn sẽ kiểm tra và xác nhận riêng ở chi tiết phiếu.'**
  String get invDraftNoStockChangeHint;

  /// No description provided for @invEmptyDraftLinesHint.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có dòng hàng hóa. Có thể lưu nháp rỗng và bổ sung sau.'**
  String get invEmptyDraftLinesHint;

  /// No description provided for @invSavingDraft.
  ///
  /// In vi, this message translates to:
  /// **'Đang lưu nháp…'**
  String get invSavingDraft;

  /// No description provided for @invRetryOriginalRequest.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại yêu cầu ban đầu'**
  String get invRetryOriginalRequest;

  /// No description provided for @invSaveDraft.
  ///
  /// In vi, this message translates to:
  /// **'Lưu nháp'**
  String get invSaveDraft;

  /// No description provided for @invLinesCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} dòng'**
  String invLinesCount(int count);

  /// No description provided for @invLinesCountProvisional.
  ///
  /// In vi, this message translates to:
  /// **'{count} dòng · tạm tính'**
  String invLinesCountProvisional(int count);

  /// No description provided for @invEditOrRemoveLineTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Sửa hoặc xóa dòng {name}'**
  String invEditOrRemoveLineTooltip(String name);

  /// No description provided for @invEditLine.
  ///
  /// In vi, this message translates to:
  /// **'Sửa dòng'**
  String get invEditLine;

  /// No description provided for @invRemoveLine.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ dòng'**
  String get invRemoveLine;

  /// No description provided for @invCloseDocDetailBarrier.
  ///
  /// In vi, this message translates to:
  /// **'Đóng chi tiết chứng từ'**
  String get invCloseDocDetailBarrier;

  /// No description provided for @invDocDetailTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết chứng từ'**
  String get invDocDetailTitle;

  /// No description provided for @invNoViewDocPerm.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có quyền xem chứng từ.'**
  String get invNoViewDocPerm;

  /// No description provided for @invReloadDetailTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại chi tiết'**
  String get invReloadDetailTooltip;

  /// No description provided for @invNoteSavedSnackbar.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu ghi chú.'**
  String get invNoteSavedSnackbar;

  /// No description provided for @invLineSavedSnackbar.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu dòng hàng hóa.'**
  String get invLineSavedSnackbar;

  /// No description provided for @invDeleteLineTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xóa dòng hàng hóa?'**
  String get invDeleteLineTitle;

  /// No description provided for @invDeleteLineMessage.
  ///
  /// In vi, this message translates to:
  /// **'Xóa {name} khỏi phiếu {code}? Phiếu vẫn là nháp và chưa thay đổi tồn.'**
  String invDeleteLineMessage(String name, String code);

  /// No description provided for @invDeleteLine.
  ///
  /// In vi, this message translates to:
  /// **'Xóa dòng'**
  String get invDeleteLine;

  /// No description provided for @invLineDeletedNeedReload.
  ///
  /// In vi, this message translates to:
  /// **'Đã xóa dòng. Cần tải lại để kiểm tra version.'**
  String get invLineDeletedNeedReload;

  /// No description provided for @invLineDeleted.
  ///
  /// In vi, this message translates to:
  /// **'Đã xóa dòng.'**
  String get invLineDeleted;

  /// No description provided for @invConfirmDocTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận chứng từ?'**
  String get invConfirmDocTitle;

  /// No description provided for @invCancelDraftTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hủy phiếu nháp?'**
  String get invCancelDraftTitle;

  /// No description provided for @invEffectAdjustment.
  ///
  /// In vi, this message translates to:
  /// **'tăng/giảm theo từng dòng'**
  String get invEffectAdjustment;

  /// No description provided for @invEffectReceipt.
  ///
  /// In vi, this message translates to:
  /// **'tăng tồn'**
  String get invEffectReceipt;

  /// No description provided for @invEffectIssue.
  ///
  /// In vi, this message translates to:
  /// **'giảm tồn'**
  String get invEffectIssue;

  /// No description provided for @invConfirmDocMessage.
  ///
  /// In vi, this message translates to:
  /// **'{code}\n{type} · {warehouseName} ({warehouseCode})\n{lineCount} dòng · Giá trị: {totalCost}\n\nXác nhận sẽ ghi nhận {effect}. Một dòng không hợp lệ sẽ hủy toàn bộ lần ghi nhận. Phiếu đã xác nhận không còn sửa hoặc hủy được.'**
  String invConfirmDocMessage(
    String code,
    String type,
    String warehouseName,
    String warehouseCode,
    int lineCount,
    String totalCost,
    String effect,
  );

  /// No description provided for @invCancelDraftMessage.
  ///
  /// In vi, this message translates to:
  /// **'Hủy phiếu {code} tại {warehouseName}? Phiếu nháp bị hủy không làm thay đổi tồn kho.'**
  String invCancelDraftMessage(String code, String warehouseName);

  /// No description provided for @invConfirmPostStock.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận ghi nhận tồn'**
  String get invConfirmPostStock;

  /// No description provided for @invCancelDocAction.
  ///
  /// In vi, this message translates to:
  /// **'Hủy phiếu'**
  String get invCancelDocAction;

  /// No description provided for @invDocConfirmedSnackbar.
  ///
  /// In vi, this message translates to:
  /// **'Đã xác nhận chứng từ.'**
  String get invDocConfirmedSnackbar;

  /// No description provided for @invDraftCancelledSnackbar.
  ///
  /// In vi, this message translates to:
  /// **'Đã hủy phiếu nháp.'**
  String get invDraftCancelledSnackbar;

  /// No description provided for @invDocRequiresReviewNotice.
  ///
  /// In vi, this message translates to:
  /// **'Chưa tải được dữ liệu mới nhất của phiếu. Hãy tải lại trước khi sửa hoặc xác nhận.'**
  String get invDocRequiresReviewNotice;

  /// No description provided for @invGeneratedByAuditBadge.
  ///
  /// In vi, this message translates to:
  /// **'Sinh từ kiểm kê — chỉ đọc'**
  String get invGeneratedByAuditBadge;

  /// No description provided for @invViewAuditSession.
  ///
  /// In vi, this message translates to:
  /// **'Xem phiên kiểm kê'**
  String get invViewAuditSession;

  /// No description provided for @invEditNote.
  ///
  /// In vi, this message translates to:
  /// **'Sửa ghi chú'**
  String get invEditNote;

  /// No description provided for @invConfirmDoc.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận chứng từ'**
  String get invConfirmDoc;

  /// No description provided for @invCancelDraft.
  ///
  /// In vi, this message translates to:
  /// **'Hủy phiếu nháp'**
  String get invCancelDraft;

  /// No description provided for @invItemsHeaderCount.
  ///
  /// In vi, this message translates to:
  /// **'Hàng hóa ({count})'**
  String invItemsHeaderCount(int count);

  /// No description provided for @invEmptyDocItemsHint.
  ///
  /// In vi, this message translates to:
  /// **'Phiếu chưa có hàng hóa. Bổ sung ít nhất một dòng trước khi xác nhận.'**
  String get invEmptyDocItemsHint;

  /// No description provided for @invQtyUnitCol.
  ///
  /// In vi, this message translates to:
  /// **'Số lượng / Đơn vị'**
  String get invQtyUnitCol;

  /// No description provided for @invDirectionCol.
  ///
  /// In vi, this message translates to:
  /// **'Hướng'**
  String get invDirectionCol;

  /// No description provided for @invUnitCostCol.
  ///
  /// In vi, this message translates to:
  /// **'Đơn giá'**
  String get invUnitCostCol;

  /// No description provided for @invLineTotalCol.
  ///
  /// In vi, this message translates to:
  /// **'Thành tiền'**
  String get invLineTotalCol;

  /// No description provided for @invNoteCol.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú'**
  String get invNoteCol;

  /// No description provided for @invByYouSuffix.
  ///
  /// In vi, this message translates to:
  /// **' · bởi bạn'**
  String get invByYouSuffix;

  /// No description provided for @invCreatedAtLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tạo lúc'**
  String get invCreatedAtLabel;

  /// No description provided for @invConfirmedAtLabel.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận lúc'**
  String get invConfirmedAtLabel;

  /// No description provided for @invCancelledAtLabel.
  ///
  /// In vi, this message translates to:
  /// **'Hủy lúc'**
  String get invCancelledAtLabel;

  /// No description provided for @invUpdatedAtLabel.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật lúc'**
  String get invUpdatedAtLabel;

  /// No description provided for @invTotalValue.
  ///
  /// In vi, this message translates to:
  /// **'Tổng giá trị'**
  String get invTotalValue;

  /// No description provided for @invLineDeletedKeepDraft.
  ///
  /// In vi, this message translates to:
  /// **'Dòng đã bị xóa. Bản đang nhập được giữ để đối chiếu.'**
  String get invLineDeletedKeepDraft;

  /// No description provided for @invAddLineTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thêm dòng hàng hóa'**
  String get invAddLineTitle;

  /// No description provided for @invEditLineTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sửa dòng hàng hóa'**
  String get invEditLineTitle;

  /// No description provided for @invSaveLine.
  ///
  /// In vi, this message translates to:
  /// **'Lưu dòng'**
  String get invSaveLine;

  /// No description provided for @invUnitPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Đơn vị: {unit}'**
  String invUnitPrefix(String unit);

  /// No description provided for @invUnitCostField.
  ///
  /// In vi, this message translates to:
  /// **'Đơn giá vốn'**
  String get invUnitCostField;

  /// No description provided for @invReceiptUnitCostRequiredField.
  ///
  /// In vi, this message translates to:
  /// **'Đơn giá nhập *'**
  String get invReceiptUnitCostRequiredField;

  /// No description provided for @invUnitCostAutoHint.
  ///
  /// In vi, this message translates to:
  /// **'Tự lấy theo giá vốn hiện tại'**
  String get invUnitCostAutoHint;

  /// No description provided for @invAllowZeroCostConfirmLabel.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận nhập giá 0đ — thao tác này sẽ kéo giảm giá vốn bình quân gia quyền'**
  String get invAllowZeroCostConfirmLabel;

  /// No description provided for @invDocMaxLinesTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Phiếu kho thủ công tối đa 100 dòng'**
  String get invDocMaxLinesTooltip;

  /// No description provided for @invPromptRecordExpenseTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ghi nhận khoản chi vào Sổ quỹ?'**
  String get invPromptRecordExpenseTitle;

  /// No description provided for @invPromptRecordExpenseMessage.
  ///
  /// In vi, this message translates to:
  /// **'Phiếu nhập {code} ({amount}) đã vào kho. Bạn có muốn ghi nhận khoản chi vào Sổ quỹ luôn không?'**
  String invPromptRecordExpenseMessage(String code, String amount);

  /// No description provided for @invPromptRecordExpenseLater.
  ///
  /// In vi, this message translates to:
  /// **'Để sau'**
  String get invPromptRecordExpenseLater;

  /// No description provided for @invPromptRecordExpenseNow.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chi ngay'**
  String get invPromptRecordExpenseNow;

  /// No description provided for @invProvisionalTotal.
  ///
  /// In vi, this message translates to:
  /// **'Thành tiền tạm tính: {amount}'**
  String invProvisionalTotal(String amount);

  /// No description provided for @invUnitConversionHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập theo đơn vị {unit}. Hệ thống không tự quy đổi đơn vị, ví dụ thùng sang lon.'**
  String invUnitConversionHint(String unit);

  /// No description provided for @invDecimalInputHint.
  ///
  /// In vi, this message translates to:
  /// **'Dùng dấu chấm thập phân. Số lượng tối đa 3 chữ số lẻ, đơn giá tối đa 2 chữ số lẻ.'**
  String get invDecimalInputHint;

  /// No description provided for @invAdjDirectionLabel.
  ///
  /// In vi, this message translates to:
  /// **'Hướng điều chỉnh'**
  String get invAdjDirectionLabel;

  /// No description provided for @invLineNoteField.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú dòng'**
  String get invLineNoteField;

  /// No description provided for @invDraftKeptReconcileHint.
  ///
  /// In vi, this message translates to:
  /// **'Bản đang nhập được giữ. Tải lại và đối chiếu trước khi lưu tiếp.'**
  String get invDraftKeptReconcileHint;

  /// No description provided for @invEditDocNoteTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sửa ghi chú chứng từ'**
  String get invEditDocNoteTitle;

  /// No description provided for @invSaveNote.
  ///
  /// In vi, this message translates to:
  /// **'Lưu ghi chú'**
  String get invSaveNote;

  /// No description provided for @invFilterDocuments.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc chứng từ'**
  String get invFilterDocuments;

  /// No description provided for @invSearchCodeOrNote.
  ///
  /// In vi, this message translates to:
  /// **'Tìm mã hoặc ghi chú'**
  String get invSearchCodeOrNote;

  /// No description provided for @invDocTypeFilter.
  ///
  /// In vi, this message translates to:
  /// **'Loại phiếu'**
  String get invDocTypeFilter;

  /// No description provided for @invAllTypes.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả loại'**
  String get invAllTypes;

  /// No description provided for @invDocStatusFilter.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái phiếu'**
  String get invDocStatusFilter;

  /// No description provided for @invAllStatuses.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả trạng thái'**
  String get invAllStatuses;

  /// No description provided for @invSortDocCode.
  ///
  /// In vi, this message translates to:
  /// **'Mã phiếu'**
  String get invSortDocCode;

  /// No description provided for @invSortNewestLargest.
  ///
  /// In vi, this message translates to:
  /// **'Mới/lớn trước'**
  String get invSortNewestLargest;

  /// No description provided for @invSortOldestSmallest.
  ///
  /// In vi, this message translates to:
  /// **'Cũ/nhỏ trước'**
  String get invSortOldestSmallest;

  /// No description provided for @invClearWarehouseFilter.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ lọc kho'**
  String get invClearWarehouseFilter;

  /// No description provided for @invKeepingPreviousResults.
  ///
  /// In vi, this message translates to:
  /// **'Đang giữ kết quả lần tải trước.'**
  String get invKeepingPreviousResults;

  /// No description provided for @invShowingPreviousResults.
  ///
  /// In vi, this message translates to:
  /// **'Đang hiển thị kết quả lần tải trước.'**
  String get invShowingPreviousResults;

  /// No description provided for @invEmptyDocuments.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có chứng từ phù hợp.'**
  String get invEmptyDocuments;

  /// No description provided for @invDocCol.
  ///
  /// In vi, this message translates to:
  /// **'Chứng từ'**
  String get invDocCol;

  /// No description provided for @invLineCountCol.
  ///
  /// In vi, this message translates to:
  /// **'Số dòng'**
  String get invLineCountCol;

  /// No description provided for @invEndDocuments.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị tất cả {count} chứng từ'**
  String invEndDocuments(int count);

  /// No description provided for @invRecoverUnverifiedRequest.
  ///
  /// In vi, this message translates to:
  /// **'Khôi phục yêu cầu chưa xác minh'**
  String get invRecoverUnverifiedRequest;

  /// No description provided for @invCreateDocTypeOption.
  ///
  /// In vi, this message translates to:
  /// **'Tạo phiếu {type}'**
  String invCreateDocTypeOption(String type);

  /// No description provided for @invStartOtherDocTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu phiếu khác?'**
  String get invStartOtherDocTitle;

  /// No description provided for @invStartOtherDocMessage.
  ///
  /// In vi, this message translates to:
  /// **'Bản đang soạn chưa lưu sẽ được bỏ. Có thể quay lại để tiếp tục phiếu hiện tại.'**
  String get invStartOtherDocMessage;

  /// No description provided for @invStartOtherDocConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Tạo phiếu khác'**
  String get invStartOtherDocConfirm;

  /// No description provided for @invContinueDraftDoc.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục phiếu đang soạn'**
  String get invContinueDraftDoc;

  /// No description provided for @invDocRowSummary.
  ///
  /// In vi, this message translates to:
  /// **'{warehouse} · {count} dòng · Tạo {date}'**
  String invDocRowSummary(String warehouse, int count, String date);

  /// No description provided for @invNotePrefix.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú: {note}'**
  String invNotePrefix(String note);

  /// No description provided for @invPickItemTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chọn hàng hóa'**
  String get invPickItemTitle;

  /// No description provided for @invSearchNameOrSku.
  ///
  /// In vi, this message translates to:
  /// **'Tìm tên hoặc SKU'**
  String get invSearchNameOrSku;

  /// No description provided for @invAvailableFormulaHint.
  ///
  /// In vi, this message translates to:
  /// **'Khả dụng = Tồn kho − Đang giữ cho đơn. Số liệu để tham khảo, hệ thống kiểm tra lại khi xác nhận phiếu.'**
  String get invAvailableFormulaHint;

  /// No description provided for @invNoMatchingItems.
  ///
  /// In vi, this message translates to:
  /// **'Không có hàng hóa phù hợp.'**
  String get invNoMatchingItems;

  /// No description provided for @invStockLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tồn kho'**
  String get invStockLabel;

  /// No description provided for @invAvailableShort.
  ///
  /// In vi, this message translates to:
  /// **'Khả dụng'**
  String get invAvailableShort;

  /// No description provided for @invAlreadyInDocBadge.
  ///
  /// In vi, this message translates to:
  /// **'Đã có trong phiếu'**
  String get invAlreadyInDocBadge;

  /// No description provided for @invRunningLowBadge.
  ///
  /// In vi, this message translates to:
  /// **'Sắp hết'**
  String get invRunningLowBadge;

  /// No description provided for @invTxInvalidRoute.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc giao dịch không hợp lệ. Hãy mở lại lịch sử kho.'**
  String get invTxInvalidRoute;

  /// No description provided for @invTxHistoryTitle.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử biến động kho'**
  String get invTxHistoryTitle;

  /// No description provided for @invUnpriced.
  ///
  /// In vi, this message translates to:
  /// **'Chưa định giá'**
  String get invUnpriced;

  /// No description provided for @invOrderOrigin.
  ///
  /// In vi, this message translates to:
  /// **'Đơn: {order}\nDòng món: {item}'**
  String invOrderOrigin(String order, String item);

  /// No description provided for @invViewOrder.
  ///
  /// In vi, this message translates to:
  /// **'Xem đơn'**
  String get invViewOrder;

  /// No description provided for @invFilterTransactions.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc biến động'**
  String get invFilterTransactions;

  /// No description provided for @invSelectedFallback.
  ///
  /// In vi, this message translates to:
  /// **'đã chọn'**
  String get invSelectedFallback;

  /// No description provided for @invSelectWarehouseFirstTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Chọn kho trước để lọc theo hàng hóa'**
  String get invSelectWarehouseFirstTooltip;

  /// No description provided for @invAllItems.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả hàng hóa'**
  String get invAllItems;

  /// No description provided for @invItemPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Hàng hóa: {name}'**
  String invItemPrefix(String name);

  /// No description provided for @invTxSourceLabel.
  ///
  /// In vi, this message translates to:
  /// **'Nguồn giao dịch'**
  String get invTxSourceLabel;

  /// No description provided for @invAllSources.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả nguồn'**
  String get invAllSources;

  /// No description provided for @invTxTypeLabel.
  ///
  /// In vi, this message translates to:
  /// **'Loại biến động'**
  String get invTxTypeLabel;

  /// No description provided for @invAllTxTypes.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả biến động'**
  String get invAllTxTypes;

  /// No description provided for @invSortNewestFirstShort.
  ///
  /// In vi, this message translates to:
  /// **'Mới trước'**
  String get invSortNewestFirstShort;

  /// No description provided for @invSortOldestFirstShort.
  ///
  /// In vi, this message translates to:
  /// **'Cũ trước'**
  String get invSortOldestFirstShort;

  /// No description provided for @invReloadTransactionsTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại biến động'**
  String get invReloadTransactionsTooltip;

  /// No description provided for @invDocPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Phiếu: {name}'**
  String invDocPrefix(String name);

  /// No description provided for @invOrderPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Đơn: {id}'**
  String invOrderPrefix(String id);

  /// No description provided for @invOrderItemPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Dòng món: {id}'**
  String invOrderItemPrefix(String id);

  /// No description provided for @invEmptyTxFiltered.
  ///
  /// In vi, this message translates to:
  /// **'Không có biến động nào khớp bộ lọc. Thử bỏ bớt bộ lọc hoặc đổi khoảng ngày.'**
  String get invEmptyTxFiltered;

  /// No description provided for @invEmptyTxAll.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có biến động kho. Lịch sử sẽ xuất hiện sau khi xác nhận phiếu nhập/xuất hoặc khi món được chế biến.'**
  String get invEmptyTxAll;

  /// No description provided for @invTimeWarehouseCol.
  ///
  /// In vi, this message translates to:
  /// **'Thời gian / Kho'**
  String get invTimeWarehouseCol;

  /// No description provided for @invTypeCol.
  ///
  /// In vi, this message translates to:
  /// **'Loại'**
  String get invTypeCol;

  /// No description provided for @invDiffCol.
  ///
  /// In vi, this message translates to:
  /// **'Chênh lệch'**
  String get invDiffCol;

  /// No description provided for @invBeforeAfterCol.
  ///
  /// In vi, this message translates to:
  /// **'Tồn trước → sau'**
  String get invBeforeAfterCol;

  /// No description provided for @invTxDetailLine.
  ///
  /// In vi, this message translates to:
  /// **'Kho: {warehouse} · Đơn giá: {cost} · Nguồn: {source}'**
  String invTxDetailLine(String warehouse, String cost, String source);

  /// No description provided for @invRecordedBy.
  ///
  /// In vi, this message translates to:
  /// **'Người ghi nhận: {actor}'**
  String invRecordedBy(String actor);

  /// No description provided for @invEndTransactions.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị tất cả {count} biến động'**
  String invEndTransactions(int count);

  /// No description provided for @invCollapse.
  ///
  /// In vi, this message translates to:
  /// **'Thu gọn'**
  String get invCollapse;

  /// No description provided for @invNoAlertAccessScreen.
  ///
  /// In vi, this message translates to:
  /// **'Bạn cần quyền xem kho và tính năng cảnh báo tồn thấp để mở màn hình này.'**
  String get invNoAlertAccessScreen;

  /// No description provided for @invNoAlertAccess.
  ///
  /// In vi, this message translates to:
  /// **'Bạn cần quyền xem kho và tính năng cảnh báo tồn thấp.'**
  String get invNoAlertAccess;

  /// No description provided for @invReloadAlertTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại cảnh báo'**
  String get invReloadAlertTooltip;

  /// No description provided for @invAlertRequiresReview.
  ///
  /// In vi, this message translates to:
  /// **'Kết quả cần được đối chiếu. Tải lại cảnh báo trước khi xác nhận tiếp.'**
  String get invAlertRequiresReview;

  /// No description provided for @invAlertEpisodeHint.
  ///
  /// In vi, this message translates to:
  /// **'Đây là một đợt cảnh báo đã lưu. Xác nhận đã xem không làm thay đổi số dư hoặc chứng từ kho.'**
  String get invAlertEpisodeHint;

  /// No description provided for @invAlertAcknowledgedSnackbar.
  ///
  /// In vi, this message translates to:
  /// **'Đã xác nhận đã xem cảnh báo.'**
  String get invAlertAcknowledgedSnackbar;

  /// No description provided for @invAcknowledgeAlert.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận đã xem'**
  String get invAcknowledgeAlert;

  /// No description provided for @invAtTriggerTime.
  ///
  /// In vi, this message translates to:
  /// **'Tại thời điểm phát cảnh báo'**
  String get invAtTriggerTime;

  /// No description provided for @invTriggeredSnapshotHint.
  ///
  /// In vi, this message translates to:
  /// **'Phát lúc {time}. Tên, SKU, đơn vị và ngưỡng bên dưới được giữ theo lịch sử.'**
  String invTriggeredSnapshotHint(String time);

  /// No description provided for @invPhysicalAtTrigger.
  ///
  /// In vi, this message translates to:
  /// **'Tồn vật lý lúc phát'**
  String get invPhysicalAtTrigger;

  /// No description provided for @invThresholdAtTrigger.
  ///
  /// In vi, this message translates to:
  /// **'Ngưỡng lúc phát'**
  String get invThresholdAtTrigger;

  /// No description provided for @invCurrentBalanceTitle.
  ///
  /// In vi, this message translates to:
  /// **'Số dư hiện tại'**
  String get invCurrentBalanceTitle;

  /// No description provided for @invCurrentBalanceHint.
  ///
  /// In vi, this message translates to:
  /// **'Số tồn ở lần tải gần nhất. Cảnh báo dựa trên tồn thực tế; hàng đang giữ cho đơn làm giảm số khả dụng.'**
  String get invCurrentBalanceHint;

  /// No description provided for @invNoComparisonData.
  ///
  /// In vi, this message translates to:
  /// **'Không còn dữ liệu so sánh'**
  String get invNoComparisonData;

  /// No description provided for @invPhysicalStock.
  ///
  /// In vi, this message translates to:
  /// **'Tồn vật lý'**
  String get invPhysicalStock;

  /// No description provided for @invAlertHistoryTitle.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử đợt cảnh báo'**
  String get invAlertHistoryTitle;

  /// No description provided for @invTriggeredLabel.
  ///
  /// In vi, this message translates to:
  /// **'Phát: {time}'**
  String invTriggeredLabel(String time);

  /// No description provided for @invAcknowledgedLabel.
  ///
  /// In vi, this message translates to:
  /// **'Đã xem: {time}'**
  String invAcknowledgedLabel(String time);

  /// No description provided for @invAcknowledgedBy.
  ///
  /// In vi, this message translates to:
  /// **'Người xác nhận: {actor}'**
  String invAcknowledgedBy(String actor);

  /// No description provided for @invResolvedLabel.
  ///
  /// In vi, this message translates to:
  /// **'Kết thúc: {time}'**
  String invResolvedLabel(String time);

  /// No description provided for @invResolutionReason.
  ///
  /// In vi, this message translates to:
  /// **'Lý do: {reason}'**
  String invResolutionReason(String reason);

  /// No description provided for @invNotAcknowledgedYet.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có xác nhận đã xem.'**
  String get invNotAcknowledgedYet;

  /// No description provided for @invTransactionHistory.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử giao dịch'**
  String get invTransactionHistory;

  /// No description provided for @invAlertListSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi dòng là một lần hàng hóa chạm ngưỡng tồn thấp. “Đã xem” không bổ sung hàng.'**
  String get invAlertListSubtitle;

  /// No description provided for @invFilterAlerts.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc cảnh báo'**
  String get invFilterAlerts;

  /// No description provided for @invSearchAlerts.
  ///
  /// In vi, this message translates to:
  /// **'Tìm cảnh báo'**
  String get invSearchAlerts;

  /// No description provided for @invSearchAlertsHint.
  ///
  /// In vi, this message translates to:
  /// **'Tên hoặc SKU tại thời điểm cảnh báo'**
  String get invSearchAlertsHint;

  /// No description provided for @invAlertStatusFilter.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái cảnh báo'**
  String get invAlertStatusFilter;

  /// No description provided for @invSortTriggeredAt.
  ///
  /// In vi, this message translates to:
  /// **'Thời điểm phát'**
  String get invSortTriggeredAt;

  /// No description provided for @invSortLastUpdated.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật gần nhất'**
  String get invSortLastUpdated;

  /// No description provided for @invSortNewestFirst.
  ///
  /// In vi, this message translates to:
  /// **'Mới nhất trước'**
  String get invSortNewestFirst;

  /// No description provided for @invSortOldestFirst.
  ///
  /// In vi, this message translates to:
  /// **'Cũ nhất trước'**
  String get invSortOldestFirst;

  /// No description provided for @invEmptyAlertsAll.
  ///
  /// In vi, this message translates to:
  /// **'Không có đợt cảnh báo phù hợp với bộ lọc.'**
  String get invEmptyAlertsAll;

  /// No description provided for @invEmptyAlertsStatus.
  ///
  /// In vi, this message translates to:
  /// **'Không có cảnh báo {status}.'**
  String invEmptyAlertsStatus(String status);

  /// No description provided for @invViewAll.
  ///
  /// In vi, this message translates to:
  /// **'Xem tất cả'**
  String get invViewAll;

  /// No description provided for @invItemSkuCol.
  ///
  /// In vi, this message translates to:
  /// **'Hàng hóa / SKU'**
  String get invItemSkuCol;

  /// No description provided for @invAtTriggerThresholdCol.
  ///
  /// In vi, this message translates to:
  /// **'Lúc phát / Ngưỡng'**
  String get invAtTriggerThresholdCol;

  /// No description provided for @invAlertThresholdCell.
  ///
  /// In vi, this message translates to:
  /// **'{qty}\nNgưỡng {threshold}'**
  String invAlertThresholdCell(String qty, String threshold);

  /// No description provided for @invAlertCardSummary.
  ///
  /// In vi, this message translates to:
  /// **'Còn {qty} · ngưỡng {threshold} · {time}'**
  String invAlertCardSummary(String qty, String threshold, String time);

  /// No description provided for @invEndAlerts.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị tất cả {count} cảnh báo'**
  String invEndAlerts(int count);

  /// No description provided for @invView.
  ///
  /// In vi, this message translates to:
  /// **'Xem'**
  String get invView;

  /// No description provided for @invSyncLoadingPref.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải lựa chọn...'**
  String get invSyncLoadingPref;

  /// No description provided for @invSyncDisabled.
  ///
  /// In vi, this message translates to:
  /// **'Đang tắt. Bạn có thể tải lại cảnh báo khi cần.'**
  String get invSyncDisabled;

  /// No description provided for @invSyncPollingActive.
  ///
  /// In vi, this message translates to:
  /// **'Đang kiểm tra cảnh báo mỗi {seconds} giây.'**
  String invSyncPollingActive(int seconds);

  /// No description provided for @invSyncPollingError.
  ///
  /// In vi, this message translates to:
  /// **'Chưa kiểm tra được cảnh báo. Bạn vẫn có thể tải lại thủ công.'**
  String get invSyncPollingError;

  /// No description provided for @invSyncLoadingAlerts.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải cảnh báo...'**
  String get invSyncLoadingAlerts;

  /// No description provided for @invSyncRealtimeActive.
  ///
  /// In vi, this message translates to:
  /// **'Đang tự động cập nhật cảnh báo.'**
  String get invSyncRealtimeActive;

  /// No description provided for @invSyncRealtimeDisconnected.
  ///
  /// In vi, this message translates to:
  /// **'Chưa kết nối cập nhật tự động. Bạn vẫn có thể tải lại cảnh báo.'**
  String get invSyncRealtimeDisconnected;

  /// No description provided for @invAlertDateRange.
  ///
  /// In vi, this message translates to:
  /// **'Ngày phát cảnh báo'**
  String get invAlertDateRange;

  /// No description provided for @invPickAlertDateRange.
  ///
  /// In vi, this message translates to:
  /// **'Chọn ngày phát cảnh báo'**
  String get invPickAlertDateRange;

  /// No description provided for @invClearAlertDateFilter.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ lọc ngày phát'**
  String get invClearAlertDateFilter;

  /// No description provided for @invNoAuditManagePerm.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có quyền quản lý kiểm kê kho.'**
  String get invNoAuditManagePerm;

  /// No description provided for @invNoAuditViewPerm.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có quyền hoặc tính năng xem kiểm kê kho.'**
  String get invNoAuditViewPerm;

  /// No description provided for @invNoAuditAccess.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có quyền hoặc tính năng kiểm kê kho.'**
  String get invNoAuditAccess;

  /// No description provided for @invAuditCreatedTitle.
  ///
  /// In vi, this message translates to:
  /// **'Phiên kiểm kê đã tạo'**
  String get invAuditCreatedTitle;

  /// No description provided for @invOpenAuditSession.
  ///
  /// In vi, this message translates to:
  /// **'Mở phiên kiểm kê'**
  String get invOpenAuditSession;

  /// No description provided for @invCreateAuditTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tạo kiểm kê'**
  String get invCreateAuditTitle;

  /// No description provided for @invCreateDraftSession.
  ///
  /// In vi, this message translates to:
  /// **'Tạo phiên nháp'**
  String get invCreateDraftSession;

  /// No description provided for @invAuditCreateHint.
  ///
  /// In vi, this message translates to:
  /// **'Tạo phiên nháp chưa chốt dữ liệu và chưa thay đổi tồn kho. Kho được chọn sẽ không đổi sau khi tạo. Nên bắt đầu kiểm kê lúc ít giao dịch.'**
  String get invAuditCreateHint;

  /// No description provided for @invAuditCreateUncertain.
  ///
  /// In vi, this message translates to:
  /// **'Chưa rõ phiên kiểm kê đã được tạo hay chưa. Nội dung được giữ nguyên; bấm thử lại sẽ không tạo trùng phiên.'**
  String get invAuditCreateUncertain;

  /// No description provided for @invReconcileAuditList.
  ///
  /// In vi, this message translates to:
  /// **'Đối chiếu danh sách kiểm kê'**
  String get invReconcileAuditList;

  /// No description provided for @invAuditConflictTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đã đối chiếu yêu cầu tạo?'**
  String get invAuditConflictTitle;

  /// No description provided for @invAuditConflictMessage.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ mở yêu cầu mới sau khi đã kiểm tra đúng phiên trong danh sách. Không dùng thao tác này để thay thế yêu cầu timeout chưa xác minh.'**
  String get invAuditConflictMessage;

  /// No description provided for @invReconciledConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Đã đối chiếu'**
  String get invReconciledConfirm;

  /// No description provided for @invReconciledKeyConflict.
  ///
  /// In vi, this message translates to:
  /// **'Đã đối chiếu xung đột mã'**
  String get invReconciledKeyConflict;

  /// No description provided for @invSelectActiveWarehouseSnackbar.
  ///
  /// In vi, this message translates to:
  /// **'Hãy chọn kho đang hoạt động.'**
  String get invSelectActiveWarehouseSnackbar;

  /// No description provided for @invSelectActiveWarehouse.
  ///
  /// In vi, this message translates to:
  /// **'Chọn kho đang hoạt động'**
  String get invSelectActiveWarehouse;

  /// No description provided for @invAuditNoteField.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú kiểm kê'**
  String get invAuditNoteField;

  /// No description provided for @invStartAuditTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu kiểm kê?'**
  String get invStartAuditTitle;

  /// No description provided for @invStartAuditMessage.
  ///
  /// In vi, this message translates to:
  /// **'{code} · {warehouse}\n\nHệ thống chốt toàn bộ hàng hóa được theo dõi, gồm cả hàng hóa ngừng hoạt động. Kho vẫn có thể phát sinh giao dịch; nhập, xuất hoặc chế biến có thể khiến bạn phải hủy phiên và đếm lại. Nên kiểm kê lúc ít giao dịch.'**
  String invStartAuditMessage(String code, String warehouse);

  /// No description provided for @invStartAuditAction.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu kiểm kê'**
  String get invStartAuditAction;

  /// No description provided for @invConfirmAuditTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chốt kiểm kê?'**
  String get invConfirmAuditTitle;

  /// No description provided for @invConfirmAuditMessage.
  ///
  /// In vi, this message translates to:
  /// **'{code}\n{warehouseName} · {warehouseCode}\nĐã đếm {counted}/{total} · {changed} dòng chênh lệch\n\nThao tác có thể điều chỉnh tồn vật lý bằng chứng từ tự động. Máy chủ sẽ kiểm tra tồn đang giữ và biến động kể từ lúc bắt đầu. Phiên đã chốt chỉ đọc.'**
  String invConfirmAuditMessage(
    String code,
    String warehouseName,
    String warehouseCode,
    int counted,
    int total,
    int changed,
  );

  /// No description provided for @invConfirmAuditAction.
  ///
  /// In vi, this message translates to:
  /// **'Chốt kiểm kê'**
  String get invConfirmAuditAction;

  /// No description provided for @invAuditDetailTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết kiểm kê'**
  String get invAuditDetailTitle;

  /// No description provided for @invReloadAuditKeepDraftTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại kiểm kê, giữ bản nhập'**
  String get invReloadAuditKeepDraftTooltip;

  /// No description provided for @invAuditSessionActionsTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác phiên'**
  String get invAuditSessionActionsTooltip;

  /// No description provided for @invCancelAuditSession.
  ///
  /// In vi, this message translates to:
  /// **'Hủy phiên'**
  String get invCancelAuditSession;

  /// No description provided for @invCancelAuditSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Không thay đổi tồn, vẫn giữ bảng số đếm đã lưu'**
  String get invCancelAuditSubtitle;

  /// No description provided for @invChangedLinesBadge.
  ///
  /// In vi, this message translates to:
  /// **'{count} dòng chênh lệch'**
  String invChangedLinesBadge(int count);

  /// No description provided for @invAuditEventCreated.
  ///
  /// In vi, this message translates to:
  /// **'Tạo'**
  String get invAuditEventCreated;

  /// No description provided for @invAuditEventStarted.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu'**
  String get invAuditEventStarted;

  /// No description provided for @invAuditEventConfirmed.
  ///
  /// In vi, this message translates to:
  /// **'Chốt'**
  String get invAuditEventConfirmed;

  /// No description provided for @invAuditEventCancelled.
  ///
  /// In vi, this message translates to:
  /// **'Hủy'**
  String get invAuditEventCancelled;

  /// No description provided for @invViewAdjustmentDoc.
  ///
  /// In vi, this message translates to:
  /// **'Xem chứng từ điều chỉnh {code}'**
  String invViewAdjustmentDoc(String code);

  /// No description provided for @invAuditNoAdjustmentNeeded.
  ///
  /// In vi, this message translates to:
  /// **'Số đếm khớp hệ thống, không phát sinh điều chỉnh.'**
  String get invAuditNoAdjustmentNeeded;

  /// No description provided for @invAuditDraftNoSheetHint.
  ///
  /// In vi, this message translates to:
  /// **'Phiên nháp chưa có bảng số đếm. Nhấn “Bắt đầu kiểm kê” để chốt phạm vi và dữ liệu hệ thống.'**
  String get invAuditDraftNoSheetHint;

  /// No description provided for @invAuditStockMovedHint.
  ///
  /// In vi, this message translates to:
  /// **'Trong lúc đếm có đơn hàng hoặc phiếu kho mới. Bạn cứ đếm tiếp; hệ thống sẽ tự kiểm tra lại khi chốt.'**
  String get invAuditStockMovedHint;

  /// No description provided for @invCountedProgress.
  ///
  /// In vi, this message translates to:
  /// **'Đã đếm {counted}/{total}'**
  String invCountedProgress(int counted, int total);

  /// No description provided for @invCountedProgressSemantics.
  ///
  /// In vi, this message translates to:
  /// **'Đã đếm {counted} trên {total} dòng'**
  String invCountedProgressSemantics(int counted, int total);

  /// No description provided for @invAuditSessionCancelled.
  ///
  /// In vi, this message translates to:
  /// **'Phiên đã hủy'**
  String get invAuditSessionCancelled;

  /// No description provided for @invAuditSessionConfirmed.
  ///
  /// In vi, this message translates to:
  /// **'Phiên đã chốt'**
  String get invAuditSessionConfirmed;

  /// No description provided for @invAtTimeSuffix.
  ///
  /// In vi, this message translates to:
  /// **' lúc {time}'**
  String invAtTimeSuffix(String time);

  /// No description provided for @invAuditCancelledReadOnly.
  ///
  /// In vi, this message translates to:
  /// **'Không thay đổi tồn. Chỉ xem, không sửa được.'**
  String get invAuditCancelledReadOnly;

  /// No description provided for @invAuditConfirmedReadOnly.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ xem, không sửa được.'**
  String get invAuditConfirmedReadOnly;

  /// No description provided for @invAuditSaveDraftsBeforeConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Lưu hết bản nhập trước khi chốt kiểm kê.'**
  String get invAuditSaveDraftsBeforeConfirm;

  /// No description provided for @invAuditUncountedRemaining.
  ///
  /// In vi, this message translates to:
  /// **'Còn dòng chưa đếm trên toàn phiên. Dùng bộ lọc “Chưa đếm” để tìm.'**
  String get invAuditUncountedRemaining;

  /// No description provided for @invAuditCannotConfirmBusy.
  ///
  /// In vi, this message translates to:
  /// **'Chưa thể chốt khi đang tải, xử lý hoặc cần đối chiếu dữ liệu.'**
  String get invAuditCannotConfirmBusy;

  /// No description provided for @invUnsavedLinesCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} dòng chưa lưu'**
  String invUnsavedLinesCount(int count);

  /// No description provided for @invUnsavedNoteSuffix.
  ///
  /// In vi, this message translates to:
  /// **' · Có ghi chú chưa lưu'**
  String get invUnsavedNoteSuffix;

  /// No description provided for @invSaveDrafts.
  ///
  /// In vi, this message translates to:
  /// **'Lưu bản nhập'**
  String get invSaveDrafts;

  /// No description provided for @invAuditReviewTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cần đối chiếu dữ liệu'**
  String get invAuditReviewTitle;

  /// No description provided for @invAuditReviewMessage.
  ///
  /// In vi, this message translates to:
  /// **'Số bạn đã nhập vẫn được giữ. Hãy tải lại để xem dữ liệu mới nhất trước khi tiếp tục.'**
  String get invAuditReviewMessage;

  /// No description provided for @invLoadAndReconcile.
  ///
  /// In vi, this message translates to:
  /// **'Tải và đối chiếu'**
  String get invLoadAndReconcile;

  /// No description provided for @invReconciledContinue.
  ///
  /// In vi, this message translates to:
  /// **'Đã đối chiếu, tiếp tục'**
  String get invReconciledContinue;

  /// No description provided for @invRetryExactOriginal.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại đúng yêu cầu ban đầu'**
  String get invRetryExactOriginal;

  /// No description provided for @invReconcileDraftTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đã đối chiếu bản nhập?'**
  String get invReconcileDraftTitle;

  /// No description provided for @invReconcileDraftMessage.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác nhận được lần lưu vừa rồi đã áp dụng hay chưa. Chỉ tiếp tục sau khi đã đối chiếu các dòng và ghi chú với dữ liệu máy chủ. Thao tác này giữ bản nhập và không tự gửi lại.'**
  String get invReconcileDraftMessage;

  /// No description provided for @invReconciledKeepDraft.
  ///
  /// In vi, this message translates to:
  /// **'Đã đối chiếu, giữ bản nhập'**
  String get invReconciledKeepDraft;

  /// No description provided for @invContinueEditingAfterReconcile.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục sửa sau đối chiếu'**
  String get invContinueEditingAfterReconcile;

  /// No description provided for @invCancelAuditDialogTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hủy phiên kiểm kê?'**
  String get invCancelAuditDialogTitle;

  /// No description provided for @invEditAuditNoteTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sửa ghi chú kiểm kê'**
  String get invEditAuditNoteTitle;

  /// No description provided for @invDoNotCancel.
  ///
  /// In vi, this message translates to:
  /// **'Không hủy'**
  String get invDoNotCancel;

  /// No description provided for @invConfirmCancelAudit.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận hủy phiên'**
  String get invConfirmCancelAudit;

  /// No description provided for @invCancelAuditDialogBody.
  ///
  /// In vi, this message translates to:
  /// **'Hủy phiên không thay đổi tồn và vẫn giữ bảng số đếm đã lưu.{dirtyPart} Để trống ghi chú sẽ giữ ghi chú cũ.'**
  String invCancelAuditDialogBody(String dirtyPart);

  /// No description provided for @invCancelAuditDirtyPart.
  ///
  /// In vi, this message translates to:
  /// **' {count} dòng đang nhập chưa lưu sẽ được bỏ sau khi hủy thành công.'**
  String invCancelAuditDirtyPart(int count);

  /// No description provided for @invCancelReasonOptionalField.
  ///
  /// In vi, this message translates to:
  /// **'Lý do / ghi chú (tùy chọn)'**
  String get invCancelReasonOptionalField;

  /// No description provided for @invNoteBlankToClearField.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú (để trống để xóa)'**
  String get invNoteBlankToClearField;

  /// No description provided for @invCloseDialogToReconcileNote.
  ///
  /// In vi, this message translates to:
  /// **'Đóng cửa sổ để đối chiếu dữ liệu. Ghi chú đang soạn được giữ để bạn mở lại và tiếp tục.'**
  String get invCloseDialogToReconcileNote;

  /// No description provided for @invCountSheetTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bảng số đếm'**
  String get invCountSheetTitle;

  /// No description provided for @invCountSheetSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhập đúng số lượng đếm được trên kệ, gồm cả hàng đang giữ cho đơn. Tên, đơn vị, tồn hệ thống và giá được lấy tại lúc bắt đầu kiểm kê.'**
  String get invCountSheetSubtitle;

  /// No description provided for @invFilterAuditItems.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc dòng kiểm kê'**
  String get invFilterAuditItems;

  /// No description provided for @invSearchAuditItems.
  ///
  /// In vi, this message translates to:
  /// **'Tìm hàng hóa hoặc SKU trong phiên'**
  String get invSearchAuditItems;

  /// No description provided for @invCountFilterLabel.
  ///
  /// In vi, this message translates to:
  /// **'Số đếm'**
  String get invCountFilterLabel;

  /// No description provided for @invCounted.
  ///
  /// In vi, this message translates to:
  /// **'Đã đếm'**
  String get invCounted;

  /// No description provided for @invUncounted.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đếm'**
  String get invUncounted;

  /// No description provided for @invAllLines.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả dòng'**
  String get invAllLines;

  /// No description provided for @invOnlyDifferences.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ có chênh lệch'**
  String get invOnlyDifferences;

  /// No description provided for @invHasDifferences.
  ///
  /// In vi, this message translates to:
  /// **'Có chênh lệch'**
  String get invHasDifferences;

  /// No description provided for @invSystemQtyAtStart.
  ///
  /// In vi, this message translates to:
  /// **'Tồn lúc bắt đầu'**
  String get invSystemQtyAtStart;

  /// No description provided for @invSavedCount.
  ///
  /// In vi, this message translates to:
  /// **'Số đếm đã lưu'**
  String get invSavedCount;

  /// No description provided for @invSavedDifference.
  ///
  /// In vi, this message translates to:
  /// **'Chênh lệch đã lưu'**
  String get invSavedDifference;

  /// No description provided for @invPerPage.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi trang'**
  String get invPerPage;

  /// No description provided for @invUnsavedAcrossPages.
  ///
  /// In vi, this message translates to:
  /// **'{count} dòng chưa lưu · trên mọi trang'**
  String invUnsavedAcrossPages(int count);

  /// No description provided for @invAuditNoItems.
  ///
  /// In vi, this message translates to:
  /// **'Phiên này không có dòng hàng hóa'**
  String get invAuditNoItems;

  /// No description provided for @invAuditEmptySheetHint.
  ///
  /// In vi, this message translates to:
  /// **'Bảng số đếm trống (0 dòng).'**
  String get invAuditEmptySheetHint;

  /// No description provided for @invAuditNoMatchingItems.
  ///
  /// In vi, this message translates to:
  /// **'Không có hàng hóa nào khớp bộ lọc.'**
  String get invAuditNoMatchingItems;

  /// No description provided for @invItemUnitCol.
  ///
  /// In vi, this message translates to:
  /// **'Hàng hóa / Đơn vị'**
  String get invItemUnitCol;

  /// No description provided for @invActualCountCol.
  ///
  /// In vi, this message translates to:
  /// **'Số đếm thực tế'**
  String get invActualCountCol;

  /// No description provided for @invRefCostAtStartCol.
  ///
  /// In vi, this message translates to:
  /// **'Giá tham chiếu\nlúc bắt đầu'**
  String get invRefCostAtStartCol;

  /// No description provided for @invUnsavedDraftInSession.
  ///
  /// In vi, this message translates to:
  /// **'Còn bản nhập chưa lưu trong phiên làm việc.'**
  String get invUnsavedDraftInSession;

  /// No description provided for @invEnterNumberHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập số'**
  String get invEnterNumberHint;

  /// No description provided for @invEnteredUnsaved.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhập · chưa lưu'**
  String get invEnteredUnsaved;

  /// No description provided for @invSaved.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu'**
  String get invSaved;

  /// No description provided for @invSavedOnServer.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu trên máy chủ: {value}'**
  String invSavedOnServer(String value);

  /// No description provided for @invRestoreSavedCount.
  ///
  /// In vi, this message translates to:
  /// **'Khôi phục số đã lưu'**
  String get invRestoreSavedCount;

  /// No description provided for @invNoNote.
  ///
  /// In vi, this message translates to:
  /// **'Không có ghi chú'**
  String get invNoNote;

  /// No description provided for @invMatchesSystem.
  ///
  /// In vi, this message translates to:
  /// **'Khớp hệ thống'**
  String get invMatchesSystem;

  /// No description provided for @invShortage.
  ///
  /// In vi, this message translates to:
  /// **'Thiếu {amount} {unit}'**
  String invShortage(String amount, String unit);

  /// No description provided for @invSurplus.
  ///
  /// In vi, this message translates to:
  /// **'Thừa +{amount} {unit}'**
  String invSurplus(String amount, String unit);

  /// No description provided for @invProjectedDifference.
  ///
  /// In vi, this message translates to:
  /// **'Chênh lệch dự kiến · chưa lưu'**
  String get invProjectedDifference;

  /// No description provided for @invAuditRowMeta.
  ///
  /// In vi, this message translates to:
  /// **'Tồn lúc bắt đầu {systemQty} · Giá tham chiếu {refCost} / {unit}'**
  String invAuditRowMeta(String systemQty, String refCost, String unit);

  /// No description provided for @invExitUncertainTitle.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu đang chờ đối chiếu'**
  String get invExitUncertainTitle;

  /// No description provided for @invExitUnsavedTitle.
  ///
  /// In vi, this message translates to:
  /// **'Còn bản nhập chưa lưu'**
  String get invExitUnsavedTitle;

  /// No description provided for @invLeaveAndKeepDraft.
  ///
  /// In vi, this message translates to:
  /// **'Rời và giữ bản nhập'**
  String get invLeaveAndKeepDraft;

  /// No description provided for @invSaveAndLeave.
  ///
  /// In vi, this message translates to:
  /// **'Lưu và rời'**
  String get invSaveAndLeave;

  /// No description provided for @invDiscardAndLeave.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ bản nhập và rời'**
  String get invDiscardAndLeave;

  /// No description provided for @invExitUncertainBody.
  ///
  /// In vi, this message translates to:
  /// **'Kết quả thao tác chưa được xác minh. Nếu rời màn hình, yêu cầu ban đầu và bản nhập vẫn được giữ trong phiên làm việc này để tiếp tục đối chiếu.'**
  String get invExitUncertainBody;

  /// No description provided for @invExitUnsavedBody.
  ///
  /// In vi, this message translates to:
  /// **'Bản nhập được giữ khi chuyển trang hoặc quay lại trong cùng phiên làm việc. Đăng xuất hoặc đổi tài khoản/quyền sẽ xóa bản nhập chưa lưu.'**
  String get invExitUnsavedBody;

  /// No description provided for @invAuditListInfoBanner.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm kê toàn bộ hàng hóa được theo dõi tại thời điểm bắt đầu. Nên thực hiện cuối ca hoặc lúc ít giao dịch.'**
  String get invAuditListInfoBanner;

  /// No description provided for @invFilterAudits.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc kiểm kê'**
  String get invFilterAudits;

  /// No description provided for @invSearchAuditCodeOrNote.
  ///
  /// In vi, this message translates to:
  /// **'Tìm mã hoặc ghi chú kiểm kê'**
  String get invSearchAuditCodeOrNote;

  /// No description provided for @invAuditStatusFilter.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái kiểm kê'**
  String get invAuditStatusFilter;

  /// No description provided for @invAuditCode.
  ///
  /// In vi, this message translates to:
  /// **'Mã kiểm kê'**
  String get invAuditCode;

  /// No description provided for @invEmptyAudits.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có phiên kiểm kê phù hợp.'**
  String get invEmptyAudits;

  /// No description provided for @invAuditSessionCol.
  ///
  /// In vi, this message translates to:
  /// **'Phiên kiểm kê'**
  String get invAuditSessionCol;

  /// No description provided for @invProgressCol.
  ///
  /// In vi, this message translates to:
  /// **'Tiến độ'**
  String get invProgressCol;

  /// No description provided for @invAuditProgressCell.
  ///
  /// In vi, this message translates to:
  /// **'{counted}/{total} đã đếm\n{changed} dòng chênh lệch'**
  String invAuditProgressCell(int counted, int total, int changed);

  /// No description provided for @invEndAudits.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị tất cả {count} phiếu kiểm kê'**
  String invEndAudits(int count);

  /// No description provided for @invAuditCardMeta.
  ///
  /// In vi, this message translates to:
  /// **'{warehouse} · {changed} dòng chênh lệch · Tạo {date}'**
  String invAuditCardMeta(String warehouse, int changed, String date);

  /// No description provided for @invReconcileCreateTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Đối chiếu yêu cầu tạo'**
  String get invReconcileCreateTooltip;

  /// No description provided for @invContinueDraftAuditTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục phiên đang soạn'**
  String get invContinueDraftAuditTooltip;

  /// No description provided for @invStaleDialogTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chưa chốt được kiểm kê'**
  String get invStaleDialogTitle;

  /// No description provided for @invStaleDialogBody.
  ///
  /// In vi, this message translates to:
  /// **'Trong lúc đếm, kho đã có nhập, xuất hoặc bếp đã dùng nguyên liệu. Số đã đếm không còn khớp với tồn lúc bắt đầu nên hệ thống không chốt, tránh làm lệch kho.'**
  String get invStaleDialogBody;

  /// No description provided for @invStaleFactStockUnchanged.
  ///
  /// In vi, this message translates to:
  /// **'Tồn kho chưa bị thay đổi.'**
  String get invStaleFactStockUnchanged;

  /// No description provided for @invStaleFactCountsKept.
  ///
  /// In vi, this message translates to:
  /// **'Số đã đếm vẫn được giữ để xem lại.'**
  String get invStaleFactCountsKept;

  /// No description provided for @invStaleCanCancelHint.
  ///
  /// In vi, this message translates to:
  /// **'Hãy hủy phiên này và đếm lại ở phiên mới, nên làm lúc ít đơn.'**
  String get invStaleCanCancelHint;

  /// No description provided for @invStaleManagerCancelHint.
  ///
  /// In vi, this message translates to:
  /// **'Người quản lý kiểm kê cần hủy phiên này để đếm lại ở phiên mới.'**
  String get invStaleManagerCancelHint;

  /// No description provided for @invLater.
  ///
  /// In vi, this message translates to:
  /// **'Để sau'**
  String get invLater;

  /// No description provided for @invCancelAndRecount.
  ///
  /// In vi, this message translates to:
  /// **'Hủy phiên, đếm lại'**
  String get invCancelAndRecount;

  /// No description provided for @invGotIt.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiểu'**
  String get invGotIt;

  /// No description provided for @invStaleNoticeText.
  ///
  /// In vi, this message translates to:
  /// **'Phiên này không chốt được vì tồn kho đã thay đổi trong lúc đếm.'**
  String get invStaleNoticeText;

  /// No description provided for @invResolveAction.
  ///
  /// In vi, this message translates to:
  /// **'Xử lý'**
  String get invResolveAction;

  /// No description provided for @invAutoUpdateTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật tự động'**
  String get invAutoUpdateTitle;

  /// No description provided for @invSkuPrefix.
  ///
  /// In vi, this message translates to:
  /// **'SKU: {sku}'**
  String invSkuPrefix(String sku);

  /// No description provided for @invSkuSpacePrefix.
  ///
  /// In vi, this message translates to:
  /// **'SKU {sku}'**
  String invSkuSpacePrefix(String sku);

  /// No description provided for @errPasswordConfirmationMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu xác nhận không khớp.'**
  String get errPasswordConfirmationMismatch;

  /// No description provided for @errPasswordUnchanged.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu mới phải khác mật khẩu hiện tại.'**
  String get errPasswordUnchanged;

  /// No description provided for @settingsAccountChangePasswordSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật mật khẩu đăng nhập cho tài khoản này'**
  String get settingsAccountChangePasswordSubtitle;

  /// No description provided for @authChangePasswordTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đổi mật khẩu'**
  String get authChangePasswordTitle;

  /// No description provided for @authChangePasswordNotice.
  ///
  /// In vi, this message translates to:
  /// **'Sau khi đổi mật khẩu, tài khoản của bạn sẽ được đăng xuất khỏi tất cả thiết bị và cần đăng nhập lại.'**
  String get authChangePasswordNotice;

  /// No description provided for @authChangePasswordCurrentLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu hiện tại'**
  String get authChangePasswordCurrentLabel;

  /// No description provided for @authChangePasswordCurrentHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mật khẩu hiện tại'**
  String get authChangePasswordCurrentHint;

  /// No description provided for @authChangePasswordCurrentRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập mật khẩu hiện tại.'**
  String get authChangePasswordCurrentRequired;

  /// No description provided for @authChangePasswordCurrentTooLong.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu hiện tại không được vượt quá 200 ký tự.'**
  String get authChangePasswordCurrentTooLong;

  /// No description provided for @authChangePasswordCurrentIncorrect.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu hiện tại không đúng.'**
  String get authChangePasswordCurrentIncorrect;

  /// No description provided for @authChangePasswordNewLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu mới'**
  String get authChangePasswordNewLabel;

  /// No description provided for @authChangePasswordNewHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mật khẩu mới (8–100 ký tự)'**
  String get authChangePasswordNewHint;

  /// No description provided for @authChangePasswordNewHelper.
  ///
  /// In vi, this message translates to:
  /// **'Tối thiểu 8 ký tự, tối đa 100 ký tự và khác mật khẩu hiện tại.'**
  String get authChangePasswordNewHelper;

  /// No description provided for @authChangePasswordNewRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập mật khẩu mới.'**
  String get authChangePasswordNewRequired;

  /// No description provided for @authChangePasswordNewLength.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu mới phải từ 8 đến 100 ký tự.'**
  String get authChangePasswordNewLength;

  /// No description provided for @authChangePasswordConfirmLabel.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận mật khẩu mới'**
  String get authChangePasswordConfirmLabel;

  /// No description provided for @authChangePasswordConfirmHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập lại mật khẩu mới'**
  String get authChangePasswordConfirmHint;

  /// No description provided for @authChangePasswordConfirmRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng xác nhận mật khẩu mới.'**
  String get authChangePasswordConfirmRequired;

  /// No description provided for @authChangePasswordConfirmLength.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu xác nhận phải từ 8 đến 100 ký tự.'**
  String get authChangePasswordConfirmLength;

  /// No description provided for @authChangePasswordSubmit.
  ///
  /// In vi, this message translates to:
  /// **'Đổi mật khẩu'**
  String get authChangePasswordSubmit;

  /// No description provided for @authChangePasswordSubmitting.
  ///
  /// In vi, this message translates to:
  /// **'Đang đổi mật khẩu…'**
  String get authChangePasswordSubmitting;

  /// No description provided for @authChangePasswordSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đổi mật khẩu thành công, vui lòng đăng nhập lại.'**
  String get authChangePasswordSuccess;

  /// No description provided for @kitchenRejectItemAction.
  ///
  /// In vi, this message translates to:
  /// **'Báo hết / Từ chối'**
  String get kitchenRejectItemAction;

  /// No description provided for @kitchenRejectDialogTitle.
  ///
  /// In vi, this message translates to:
  /// **'Từ chối / Báo hết món'**
  String get kitchenRejectDialogTitle;

  /// No description provided for @kitchenRejectReasonOutOfIngredients.
  ///
  /// In vi, this message translates to:
  /// **'Hết nguyên liệu'**
  String get kitchenRejectReasonOutOfIngredients;

  /// No description provided for @kitchenRejectReasonOutOfDish.
  ///
  /// In vi, this message translates to:
  /// **'Hết món'**
  String get kitchenRejectReasonOutOfDish;

  /// No description provided for @kitchenRejectReasonCookingIssue.
  ///
  /// In vi, this message translates to:
  /// **'Sự cố chế biến'**
  String get kitchenRejectReasonCookingIssue;

  /// No description provided for @kitchenRejectReasonLabel.
  ///
  /// In vi, this message translates to:
  /// **'Lý do từ chối'**
  String get kitchenRejectReasonLabel;

  /// No description provided for @kitchenRejectReasonHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập lý do từ chối món…'**
  String get kitchenRejectReasonHint;

  /// No description provided for @kitchenRejectReasonRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập lý do từ chối hợp lệ.'**
  String get kitchenRejectReasonRequired;

  /// No description provided for @kitchenRejectReasonTooLong.
  ///
  /// In vi, this message translates to:
  /// **'Lý do từ chối không được vượt quá 1000 ký tự.'**
  String get kitchenRejectReasonTooLong;

  /// No description provided for @kitchenRejectMarkOutOfStock.
  ///
  /// In vi, this message translates to:
  /// **'Đánh dấu món tạm hết hàng trên thực đơn'**
  String get kitchenRejectMarkOutOfStock;

  /// No description provided for @kitchenRejectCookingWarning.
  ///
  /// In vi, this message translates to:
  /// **'Nếu món có theo dõi tồn kho, nguyên liệu đã xuất sẽ được ghi nhận là hao hụt (không hoàn lại kho).'**
  String get kitchenRejectCookingWarning;

  /// No description provided for @kitchenRejectConfirmAction.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận từ chối'**
  String get kitchenRejectConfirmAction;

  /// No description provided for @kitchenToastItemRejected.
  ///
  /// In vi, this message translates to:
  /// **'Đã từ chối món {itemName}.'**
  String kitchenToastItemRejected(String itemName);

  /// No description provided for @kitchenToastItemRejectedOutOfStock.
  ///
  /// In vi, this message translates to:
  /// **'Đã từ chối món {itemName}. Đã chuyển món sang Tạm hết hàng.'**
  String kitchenToastItemRejectedOutOfStock(String itemName);

  /// No description provided for @kitchenErrRejectTrackedCookingForbidden.
  ///
  /// In vi, this message translates to:
  /// **'Món này đang chế biến và đã trừ nguyên liệu trong kho. Vui lòng báo Quản lý hoặc Chủ quán xác nhận hủy.'**
  String get kitchenErrRejectTrackedCookingForbidden;

  /// No description provided for @kitchenErrRejectNoMenuAvailabilityPermission.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không có quyền thay đổi trạng thái còn/hết hàng trên thực đơn.'**
  String get kitchenErrRejectNoMenuAvailabilityPermission;

  /// No description provided for @kitchenErrRejectFeatureNotEntitled.
  ///
  /// In vi, this message translates to:
  /// **'Gói dịch vụ hiện chưa bật Màn hình bếp hoặc Quản lý thực đơn.'**
  String get kitchenErrRejectFeatureNotEntitled;

  /// No description provided for @kitchenErrRejectPaidOrder.
  ///
  /// In vi, this message translates to:
  /// **'Không thể từ chối món trên đơn đã thanh toán. Vui lòng liên hệ thu ngân hoặc quản lý.'**
  String get kitchenErrRejectPaidOrder;

  /// No description provided for @kitchenErrRejectItemNotEditable.
  ///
  /// In vi, this message translates to:
  /// **'Món đã hoàn thành hoặc đã phục vụ nên không thể từ chối. Đang tải lại danh sách.'**
  String get kitchenErrRejectItemNotEditable;

  /// No description provided for @kitchenErrRejectInvalidTransition.
  ///
  /// In vi, this message translates to:
  /// **'Đơn chưa gửi bếp hoặc đã kết thúc. Đang tải lại danh sách.'**
  String get kitchenErrRejectInvalidTransition;

  /// No description provided for @orderCancelCookingWarning.
  ///
  /// In vi, this message translates to:
  /// **'Món đang chế biến — nếu có theo dõi tồn kho, nguyên liệu đã xuất sẽ được tính là hao hụt và không cộng lại kho.'**
  String get orderCancelCookingWarning;

  /// No description provided for @orderLineCookingCancelNoPermission.
  ///
  /// In vi, this message translates to:
  /// **'Món đang chế biến cần quyền hủy đơn (Quản lý / Chủ quán) để hủy.'**
  String get orderLineCookingCancelNoPermission;

  /// No description provided for @realtimeOrderItemRejected.
  ///
  /// In vi, this message translates to:
  /// **'Bếp từ chối món {itemName} — {target} (Lý do: {reason})'**
  String realtimeOrderItemRejected(
    String itemName,
    String target,
    String reason,
  );

  /// No description provided for @realtimeOrderItemRejectedNoReason.
  ///
  /// In vi, this message translates to:
  /// **'Bếp từ chối món {itemName} — {target}'**
  String realtimeOrderItemRejectedNoReason(String itemName, String target);

  /// No description provided for @realtimeOrderItemRejectedFallback.
  ///
  /// In vi, this message translates to:
  /// **'Bếp vừa từ chối một món trong đơn hàng. Nhấn Xem đơn để kiểm tra.'**
  String get realtimeOrderItemRejectedFallback;

  /// No description provided for @realtimeOrderViewAction.
  ///
  /// In vi, this message translates to:
  /// **'Xem đơn'**
  String get realtimeOrderViewAction;

  /// No description provided for @errItemOutOfStock.
  ///
  /// In vi, this message translates to:
  /// **'Món đã tạm hết hàng. Đang cập nhật lại thực đơn.'**
  String get errItemOutOfStock;

  /// No description provided for @routePaymentGroupNew.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán gộp'**
  String get routePaymentGroupNew;

  /// No description provided for @paymentGroupActionButton.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán gộp'**
  String get paymentGroupActionButton;

  /// No description provided for @paymentGroupHistoryButton.
  ///
  /// In vi, this message translates to:
  /// **'Bill gộp'**
  String get paymentGroupHistoryButton;

  /// No description provided for @paymentGroupHistoryTitle.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử thanh toán gộp'**
  String get paymentGroupHistoryTitle;

  /// No description provided for @paymentGroupHistoryEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có hóa đơn thanh toán gộp nào.'**
  String get paymentGroupHistoryEmpty;

  /// No description provided for @paymentGroupSelectTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chọn đơn cần thanh toán gộp'**
  String get paymentGroupSelectTitle;

  /// No description provided for @paymentGroupSelectHint.
  ///
  /// In vi, this message translates to:
  /// **'Chọn từ 2 đến 20 đơn chưa thanh toán (đã xác nhận trở lên, cùng loại tiền tệ).'**
  String get paymentGroupSelectHint;

  /// No description provided for @paymentGroupSelectedCount.
  ///
  /// In vi, this message translates to:
  /// **'Đã chọn {count}/20 đơn'**
  String paymentGroupSelectedCount(int count);

  /// No description provided for @paymentGroupNoCandidates.
  ///
  /// In vi, this message translates to:
  /// **'Không có đơn chưa thanh toán đủ điều kiện gộp.'**
  String get paymentGroupNoCandidates;

  /// No description provided for @paymentGroupPreviewButton.
  ///
  /// In vi, this message translates to:
  /// **'Xem trước bill gộp'**
  String get paymentGroupPreviewButton;

  /// No description provided for @paymentGroupBackToSelection.
  ///
  /// In vi, this message translates to:
  /// **'Chọn lại đơn'**
  String get paymentGroupBackToSelection;

  /// No description provided for @paymentGroupOrdersCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} đơn'**
  String paymentGroupOrdersCount(int count);

  /// No description provided for @paymentGroupSubtotalLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tạm tính'**
  String get paymentGroupSubtotalLabel;

  /// No description provided for @paymentGroupDiscountLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giảm giá'**
  String get paymentGroupDiscountLabel;

  /// No description provided for @paymentGroupTaxLabel.
  ///
  /// In vi, this message translates to:
  /// **'Thuế'**
  String get paymentGroupTaxLabel;

  /// No description provided for @paymentGroupServiceChargeLabel.
  ///
  /// In vi, this message translates to:
  /// **'Phí dịch vụ'**
  String get paymentGroupServiceChargeLabel;

  /// No description provided for @paymentGroupTotalLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tổng cộng'**
  String get paymentGroupTotalLabel;

  /// No description provided for @paymentGroupMethodLabel.
  ///
  /// In vi, this message translates to:
  /// **'Phương thức thanh toán'**
  String get paymentGroupMethodLabel;

  /// No description provided for @paymentGroupReferenceLabel.
  ///
  /// In vi, this message translates to:
  /// **'Mã giao dịch ngân hàng *'**
  String get paymentGroupReferenceLabel;

  /// No description provided for @paymentGroupReferenceHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mã tham chiếu hoặc giữ nội dung chuyển khoản'**
  String get paymentGroupReferenceHint;

  /// No description provided for @paymentGroupNoteLabel.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú (tùy chọn)'**
  String get paymentGroupNoteLabel;

  /// No description provided for @paymentGroupConfirmButton.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận đã thu tiền'**
  String get paymentGroupConfirmButton;

  /// No description provided for @paymentGroupRetryButton.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại xác nhận cũ'**
  String get paymentGroupRetryButton;

  /// No description provided for @paymentGroupRefreshPreviewButton.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật xem trước'**
  String get paymentGroupRefreshPreviewButton;

  /// No description provided for @paymentGroupRefreshPreviewHint.
  ///
  /// In vi, this message translates to:
  /// **'Đơn hàng hoặc số tiền vừa thay đổi. Hãy cập nhật xem trước trước khi thu tiền.'**
  String get paymentGroupRefreshPreviewHint;

  /// No description provided for @paymentGroupUncertainNotice.
  ///
  /// In vi, this message translates to:
  /// **'Kết quả thu tiền chưa xác minh được do lỗi kết nối. Bấm Thử lại để dùng đúng yêu cầu cũ, tránh thu trùng.'**
  String get paymentGroupUncertainNotice;

  /// No description provided for @paymentGroupPaidBanner.
  ///
  /// In vi, this message translates to:
  /// **'Đã thu tiền gộp thành công'**
  String get paymentGroupPaidBanner;

  /// No description provided for @paymentGroupPaidReplayedNote.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu trước đó đã được ghi nhận thành công.'**
  String get paymentGroupPaidReplayedNote;

  /// No description provided for @paymentGroupCompleteOrdersButton.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn tất tất cả đơn & đóng bàn'**
  String get paymentGroupCompleteOrdersButton;

  /// No description provided for @paymentGroupCompletedBanner.
  ///
  /// In vi, this message translates to:
  /// **'Đã hoàn tất {count} đơn và đóng toàn bộ bàn liên quan.'**
  String paymentGroupCompletedBanner(int count);

  /// No description provided for @paymentGroupCompletePartialHint.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ hoàn tất được khi mọi món của tất cả đơn đã được phục vụ xong.'**
  String get paymentGroupCompletePartialHint;

  /// No description provided for @paymentGroupDetailTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hóa đơn thanh toán gộp'**
  String get paymentGroupDetailTitle;

  /// No description provided for @paymentGroupBadge.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán gộp'**
  String get paymentGroupBadge;

  /// No description provided for @paymentGroupViewGroupBill.
  ///
  /// In vi, this message translates to:
  /// **'Xem bill gộp'**
  String get paymentGroupViewGroupBill;

  /// No description provided for @paymentGroupReprintButton.
  ///
  /// In vi, this message translates to:
  /// **'Sao chép bill in'**
  String get paymentGroupReprintButton;

  /// No description provided for @paymentGroupCopiedReceipt.
  ///
  /// In vi, this message translates to:
  /// **'Đã sao chép nội dung hóa đơn gộp.'**
  String get paymentGroupCopiedReceipt;

  /// No description provided for @paymentGroupStartAnother.
  ///
  /// In vi, this message translates to:
  /// **'Tạo bill gộp mới'**
  String get paymentGroupStartAnother;

  /// No description provided for @paymentGroupQrTitle.
  ///
  /// In vi, this message translates to:
  /// **'Mã VietQR cho bill gộp'**
  String get paymentGroupQrTitle;

  /// No description provided for @paymentGroupQrReload.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại mã QR'**
  String get paymentGroupQrReload;

  /// No description provided for @paymentGroupCurrencyLockedHint.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ chọn được các đơn cùng loại tiền tệ ({currency}).'**
  String paymentGroupCurrencyLockedHint(String currency);

  /// No description provided for @navPromotions.
  ///
  /// In vi, this message translates to:
  /// **'Khuyến mãi'**
  String get navPromotions;

  /// No description provided for @errInvalidPromotionDateRange.
  ///
  /// In vi, this message translates to:
  /// **'Ngày kết thúc không được nhỏ hơn ngày bắt đầu.'**
  String get errInvalidPromotionDateRange;

  /// No description provided for @errInvalidPromotionDiscountConfig.
  ///
  /// In vi, this message translates to:
  /// **'Cấu hình giảm giá không hợp lệ. Phần trăm phải nằm trong khoảng (0, 100) và giảm thẳng tiền không được đặt mức giảm tối đa.'**
  String get errInvalidPromotionDiscountConfig;

  /// No description provided for @errPromotionNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy chương trình khuyến mãi.'**
  String get errPromotionNotFound;

  /// No description provided for @errPromotionCodeAlreadyExists.
  ///
  /// In vi, this message translates to:
  /// **'Mã khuyến mãi đã tồn tại trong nhà hàng.'**
  String get errPromotionCodeAlreadyExists;

  /// No description provided for @errPromotionUsageLimitBelowUsed.
  ///
  /// In vi, this message translates to:
  /// **'Giới hạn số lượt mới không được nhỏ hơn số lượt đã sử dụng.'**
  String get errPromotionUsageLimitBelowUsed;

  /// No description provided for @errPromotionArchived.
  ///
  /// In vi, this message translates to:
  /// **'Chương trình khuyến mãi đã lưu trữ, không thể sửa hoặc kích hoạt lại.'**
  String get errPromotionArchived;

  /// No description provided for @errPromotionNotActive.
  ///
  /// In vi, this message translates to:
  /// **'Chương trình khuyến mãi đang tạm dừng hoặc đã lưu trữ.'**
  String get errPromotionNotActive;

  /// No description provided for @errPromotionNotStarted.
  ///
  /// In vi, this message translates to:
  /// **'Chương trình khuyến mãi chưa đến ngày áp dụng.'**
  String get errPromotionNotStarted;

  /// No description provided for @errPromotionExpired.
  ///
  /// In vi, this message translates to:
  /// **'Chương trình khuyến mãi đã hết hạn.'**
  String get errPromotionExpired;

  /// No description provided for @errPromotionQuotaExhausted.
  ///
  /// In vi, this message translates to:
  /// **'Chương trình khuyến mãi đã hết lượt sử dụng.'**
  String get errPromotionQuotaExhausted;

  /// No description provided for @errPromotionMinOrderNotMet.
  ///
  /// In vi, this message translates to:
  /// **'Giá trị đơn hàng chưa đạt mức tối thiểu để áp dụng khuyến mãi.'**
  String get errPromotionMinOrderNotMet;

  /// No description provided for @errPromotionDiscountExceedsOrderTotal.
  ///
  /// In vi, this message translates to:
  /// **'Mức giảm lớn hơn hoặc bằng tổng đơn hàng (tổng thanh toán phải lớn hơn 0).'**
  String get errPromotionDiscountExceedsOrderTotal;

  /// No description provided for @errOrderAlreadyHasPromotion.
  ///
  /// In vi, this message translates to:
  /// **'Đơn hàng đã áp một khuyến mãi. Vui lòng gỡ khuyến mãi hiện tại trước khi áp mã khác.'**
  String get errOrderAlreadyHasPromotion;

  /// No description provided for @errOrderHasNoPromotion.
  ///
  /// In vi, this message translates to:
  /// **'Đơn hàng hiện chưa có khuyến mãi nào để gỡ.'**
  String get errOrderHasNoPromotion;

  /// No description provided for @errOrderNotPromotable.
  ///
  /// In vi, this message translates to:
  /// **'Đơn hàng đã thanh toán, hoàn tất hoặc đã hủy nên không thể thay đổi khuyến mãi.'**
  String get errOrderNotPromotable;

  /// No description provided for @errConcurrentPromotionUpdate.
  ///
  /// In vi, this message translates to:
  /// **'Chương trình khuyến mãi vừa được cập nhật ở nơi khác. Vui lòng tải lại để xem bản mới nhất.'**
  String get errConcurrentPromotionUpdate;

  /// No description provided for @promotionErrInvalidResponse.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu khuyến mãi trả về không hợp lệ. Vui lòng tải lại.'**
  String get promotionErrInvalidResponse;

  /// No description provided for @promotionErrAccessChanged.
  ///
  /// In vi, this message translates to:
  /// **'Quyền truy cập khuyến mãi vừa thay đổi.'**
  String get promotionErrAccessChanged;

  /// No description provided for @promotionNoViewPermission.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không có quyền xem chương trình khuyến mãi.'**
  String get promotionNoViewPermission;

  /// No description provided for @promotionSearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm theo mã hoặc tên khuyến mãi…'**
  String get promotionSearchHint;

  /// No description provided for @promotionFilterTitle.
  ///
  /// In vi, this message translates to:
  /// **'Lọc khuyến mãi'**
  String get promotionFilterTitle;

  /// No description provided for @promotionFilterStatus.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái cấu hình'**
  String get promotionFilterStatus;

  /// No description provided for @promotionFilterDiscountType.
  ///
  /// In vi, this message translates to:
  /// **'Loại giảm giá'**
  String get promotionFilterDiscountType;

  /// No description provided for @promotionFilterActiveOnDate.
  ///
  /// In vi, this message translates to:
  /// **'Hiệu lực vào ngày'**
  String get promotionFilterActiveOnDate;

  /// No description provided for @promotionFilterPickDate.
  ///
  /// In vi, this message translates to:
  /// **'Chọn ngày kiểm tra hiệu lực'**
  String get promotionFilterPickDate;

  /// No description provided for @promotionFilterAnyDate.
  ///
  /// In vi, this message translates to:
  /// **'Mọi ngày'**
  String get promotionFilterAnyDate;

  /// No description provided for @promotionFilterSortBy.
  ///
  /// In vi, this message translates to:
  /// **'Sắp xếp theo'**
  String get promotionFilterSortBy;

  /// No description provided for @promotionFilterDirection.
  ///
  /// In vi, this message translates to:
  /// **'Thứ tự'**
  String get promotionFilterDirection;

  /// No description provided for @promotionSortStartDate.
  ///
  /// In vi, this message translates to:
  /// **'Ngày bắt đầu'**
  String get promotionSortStartDate;

  /// No description provided for @promotionSortEndDate.
  ///
  /// In vi, this message translates to:
  /// **'Ngày kết thúc'**
  String get promotionSortEndDate;

  /// No description provided for @promotionSortCreatedAt.
  ///
  /// In vi, this message translates to:
  /// **'Ngày tạo'**
  String get promotionSortCreatedAt;

  /// No description provided for @promotionSortUpdatedAt.
  ///
  /// In vi, this message translates to:
  /// **'Ngày cập nhật'**
  String get promotionSortUpdatedAt;

  /// No description provided for @promotionSortCode.
  ///
  /// In vi, this message translates to:
  /// **'Mã khuyến mãi'**
  String get promotionSortCode;

  /// No description provided for @promotionSortName.
  ///
  /// In vi, this message translates to:
  /// **'Tên chương trình'**
  String get promotionSortName;

  /// No description provided for @promotionSortDesc.
  ///
  /// In vi, this message translates to:
  /// **'Giảm dần'**
  String get promotionSortDesc;

  /// No description provided for @promotionSortAsc.
  ///
  /// In vi, this message translates to:
  /// **'Tăng dần'**
  String get promotionSortAsc;

  /// No description provided for @promotionFilterAll.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả'**
  String get promotionFilterAll;

  /// No description provided for @promotionStatusActive.
  ///
  /// In vi, this message translates to:
  /// **'Đang bật'**
  String get promotionStatusActive;

  /// No description provided for @promotionStatusPaused.
  ///
  /// In vi, this message translates to:
  /// **'Tạm dừng'**
  String get promotionStatusPaused;

  /// No description provided for @promotionStatusArchived.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu trữ'**
  String get promotionStatusArchived;

  /// No description provided for @promotionEffectiveScheduled.
  ///
  /// In vi, this message translates to:
  /// **'Chưa bắt đầu'**
  String get promotionEffectiveScheduled;

  /// No description provided for @promotionEffectiveRunning.
  ///
  /// In vi, this message translates to:
  /// **'Đang chạy'**
  String get promotionEffectiveRunning;

  /// No description provided for @promotionEffectiveExhausted.
  ///
  /// In vi, this message translates to:
  /// **'Hết lượt'**
  String get promotionEffectiveExhausted;

  /// No description provided for @promotionEffectiveExpired.
  ///
  /// In vi, this message translates to:
  /// **'Hết hạn'**
  String get promotionEffectiveExpired;

  /// No description provided for @promotionEffectivePaused.
  ///
  /// In vi, this message translates to:
  /// **'Tạm dừng'**
  String get promotionEffectivePaused;

  /// No description provided for @promotionEffectiveArchived.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu trữ'**
  String get promotionEffectiveArchived;

  /// No description provided for @promotionDiscountTypePercentage.
  ///
  /// In vi, this message translates to:
  /// **'Giảm theo %'**
  String get promotionDiscountTypePercentage;

  /// No description provided for @promotionDiscountTypeFixedAmount.
  ///
  /// In vi, this message translates to:
  /// **'Giảm thẳng tiền'**
  String get promotionDiscountTypeFixedAmount;

  /// No description provided for @promotionCreateTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tạo khuyến mãi mới'**
  String get promotionCreateTitle;

  /// No description provided for @promotionEditTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chỉnh sửa khuyến mãi'**
  String get promotionEditTitle;

  /// No description provided for @promotionDetailTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết khuyến mãi'**
  String get promotionDetailTitle;

  /// No description provided for @promotionCreateTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tạo khuyến mãi mới'**
  String get promotionCreateTooltip;

  /// No description provided for @promotionSaveSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu chương trình khuyến mãi.'**
  String get promotionSaveSuccess;

  /// No description provided for @promotionCreateSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã tạo chương trình khuyến mãi mới.'**
  String get promotionCreateSuccess;

  /// No description provided for @promotionStatusUpdateSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã cập nhật trạng thái khuyến mãi.'**
  String get promotionStatusUpdateSuccess;

  /// No description provided for @promotionEmptyTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có chương trình khuyến mãi'**
  String get promotionEmptyTitle;

  /// No description provided for @promotionEmptyHint.
  ///
  /// In vi, this message translates to:
  /// **'Tạo chương trình khuyến mãi đầu tiên để áp dụng giảm giá trên đơn hàng.'**
  String get promotionEmptyHint;

  /// No description provided for @promotionEmptyFilteredTitle.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy khuyến mãi phù hợp'**
  String get promotionEmptyFilteredTitle;

  /// No description provided for @promotionEmptyFilteredHint.
  ///
  /// In vi, this message translates to:
  /// **'Thử thay đổi từ khóa hoặc xóa bớt bộ lọc.'**
  String get promotionEmptyFilteredHint;

  /// No description provided for @promotionEndOfList.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiển thị {count} khuyến mãi'**
  String promotionEndOfList(int count);

  /// No description provided for @promotionFieldCode.
  ///
  /// In vi, this message translates to:
  /// **'Mã khuyến mãi *'**
  String get promotionFieldCode;

  /// No description provided for @promotionFieldCodeHint.
  ///
  /// In vi, this message translates to:
  /// **'VD: SALE15, KHAI_TRUONG'**
  String get promotionFieldCodeHint;

  /// No description provided for @promotionFieldCodeHelper.
  ///
  /// In vi, this message translates to:
  /// **'2–50 ký tự gồm A-Z, 0-9, _ hoặc - (tự viết hoa).'**
  String get promotionFieldCodeHelper;

  /// No description provided for @promotionFieldCodeLockedHelper.
  ///
  /// In vi, this message translates to:
  /// **'Mã khuyến mãi không thể thay đổi sau khi tạo.'**
  String get promotionFieldCodeLockedHelper;

  /// No description provided for @promotionFieldName.
  ///
  /// In vi, this message translates to:
  /// **'Tên chương trình *'**
  String get promotionFieldName;

  /// No description provided for @promotionFieldNameHint.
  ///
  /// In vi, this message translates to:
  /// **'VD: Giảm 15% tối đa 50k'**
  String get promotionFieldNameHint;

  /// No description provided for @promotionFieldDescription.
  ///
  /// In vi, this message translates to:
  /// **'Mô tả'**
  String get promotionFieldDescription;

  /// No description provided for @promotionFieldDescriptionHint.
  ///
  /// In vi, this message translates to:
  /// **'Điều kiện áp dụng hoặc ghi chú nội bộ'**
  String get promotionFieldDescriptionHint;

  /// No description provided for @promotionFieldDiscountType.
  ///
  /// In vi, this message translates to:
  /// **'Hình thức giảm giá'**
  String get promotionFieldDiscountType;

  /// No description provided for @promotionFieldDiscountPercent.
  ///
  /// In vi, this message translates to:
  /// **'Phần trăm giảm (%) *'**
  String get promotionFieldDiscountPercent;

  /// No description provided for @promotionFieldDiscountAmount.
  ///
  /// In vi, this message translates to:
  /// **'Số tiền giảm *'**
  String get promotionFieldDiscountAmount;

  /// No description provided for @promotionFieldMaxDiscount.
  ///
  /// In vi, this message translates to:
  /// **'Giảm tối đa (tùy chọn)'**
  String get promotionFieldMaxDiscount;

  /// No description provided for @promotionFieldMaxDiscountHelper.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ trống nếu không giới hạn mức giảm tối đa.'**
  String get promotionFieldMaxDiscountHelper;

  /// No description provided for @promotionFieldMinOrder.
  ///
  /// In vi, this message translates to:
  /// **'Đơn hàng tối thiểu'**
  String get promotionFieldMinOrder;

  /// No description provided for @promotionFieldMinOrderHelper.
  ///
  /// In vi, this message translates to:
  /// **'Để trống hoặc 0 nếu áp dụng cho mọi đơn.'**
  String get promotionFieldMinOrderHelper;

  /// No description provided for @promotionFieldStartDate.
  ///
  /// In vi, this message translates to:
  /// **'Ngày bắt đầu *'**
  String get promotionFieldStartDate;

  /// No description provided for @promotionFieldEndDate.
  ///
  /// In vi, this message translates to:
  /// **'Ngày kết thúc *'**
  String get promotionFieldEndDate;

  /// No description provided for @promotionFieldUsageLimit.
  ///
  /// In vi, this message translates to:
  /// **'Giới hạn số lượt (tùy chọn)'**
  String get promotionFieldUsageLimit;

  /// No description provided for @promotionFieldUsageLimitHelper.
  ///
  /// In vi, this message translates to:
  /// **'Để trống nếu không giới hạn lượt sử dụng.'**
  String get promotionFieldUsageLimitHelper;

  /// No description provided for @promotionFieldUsageLimitUsedHelper.
  ///
  /// In vi, this message translates to:
  /// **'Đã sử dụng {used} lượt. Giới hạn mới phải từ {used} trở lên.'**
  String promotionFieldUsageLimitUsedHelper(int used);

  /// No description provided for @promotionValCodeRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập mã khuyến mãi.'**
  String get promotionValCodeRequired;

  /// No description provided for @promotionValCodeFormat.
  ///
  /// In vi, this message translates to:
  /// **'Mã phải dài 2–50 ký tự, chỉ gồm chữ cái A-Z, số 0-9, _ và -.'**
  String get promotionValCodeFormat;

  /// No description provided for @promotionValNameRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập tên chương trình.'**
  String get promotionValNameRequired;

  /// No description provided for @promotionValNameTooLong.
  ///
  /// In vi, this message translates to:
  /// **'Tên chương trình tối đa 150 ký tự.'**
  String get promotionValNameTooLong;

  /// No description provided for @promotionValDescriptionTooLong.
  ///
  /// In vi, this message translates to:
  /// **'Mô tả tối đa 500 ký tự.'**
  String get promotionValDescriptionTooLong;

  /// No description provided for @promotionValPercentRange.
  ///
  /// In vi, this message translates to:
  /// **'Phần trăm giảm phải lớn hơn 0 và nhỏ hơn 100.'**
  String get promotionValPercentRange;

  /// No description provided for @promotionValAmountPositive.
  ///
  /// In vi, this message translates to:
  /// **'Số tiền giảm phải lớn hơn 0.'**
  String get promotionValAmountPositive;

  /// No description provided for @promotionValMaxDiscountPositive.
  ///
  /// In vi, this message translates to:
  /// **'Mức giảm tối đa phải lớn hơn 0.'**
  String get promotionValMaxDiscountPositive;

  /// No description provided for @promotionValMaxDiscountForbidden.
  ///
  /// In vi, this message translates to:
  /// **'Loại giảm thẳng tiền không được đặt mức giảm tối đa.'**
  String get promotionValMaxDiscountForbidden;

  /// No description provided for @promotionValMinOrderNonNegative.
  ///
  /// In vi, this message translates to:
  /// **'Giá trị đơn tối thiểu không được âm.'**
  String get promotionValMinOrderNonNegative;

  /// No description provided for @promotionValDateRange.
  ///
  /// In vi, this message translates to:
  /// **'Ngày kết thúc phải lớn hơn hoặc bằng ngày bắt đầu.'**
  String get promotionValDateRange;

  /// No description provided for @promotionValUsageLimitMin.
  ///
  /// In vi, this message translates to:
  /// **'Giới hạn số lượt phải là số nguyên từ 1 trở lên.'**
  String get promotionValUsageLimitMin;

  /// No description provided for @promotionValUsageLimitBelowUsed.
  ///
  /// In vi, this message translates to:
  /// **'Giới hạn mới không được nhỏ hơn {used} lượt đã dùng.'**
  String promotionValUsageLimitBelowUsed(int used);

  /// No description provided for @promotionSummaryPercent.
  ///
  /// In vi, this message translates to:
  /// **'Giảm {percent}%'**
  String promotionSummaryPercent(String percent);

  /// No description provided for @promotionSummaryPercentCapped.
  ///
  /// In vi, this message translates to:
  /// **'Giảm {percent}% (tối đa {cap})'**
  String promotionSummaryPercentCapped(String percent, String cap);

  /// No description provided for @promotionSummaryFixed.
  ///
  /// In vi, this message translates to:
  /// **'Giảm {amount}'**
  String promotionSummaryFixed(String amount);

  /// No description provided for @promotionMinOrderTag.
  ///
  /// In vi, this message translates to:
  /// **'Đơn từ {amount}'**
  String promotionMinOrderTag(String amount);

  /// No description provided for @promotionNoMinOrder.
  ///
  /// In vi, this message translates to:
  /// **'Không yêu cầu đơn tối thiểu'**
  String get promotionNoMinOrder;

  /// No description provided for @promotionUsageLimited.
  ///
  /// In vi, this message translates to:
  /// **'Đã dùng {used}/{limit} · Còn {remaining}'**
  String promotionUsageLimited(int used, int limit, int remaining);

  /// No description provided for @promotionUsageUnlimited.
  ///
  /// In vi, this message translates to:
  /// **'Đã dùng {used} · Không giới hạn'**
  String promotionUsageUnlimited(int used);

  /// No description provided for @promotionRemainingCount.
  ///
  /// In vi, this message translates to:
  /// **'Còn {remaining} lượt'**
  String promotionRemainingCount(int remaining);

  /// No description provided for @promotionUnlimitedShort.
  ///
  /// In vi, this message translates to:
  /// **'Không giới hạn lượt'**
  String get promotionUnlimitedShort;

  /// No description provided for @promotionDateRange.
  ///
  /// In vi, this message translates to:
  /// **'{start} – {end}'**
  String promotionDateRange(String start, String end);

  /// No description provided for @promotionActionViewDetail.
  ///
  /// In vi, this message translates to:
  /// **'Xem chi tiết'**
  String get promotionActionViewDetail;

  /// No description provided for @promotionActionEdit.
  ///
  /// In vi, this message translates to:
  /// **'Chỉnh sửa'**
  String get promotionActionEdit;

  /// No description provided for @promotionActionPause.
  ///
  /// In vi, this message translates to:
  /// **'Tạm dừng'**
  String get promotionActionPause;

  /// No description provided for @promotionActionActivate.
  ///
  /// In vi, this message translates to:
  /// **'Kích hoạt lại'**
  String get promotionActionActivate;

  /// No description provided for @promotionActionArchive.
  ///
  /// In vi, this message translates to:
  /// **'Lưu trữ'**
  String get promotionActionArchive;

  /// No description provided for @promotionConfirmPauseTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tạm dừng khuyến mãi?'**
  String get promotionConfirmPauseTitle;

  /// No description provided for @promotionConfirmPauseMessage.
  ///
  /// In vi, this message translates to:
  /// **'Chương trình \"{name}\" ({code}) sẽ ngừng áp dụng cho đơn hàng mới cho đến khi bạn kích hoạt lại.'**
  String promotionConfirmPauseMessage(String name, String code);

  /// No description provided for @promotionConfirmActivateTitle.
  ///
  /// In vi, this message translates to:
  /// **'Kích hoạt khuyến mãi?'**
  String get promotionConfirmActivateTitle;

  /// No description provided for @promotionConfirmActivateMessage.
  ///
  /// In vi, this message translates to:
  /// **'Chương trình \"{name}\" ({code}) sẽ được bật lại theo khung ngày hiệu lực và lượt dùng còn lại.'**
  String promotionConfirmActivateMessage(String name, String code);

  /// No description provided for @promotionConfirmArchiveTitle.
  ///
  /// In vi, this message translates to:
  /// **'Lưu trữ khuyến mãi?'**
  String get promotionConfirmArchiveTitle;

  /// No description provided for @promotionConfirmArchiveMessage.
  ///
  /// In vi, this message translates to:
  /// **'Chương trình \"{name}\" ({code}) sẽ chuyển sang Đã lưu trữ. Sau khi lưu trữ, bạn không thể chỉnh sửa hoặc kích hoạt lại chương trình này.'**
  String promotionConfirmArchiveMessage(String name, String code);

  /// No description provided for @promotionDetailSectionRules.
  ///
  /// In vi, this message translates to:
  /// **'Quy tắc giảm giá'**
  String get promotionDetailSectionRules;

  /// No description provided for @promotionDetailSectionSchedule.
  ///
  /// In vi, this message translates to:
  /// **'Hiệu lực & Lượt dùng'**
  String get promotionDetailSectionSchedule;

  /// No description provided for @promotionDetailSectionAudit.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin cập nhật'**
  String get promotionDetailSectionAudit;

  /// No description provided for @promotionDetailCurrencyLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tiền tệ'**
  String get promotionDetailCurrencyLabel;

  /// No description provided for @promotionDetailCreatedAt.
  ///
  /// In vi, this message translates to:
  /// **'Tạo lúc'**
  String get promotionDetailCreatedAt;

  /// No description provided for @promotionDetailUpdatedAt.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật lúc'**
  String get promotionDetailUpdatedAt;

  /// No description provided for @promotionDetailVersion.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản'**
  String get promotionDetailVersion;

  /// No description provided for @promotionReloadLatest.
  ///
  /// In vi, this message translates to:
  /// **'Tải bản mới nhất'**
  String get promotionReloadLatest;

  /// No description provided for @orderPromotionApplyBtn.
  ///
  /// In vi, this message translates to:
  /// **'Áp khuyến mãi'**
  String get orderPromotionApplyBtn;

  /// No description provided for @orderPromotionRemoveBtn.
  ///
  /// In vi, this message translates to:
  /// **'Gỡ khuyến mãi'**
  String get orderPromotionRemoveBtn;

  /// No description provided for @orderPromotionDiscountLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giảm giá ({code})'**
  String orderPromotionDiscountLabel(String code);

  /// No description provided for @orderPromotionDialogTitle.
  ///
  /// In vi, this message translates to:
  /// **'Áp dụng khuyến mãi'**
  String get orderPromotionDialogTitle;

  /// No description provided for @orderPromotionManualCodeLabel.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mã khuyến mãi'**
  String get orderPromotionManualCodeLabel;

  /// No description provided for @orderPromotionManualCodeHint.
  ///
  /// In vi, this message translates to:
  /// **'VD: SALE15'**
  String get orderPromotionManualCodeHint;

  /// No description provided for @orderPromotionApplyCodeBtn.
  ///
  /// In vi, this message translates to:
  /// **'Áp dụng'**
  String get orderPromotionApplyCodeBtn;

  /// No description provided for @orderPromotionEligibleSection.
  ///
  /// In vi, this message translates to:
  /// **'Khuyến mãi khả dụng cho đơn'**
  String get orderPromotionEligibleSection;

  /// No description provided for @orderPromotionEligibleEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có khuyến mãi khả dụng cho đơn này. Bạn vẫn có thể nhập mã thủ công ở trên.'**
  String get orderPromotionEligibleEmpty;

  /// No description provided for @orderPromotionEstimatedSavings.
  ///
  /// In vi, this message translates to:
  /// **'Ước tính giảm {amount}'**
  String orderPromotionEstimatedSavings(String amount);

  /// No description provided for @orderPromotionApplySuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã áp dụng khuyến mãi {code}.'**
  String orderPromotionApplySuccess(String code);

  /// No description provided for @orderPromotionRemoveTitle.
  ///
  /// In vi, this message translates to:
  /// **'Gỡ khuyến mãi khỏi đơn?'**
  String get orderPromotionRemoveTitle;

  /// No description provided for @orderPromotionRemoveMessage.
  ///
  /// In vi, this message translates to:
  /// **'Khuyến mãi \"{name}\" ({code}) sẽ bị gỡ và tổng tiền đơn hàng sẽ được tính lại.'**
  String orderPromotionRemoveMessage(String name, String code);

  /// No description provided for @orderPromotionRemoveSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã gỡ khuyến mãi khỏi đơn hàng.'**
  String get orderPromotionRemoveSuccess;

  /// No description provided for @orderPromotionOrderChangedNote.
  ///
  /// In vi, this message translates to:
  /// **'Đơn hàng vừa được cập nhật. Vui lòng đóng và mở lại để xem khuyến mãi phù hợp nhất.'**
  String get orderPromotionOrderChangedNote;

  /// No description provided for @orderPaymentDiscountSummary.
  ///
  /// In vi, this message translates to:
  /// **'Tạm tính {subtotal} · Giảm {discount}'**
  String orderPaymentDiscountSummary(String subtotal, String discount);

  /// No description provided for @orderPaymentPromotionSummary.
  ///
  /// In vi, this message translates to:
  /// **'Tạm tính {subtotal} · Mã {code} (-{discount})'**
  String orderPaymentPromotionSummary(
    String subtotal,
    String code,
    String discount,
  );
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
