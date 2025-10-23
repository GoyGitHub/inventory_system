<?php
// admin.php
include('dbconnection.php');
session_start();

// Ensure connection variable exists and is valid
if (!isset($conn) || !($conn instanceof mysqli)) {
    die("Database connection not found. Check dbconnection.php");
}

// Helper to fetch single count
function fetch_count($conn, $sql) {
    $res = mysqli_query($conn, $sql);
    if (!$res) return 0;
    $row = mysqli_fetch_assoc($res);
    return isset($row['total']) ? (int)$row['total'] : 0;
}

// ================== FETCH COUNTS ==================
$total_items     = fetch_count($conn, "SELECT COUNT(*) AS total FROM inventory");
$in_stock        = fetch_count($conn, "SELECT COUNT(*) AS total FROM inventory WHERE quantity > reorder_level");
$low_stock       = fetch_count($conn, "SELECT COUNT(*) AS total FROM inventory WHERE quantity <= reorder_level AND quantity > 0");
$out_stock       = fetch_count($conn, "SELECT COUNT(*) AS total FROM inventory WHERE quantity = 0");

$total_orders    = fetch_count($conn, "SELECT COUNT(*) AS total FROM purchase_orders");
$pending_orders  = fetch_count($conn, "SELECT COUNT(*) AS total FROM purchase_orders WHERE status = 'Pending'");
$approved_orders = fetch_count($conn, "SELECT COUNT(*) AS total FROM purchase_orders WHERE status = 'Approved'");
$received_orders = fetch_count($conn, "SELECT COUNT(*) AS total FROM purchase_orders WHERE status = 'Received'");

$unread_alerts   = fetch_count($conn, "SELECT COUNT(*) AS total FROM restock_alerts WHERE status = 'Unread'");

// Recent activities (prepared statement not necessary for this read-only example)
$recent_activities_query = "
    SELECT s.created_at, i.item_name, s.action, s.quantity, s.remarks
    FROM stock_transactions s
    JOIN inventory i ON s.item_id = i.item_id
    ORDER BY s.created_at DESC
    LIMIT 5
";
$recent_activities = mysqli_query($conn, $recent_activities_query);
if (!$recent_activities) {
    $recent_activities = [];
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Oriental Photographix Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: #f5f6fa; font-family: 'Poppins', sans-serif; }
        .navbar { background: #0b3d91; color: #fff; padding: 12px 20px; }
        .card { border-radius: 12px; box-shadow: 0 4px 12px rgba(0,0,0,0.06); }
        .stat-number { font-size: 28px; font-weight:700; color:#0b3d91; }
        .section-title { margin-top: 30px; margin-bottom:10px; font-weight:600; }
    </style>
</head>
<body>
<nav class="navbar d-flex justify-content-between">
    <div class="d-flex align-items-center">
        <img src="images/logo.png" alt="logo" style="height:36px; margin-right:12px;">
        <h5 class="mb-0 text-white">Oriental Photographix</h5>
    </div>
    <div>
        <a class="text-white me-3" href="dashboard_page.php">Dashboard</a>
        <a class="text-white me-3" href="inventory_system.php">Inventory</a>
        <a class="text-white me-3" href="reports_page.php">Reports</a>
        <a class="text-white" href="settings.php">Settings</a>
    </div>
</nav>

<div class="container my-4">
    <h3>Overview</h3>
    <div class="row g-3">
        <div class="col-md-3">
            <div class="card p-3">
                <small>Total Items</small>
                <div class="stat-number"><?= htmlspecialchars($total_items) ?></div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card p-3">
                <small>In Stock</small>
                <div class="stat-number"><?= htmlspecialchars($in_stock) ?></div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card p-3">
                <small>Low Stock</small>
                <div class="stat-number"><?= htmlspecialchars($low_stock) ?></div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card p-3">
                <small>Out of Stock</small>
                <div class="stat-number"><?= htmlspecialchars($out_stock) ?></div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card p-3 mt-3">
                <small>Total Orders</small>
                <div class="stat-number"><?= htmlspecialchars($total_orders) ?></div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card p-3 mt-3">
                <small>Pending Orders</small>
                <div class="stat-number"><?= htmlspecialchars($pending_orders) ?></div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card p-3 mt-3">
                <small>Approved Orders</small>
                <div class="stat-number"><?= htmlspecialchars($approved_orders) ?></div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card p-3 mt-3">
                <small>Unread Alerts</small>
                <div class="stat-number"><?= htmlspecialchars($unread_alerts) ?></div>
            </div>
        </div>
    </div>

    <h5 class="section-title">Recent Stock Activities</h5>
    <div class="table-responsive">
        <table class="table table-striped bg-white">
            <thead class="table-dark">
                <tr>
                    <th>Date</th>
                    <th>Item</th>
                    <th>Action</th>
                    <th>Qty</th>
                    <th>Remarks</th>
                </tr>
            </thead>
            <tbody>
                <?php
                if ($recent_activities && mysqli_num_rows($recent_activities) > 0) {
                    while ($r = mysqli_fetch_assoc($recent_activities)) {
                        echo '<tr>';
                        echo '<td>'.htmlspecialchars($r['created_at']).'</td>';
                        echo '<td>'.htmlspecialchars($r['item_name']).'</td>';
                        echo '<td>'.htmlspecialchars($r['action']).'</td>';
                        echo '<td>'.htmlspecialchars($r['quantity']).'</td>';
                        echo '<td>'.htmlspecialchars($r['remarks']).'</td>';
                        echo '</tr>';
                    }
                } else {
                    echo '<tr><td colspan="5" class="text-center">No recent activities found</td></tr>';
                }
                ?>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
