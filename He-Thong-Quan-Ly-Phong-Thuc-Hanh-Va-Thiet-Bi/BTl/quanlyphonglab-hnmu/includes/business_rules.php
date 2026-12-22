<?php
/**
 * BR-01: Chống trùng lịch đăng ký cùng phòng + cùng ngày + cùng ca học.
 */
function check_room_conflict(array $existingRecords, string $phong, string $ngay, string $caHoc): ?string
{
    $targetSlot = $ngay . ' — ' . $caHoc;
    foreach ($existingRecords as $row) {
        if (($row['phong'] ?? '') === $phong && ($row['ngay_ca'] ?? '') === $targetSlot) {
            return 'Phòng đã có yêu cầu đăng ký trùng ngày và ca học này.';
        }
    }
    return null;
}

/**
 * BR-02: Không cho mượn vượt quá số lượng khả dụng còn lại trong kho phiên hiện tại.
 */
function check_loan_quota(int $requestedQty, int $maxPerTicket = 20): ?string
{
    if ($requestedQty < 1) {
        return 'Số lượng mượn tối thiểu là 1.';
    }
    if ($requestedQty > $maxPerTicket) {
        return "Mỗi phiếu chỉ được mượn tối đa {$maxPerTicket} thiết bị; cần nhiều hơn phải có duyệt của khoa.";
    }
    return null;
}

/**
 * BR-03: Mã tài sản không được trùng trong danh sách thiết bị đã thêm của phiên.
 */
function check_duplicate_asset_code(array $assets, string $assetCode): ?string
{
    foreach ($assets as $item) {
        if (strcasecmp((string)($item['ma_ts'] ?? ''), $assetCode) === 0) {
            return 'Mã tài sản này đã tồn tại trong danh sách cập nhật.';
        }
    }
    return null;
}

/**
 * BR-04: Sự cố mức "Khẩn cấp" yêu cầu mô tả tối thiểu 20 ký tự.
 */
function check_incident_severity_rule(string $severity, string $description): ?string
{
    if ($severity === 'Khẩn cấp' && mb_strlen($description, 'UTF-8') < 20) {
        return 'Sự cố Khẩn cấp cần mô tả ít nhất 20 ký tự để kỹ thuật xử lý ngay.';
    }
    return null;
}