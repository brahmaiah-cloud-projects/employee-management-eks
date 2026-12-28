const API_URL = "/api/employees";

// null = Add mode; an employee ID = Edit mode
let editingEmployeeId = null;


// =====================================
// GET - Display Employees
// =====================================

async function loadEmployees() {

    try {
        const response = await fetch(API_URL);

        if (!response.ok) {
            throw new Error("Failed to fetch employees");
        }

        const employees = await response.json();
        const table = document.getElementById("employeeTable");

        table.innerHTML = "";

        employees.forEach(employee => {

            const row = document.createElement("tr");

            // Display employee data safely as text
            for (const value of [
                employee.id,
                employee.name,
                employee.email,
                employee.department
            ]) {
                const cell = document.createElement("td");
                cell.textContent = value;
                row.appendChild(cell);
            }

            const actionsCell = document.createElement("td");

            // EDIT BUTTON
            const editButton = document.createElement("button");

            editButton.type = "button";
            editButton.textContent = "Edit";

            editButton.addEventListener("click", () => {
                editEmployee(employee);
            });

            actionsCell.appendChild(editButton);


            // DELETE BUTTON
            const deleteButton = document.createElement("button");

            deleteButton.type = "button";
            deleteButton.textContent = "Delete";

            deleteButton.addEventListener("click", () => {
                deleteEmployee(employee.id);
            });

            actionsCell.appendChild(deleteButton);

            row.appendChild(actionsCell);
            table.appendChild(row);
        });

    } catch (error) {
        console.error("Error loading employees:", error);
    }
}


// =====================================
// EDIT - Populate the Form
// =====================================

function editEmployee(employee) {

    editingEmployeeId = employee.id;

    document.getElementById("name").value =
        employee.name;

    document.getElementById("email").value =
        employee.email;

    document.getElementById("department").value =
        employee.department;

    document.querySelector(
        "#employeeForm button[type='submit']"
    ).textContent = "Update Employee";

    document.getElementById("name").focus();
}


// =====================================
// POST / PUT - Submit Employee Form
// =====================================

async function saveEmployee(event) {

    event.preventDefault();

    const name = document.getElementById("name").value.trim();
    const email = document.getElementById("email").value.trim();
    const department = document.getElementById("department").value.trim();

    if (!name || !email || !department) {
        alert("All employee fields are required.");
        return;
    }

    const employee = {
        name: name,
        email: email,
        department: department
    };

    const isEditing = editingEmployeeId !== null;

    const url = isEditing
        ? `${API_URL}/${editingEmployeeId}`
        : API_URL;

    const method = isEditing ? "PUT" : "POST";

    try {

        const response = await fetch(url, {
            method: method,

            headers: {
                "Content-Type": "application/json"
            },

            body: JSON.stringify(employee)
        });

        if (!response.ok) {
            const errorData = await response.json().catch(() => ({}));

            throw new Error(
                errorData.error || `Request failed: ${response.status}`
            );
        }

        alert(
            isEditing
                ? "Employee updated successfully!"
                : "Employee added successfully!"
        );

        document.getElementById("employeeForm").reset();

        editingEmployeeId = null;

        document.querySelector(
            "#employeeForm button[type='submit']"
        ).textContent = "Add Employee";

        await loadEmployees();

    } catch (error) {

        console.error("Error saving employee:", error);
        alert(error.message);
    }
}


// =====================================
// DELETE - Remove Employee
// =====================================

async function deleteEmployee(id) {

    // Ask the user before deleting
    const confirmed = confirm(
        `Are you sure you want to delete employee ID ${id}?`
    );

    if (!confirmed) {
        return;
    }

    try {

        // Send DELETE request to Flask
        const response = await fetch(`${API_URL}/${id}`, {
            method: "DELETE"
        });

        if (!response.ok) {

            const errorData = await response.json().catch(() => ({}));

            throw new Error(
                errorData.error || `Delete failed: ${response.status}`
            );
        }

        // If the deleted employee was being edited,
        // reset the form to Add mode
        if (editingEmployeeId === id) {

            document.getElementById("employeeForm").reset();

            editingEmployeeId = null;

            document.querySelector(
                "#employeeForm button[type='submit']"
            ).textContent = "Add Employee";
        }

        alert("Employee deleted successfully!");

        // Refresh the employee table
        await loadEmployees();

    } catch (error) {

        console.error("Error deleting employee:", error);

        alert(error.message);
    }
}


// =====================================
// Initialize Application
// =====================================

document.addEventListener("DOMContentLoaded", () => {

    document.getElementById("employeeForm")
        .addEventListener("submit", saveEmployee);

    loadEmployees();
});
