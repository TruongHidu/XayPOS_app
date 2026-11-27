String? qrRequestMessage(String? code) => switch (code) {
  'QR_ORDER_DRAFT_NOT_SUBMITTED' =>
    'Đơn tại bàn chưa xác nhận. Hãy xác nhận đơn bằng luồng nhân viên rồi tải lại yêu cầu QR.',
  'QR_ORDER_REQUEST_EXPIRED' => 'Yêu cầu QR đã hết hạn.',
  'QR_REQUEST_SESSION_CHANGED' =>
    'Phiên bàn đã thay đổi. Không gắn yêu cầu cũ vào lượt khách mới.',
  'QR_ORDER_CHECKOUT_IN_PROGRESS' ||
  'CHECKOUT_STARTED' => 'Bàn đang thanh toán; không nhận thêm món.',
  'QR_ORDER_UNAVAILABLE' =>
    'QR của bàn hoặc quyền lợi gọi món hiện không còn hợp lệ.',
  'QR_REVIEW_CONTEXT_CHANGED' =>
    'Giá, món còn bán hoặc ngữ cảnh bàn đã thay đổi. Hãy tải lại và xác nhận lại.',
  'QR_LINE_UNAVAILABLE' =>
    'Có món vừa hết. Đã tải lại; hãy kiểm tra các món được bỏ rồi duyệt lại.',
  'QR_APPROVAL_EMPTY' => 'Đã bỏ hết món. Hãy từ chối yêu cầu thay vì duyệt.',
  'QR_EXCLUDED_ITEM_INVALID' =>
    'Danh sách món bỏ không khớp yêu cầu. Hãy tải lại rồi chọn lại.',
  'CONCURRENT_QR_REQUEST_UPDATE' =>
    'Yêu cầu QR đã được cập nhật. Hãy tải lại để kiểm tra.',
  'QR_ORDER_REQUEST_NOT_FOUND' =>
    'Không tìm thấy yêu cầu QR hoặc bạn không có quyền xem.',
  'INVALID_QR_REQUEST_TRANSITION' =>
    'Yêu cầu QR đã được xử lý hoặc không còn ở trạng thái chờ duyệt. Hãy tải lại để kiểm tra.',
  'FORBIDDEN' => 'Bạn chưa có đủ quyền để duyệt yêu cầu này.',
  // A cancellation reason: switching a QR channel off cancels its pending
  // requests.
  'QR_ORDERING_DISABLED' => 'Nhà hàng đã tắt gọi món qua QR.',
  _ => null,
};

/// Why a line can no longer be sold, as a short badge.
String qrUnavailableLabel(String? code) => switch (code) {
  'ITEM_OUT_OF_STOCK' => 'Hết hàng',
  'ITEM_NOT_SELLABLE' => 'Ngừng bán',
  'MENU_ITEM_NOT_FOUND' => 'Không còn trong thực đơn',
  _ => 'Không còn bán',
};
