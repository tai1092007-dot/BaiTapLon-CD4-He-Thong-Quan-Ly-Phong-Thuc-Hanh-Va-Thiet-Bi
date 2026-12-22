<?php
$SYSTEM_ROUTES = [
    [
        'route'     => '/labs/booking',
        'file'      => 'form1_dangky_phong.php',
        'method'    => 'GET, POST',
        'role'      => 'Sinh viên, Giảng viên',
        'module'    => 'Đăng ký mượn phòng thực hành',
        'status'    => 'Đã có form + validate',
    ],
    [
        'route'     => '/equipment/incidents',
        'file'      => 'form2_bao_hong.php',
        'method'    => 'GET, POST',
        'role'      => 'Sinh viên, Giảng viên, Kỹ thuật',
        'module'    => 'Báo cáo sự cố thiết bị',
        'status'    => 'Đã có form + validate',
    ],
    [
        'route'     => '/equipment/create',
        'file'      => 'form3_them_thietbi.php',
        'method'    => 'GET, POST',
        'role'      => 'Quản trị viên / Thủ kho',
        'module'    => 'Quản lý thêm thiết bị mới',
        'status'    => 'Đã có form + validate',
    ],
    [
        'route'     => '/equipment/loans',
        'file'      => 'form4_muon_tra.php',
        'method'    => 'GET, POST',
        'role'      => 'Sinh viên, Giảng viên, Thủ kho',
        'module'    => 'Phiếu mượn trả thiết bị',
        'status'    => 'Đã có form + validate',
    ],
    [
        'route'     => '/labs/feedback',
        'file'      => 'form5_danh_gia.php',
        'method'    => 'GET, POST',
        'role'      => 'Sinh viên, Giảng viên',
        'module'    => 'Đánh giá & Phản hồi chất lượng',
        'status'    => 'Đã có form + validate',
    ],
    [
        'route'     => '/team/incidents/submit',
        'file'      => 'team_integration/bao_hong_nhom.php',
        'method'    => 'POST',
        'role'      => 'Thành viên hệ thống nhóm',
        'module'    => 'Endpoint tích hợp báo hỏng',
        'status'    => 'Sẵn sàng tích hợp',
    ],
];

function route_file(string $routePath, array $routes): string
{
    foreach ($routes as $item) {
        if ($item['route'] === $routePath) {
            return $item['file'];
        }
    }
    return 'form1_dangky_phong.php';
}