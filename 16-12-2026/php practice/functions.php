<?php
function displayEmployee($name, $employeeId)
{
    return "Employee: " . $name .
           " | ID: " . $employeeId;
}
echo displayEmployee("Ravi", 101);
?>
