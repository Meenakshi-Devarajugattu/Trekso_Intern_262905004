<?php
$employees = [
    [
        "name" => "Ravi",
        "employee_id" => 101
    ],
    [
        "name" => "Meena",
        "employee_id" => 102
    ],
    [
        "name" => "Kiran",
        "employee_id" => 103
    ]
];
foreach ($employees as $employee) {
    echo $employee["name"] . "<br>";
}
?>
