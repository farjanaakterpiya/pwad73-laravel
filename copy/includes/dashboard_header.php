<?php
session_start();

if (!isset($_SESSION['email']) || $_SESSION['role'] != 'admin') {
    header("Location: ../login.php");
    exit;
}
?>


<?php
 if (!isset($pageTitle)) { $pageTitle = 'Dashboard'; } if (!isset($role)) { $role = 'User'; } $base = (strpos($_SERVER['PHP_SELF'], '/admin/') !== false || strpos($_SERVER['PHP_SELF'], '/student/') !== false || strpos($_SERVER['PHP_SELF'], '/instructor/') !== false) ? '../' : ''; ?>
<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title><?= htmlspecialchars($pageTitle) ?> | EduSpace</title><link rel="stylesheet" href="<?= $base ?>assets/css/style.css"></head><body class="dashboard-page">
<header class="dash-topbar"><a class="brand" href="<?= $base ?>index.html"><span class="brand-mark">E</span> EduSpace</a><div class="topbar-right"><span class="role-chip"><?= htmlspecialchars($role) ?></span><a class="user-mini" href="<?= $base ?>logout.php">Log out ↗</a></div></header>
<div class="dashboard-layout"><aside class="sidebar"><div class="side-label">WORKSPACE</div><a class="side-link active" href="#">▦ <span>Dashboard</span></a><a class="side-link" href="#">▣ <span>Courses</span></a><?php if ($role === 'Admin'): ?><a class="side-link" href="#">♙ <span>Users</span></a><a class="side-link" href="#">▤ <span>Categories</span></a><?php elseif ($role === 'Instructor'): ?><a class="side-link" href="#">＋ <span>Create course</span></a><a class="side-link" href="#">✉ <span>Students</span></a><?php else: ?><a class="side-link" href="#">✓ <span>My learning</span></a><a class="side-link" href="#">▧ <span>Certificates</span></a><?php endif; ?><div class="side-bottom"><a class="side-link" href="<?= $base ?>index.html">⌂ <span>Visit website</span></a></div></aside><main class="dashboard-content"><div class="dashboard-container">