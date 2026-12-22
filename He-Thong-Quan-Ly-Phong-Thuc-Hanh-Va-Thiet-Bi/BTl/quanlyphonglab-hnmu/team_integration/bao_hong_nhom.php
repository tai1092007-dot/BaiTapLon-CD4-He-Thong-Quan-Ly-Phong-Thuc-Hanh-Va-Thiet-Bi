<?php
require_once __DIR__ . '/../includes/config.php';
require_once __DIR__ . '/../includes/business_rules.php';

$page_title = 'Tích hợp báo hỏng (Project Nhóm)';
$cta_label  = 'Về Form 2';
$cta_link   = '../form2_bao_hong.php';

$message = '';
$errors  = [];
$old = [
    'phong'  => '',
    'ma_tb'  => '',
    'muc_do' => 'Trung bình',
    'mo_ta'  => '',
];
$MUC_DO = ['Nhẹ', 'Trung bình', 'Khẩn cấp'];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!verify_csrf()) {
        $errors['form'] = 'CSRF token không hợp lệ.';
    } else {
        $old['phong']  = normalize_text((string)($_POST['phong'] ?? ''));
        $old['ma_tb']  = mb_strtoupper(normalize_text((string)($_POST['ma_tb'] ?? '')), 'UTF-8');
        $old['muc_do'] = normalize_text((string)($_POST['muc_do'] ?? 'Trung bình'));
        $old['mo_ta']  = normalize_text((string)($_POST['mo_ta'] ?? ''));

        if ($old['phong'] === '' || mb_strlen($old['phong'], 'UTF-8') < 2) {
            $errors['phong'] = 'Vui lòng nhập phòng thực hành hợp lệ.';
        }
        if (!preg_match('/^[A-Z0-9_-]{3,25}$/', $old['ma_tb'])) {
            $errors['ma_tb'] = 'Mã thiết bị 3–25 ký tự (chữ hoa, số, -, _).';
        }
        if (!in_array($old['muc_do'], $MUC_DO, true)) {
            $errors['muc_do'] = 'Mức độ không hợp lệ.';
        }
        if (mb_strlen($old['mo_ta'], 'UTF-8') < 10) {
            $errors['mo_ta'] = 'Mô tả tối thiểu 10 ký tự.';
        } elseif ($ruleErr = check_incident_severity_rule($old['muc_do'], $old['mo_ta'])) {
            $errors['mo_ta'] = $ruleErr;
        }

        if (empty($errors)) {
            // Chuẩn hóa payload chung để module nhóm (hoặc DB tầng sau) tiếp nhận
            $_SESSION['team_incidents'][] = [
                'source_module' => 'lab_equipment_management',
                'phong'         => $old['phong'],
                'ma_tb'         => $old['ma_tb'],
                'muc_do'        => $old['muc_do'],
                'mo_ta'         => $old['mo_ta'],
                'created_at'    => date('c'),
            ];
            $message = 'Đã đồng bộ báo hỏng ' . $old['ma_tb'] . ' vào luồng tích hợp nhóm.';
            $old['phong'] = $old['ma_tb'] = $old['mo_ta'] = '';
        }
    }
}
?>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title><?php echo e($page_title); ?></title>
    <link rel="stylesheet" href="../assets/style.css?v=4">
</head>
<body>
<div class="app-window">
    <header class="navbar">
        <div class="nav-left">
            <a href="../form1_dangky_phong.php" class="brand">
                <span class="brand-fallback">HNMU</span>
                <span>TÍCH HỢP NHÓM</span>
            </a>
        </div>
        <div class="nav-right">
            <a href="../index.php" class="btn-pill">Bảng Route & Wireframe</a>
        </div>
    </header>
    <main class="content-grid">
        <section class="info-side">
            <h1>Module Báo hỏng<br>chuẩn tích hợp</h1>
            <p class="subtitle">Đã áp dụng CSRF, chuẩn hóa UTF-8, kiểm tra nghiệp vụ BR-04 và chống XSS để gắn trực tiếp vào dự án nhóm.</p>
        </section>
        <section class="form-card">
            <?php if ($message !== ''): ?><div class="alert alert-success"><?php echo e($message); ?></div><?php endif; ?>
            <?php if (!empty($errors['form'])): ?><div class="alert alert-error"><?php echo e($errors['form']); ?></div><?php endif; ?>
            <form method="POST" action="" novalidate>
                <?php echo csrf_field(); ?>
                <div class="form-group">
                    <label for="phong">Phòng thực hành <span class="req">*</span></label>
                    <input type="text" id="phong" name="phong" class="form-control<?php echo input_invalid_class($errors, 'phong'); ?>" value="<?php echo e($old['phong']); ?>">
                    <?php echo field_error($errors, 'phong'); ?>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="ma_tb">Mã thiết bị <span class="req">*</span></label>
                        <input type="text" id="ma_tb" name="ma_tb" class="form-control<?php echo input_invalid_class($errors, 'ma_tb'); ?>" value="<?php echo e($old['ma_tb']); ?>">
                        <?php echo field_error($errors, 'ma_tb'); ?>
                    </div>
                    <div class="form-group">
                        <label for="muc_do">Mức độ</label>
                        <select id="muc_do" name="muc_do" class="form-control">
                            <?php foreach ($MUC_DO as $m): ?>
                                <option value="<?php echo e($m); ?>" <?php echo $old['muc_do'] === $m ? 'selected' : ''; ?>><?php echo e($m); ?></option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                </div>
                <div class="form-group">
                    <label for="mo_ta">Mô tả lỗi <span class="req">*</span></label>
                    <textarea id="mo_ta" name="mo_ta" class="form-control<?php echo input_invalid_class($errors, 'mo_ta'); ?>"><?php echo e($old['mo_ta']); ?></textarea>
                    <?php echo field_error($errors, 'mo_ta'); ?>
                </div>
                <button type="submit" class="btn-submit">Gửi đồng bộ →</button>
            </form>
        </section>
    </main>
</div>
</body>
</html>