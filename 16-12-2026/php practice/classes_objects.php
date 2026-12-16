<?php
class Employee
{
    public $name;
    public $employeeId;
    public $department;
    public function __construct(
        $name,
        $employeeId,
        $department
    ) {
        $this->name = $name;
        $this->employeeId = $employeeId;
        $this->department = $department;
    }
    public function displayDetails()
    {
        return $this->name . " - " .
               $this->employeeId . " - " .
               $this->department;
    }
}
$employee = new Employee(
    "Ravi",
    101,
    "Technology"
);
echo $employee->displayDetails();
?>
