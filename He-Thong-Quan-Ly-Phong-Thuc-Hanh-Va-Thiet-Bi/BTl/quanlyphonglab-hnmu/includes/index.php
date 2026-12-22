<?php
require_once 'includes/config.php';
require_once 'includes/routes.php';

$page_title = 'Tổng quan thiết kế, Wireframe & Routes';
$cta_label  = 'Mở Form 1';
$cta_link   = 'form1_dangky_phong.php';
$hasLogo    = file_exists(__DIR__ . '/assets/logo-hnmu.png');
?>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title><?php echo e($page_title); ?> | HNMU Lab</title>
    <link rel="stylesheet" href="assets/style.css?v=4">
</head>
<body>
<div class="app-window">
    <header class="navbar">
        <div class="nav-left">
            <a href="index.php" class="brand">
                <?php if ($hasLogo): ?><img src="assets/logo-hnmu.png" alt="Logo HNMU"><?php else: ?><span class="brand-fallback">HNMU</span><?php endif; ?>
                <span>ĐH THỦ ĐÔ HÀ NỘI</span>
            </a>
            <ul class="nav-links">
                <li><a href="index.php" class="active">Tổng quan</a></li>
                <li><a href="form1_dangky_phong.php">Form 1</a></li>
                <li><a href="form2_bao_hong.php">Form 2</a></li>
                <li><a href="form3_them_thietbi.php">Form 3</a></li>
                <li><a href="form4_muon_tra.php">Form 4</a></li>
                <li><a href="form5_danh_gia.php">Form 5</a></li>
            </ul>
        </div>
        <div class="nav-right">
            <a href="team_integration/bao_hong_nhom.php" class="btn-pill">Form tích hợp nhóm</a>
        </div>
    </header>

    <section class="info-side">
        <h1>Thống nhất 5 Form &<br>Route dự kiến</h1>
        <p class="subtitle">Wireframe chuẩn 2 cột (Header HNMU + Thông tin/Meta bên trái + Card Form bên phải), chưa lưu CSDL (dùng SESSION để kiểm thử).</p>
    </section>

    <section class="records-section" style="margin-top: 16px; border-top: none; padding-top: 0;">
        <div class="records-header">
            <h2>Danh sách route dự kiến</h2>
            <span class="count-badge"><?php echo count($SYSTEM_ROUTES); ?> endpoints</span>
        </div>
        <div class="table-wrap">
            <table class="data-table">
                <thead>
                    <tr>
                        <th>Route dự kiến</th>
                        <th>Chức năng</th>
                        <th>Method</th>
                        <th>Vai trò</th>
                        <th>File hiện tại</th>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach ($SYSTEM_ROUTES as $r): ?>
                    <tr>
                        <td><strong><?php echo e($r['route']); ?></strong></td>
                        <td><?php echo e($r['module']); ?></td>
                        <td><?php echo e($r['method']); ?></td>
                        <td><?php echo e($r['role']); ?></td>
                        <td><a href="<?php echo e($r['file']); ?>"><?php echo e($r['file']); ?></a></td>
                    </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </section>
</div>
</body>
</html>