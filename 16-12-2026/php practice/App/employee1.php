<?php
use App\Models\Employee;
require_once __DIR__.'\Models\employee.php';
$employee = new Employee();
echo $employee->getEmployeeName();
?>
 