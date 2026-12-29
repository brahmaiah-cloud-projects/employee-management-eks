import os

import mysql.connector

from flask import Flask, jsonify, request

app = Flask(__name__)

def get_db_connection():
    return mysql.connector.connect(
        host=os.environ["DB_HOST"],
        port=int(os.getenv("DB_PORT", "3306")),
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
        database=os.environ["DB_NAME"]

     )

@app.route("/health", methods=["GET"])
def health():
        return jsonify({
                    "status": "healthy",
                            "service": "employee-backend"
                                })

@app.route("/api/employees", methods=["GET"])
def get_employees():
    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)
    try:
       cursor.execute("SELECT id, name, email, department FROM employees")
       employees = cursor.fetchall()
       return jsonify(employees)
    finally:
      cursor.close()
      connection.close()

@app.route('/api/employees', methods=['POST'])
def create_employee():

    data = request.get_json(silent=True)

    if not isinstance(data, dict):
        return jsonify({"error": "A JSON object is required"}), 400

    name = data.get('name')
    email = data.get('email')
    department = data.get('department')

    if not all(
        isinstance(value, str) and value.strip()
        for value in (name, email, department)
    ):
        return jsonify({"error": "Name, email and department are required"}), 400

    connection = None
    cursor = None

    try:
        connection = get_db_connection()
        cursor = connection.cursor()

        query = """
            INSERT INTO employees (name, email, department)
            VALUES (%s, %s, %s)
        """

        cursor.execute(
            query,
            (name.strip(), email.strip(), department.strip())
        )

        connection.commit()

        return jsonify({
            "message": "Employee created successfully",
            "employee_id": cursor.lastrowid
        }), 201

    except mysql.connector.IntegrityError:
        return jsonify({"error": "Employee email already exists"}), 409

    except mysql.connector.Error:
        return jsonify({"error": "Database operation failed"}), 500

    finally:
        if cursor is not None:
            cursor.close()

        if connection is not None and connection.is_connected():
            connection.close()

@app.route('/api/employees/<int:employee_id>', methods=['PUT'])
def update_employee(employee_id):

    data = request.get_json(silent=True)

    if not isinstance(data, dict):
        return jsonify({"error": "A JSON object is required"}), 400

    name = data.get('name')
    email = data.get('email')
    department = data.get('department')

    if not all(
        isinstance(value, str) and value.strip()
        for value in (name, email, department)
    ):
        return jsonify({"error": "All employee fields are required"}), 400

    connection = None
    cursor = None

    try:
        connection = get_db_connection()
        cursor = connection.cursor()

        query = """
            UPDATE employees
            SET name = %s, email = %s, department = %s
            WHERE id = %s
        """

        cursor.execute(
            query,
            (name.strip(), email.strip(), department.strip(), employee_id)
        )

        if cursor.rowcount == 0:
            return jsonify({"error": "Employee not found or no changes made"}), 404

        connection.commit()

        return jsonify({
            "message": "Employee updated successfully"
        }), 200

    except mysql.connector.IntegrityError:
        return jsonify({"error": "Employee email already exists"}), 409

    except mysql.connector.Error:
        return jsonify({"error": "Database operation failed"}), 500

    finally:
        if cursor is not None:
            cursor.close()

        if connection is not None and connection.is_connected():
            connection.close()

@app.route('/api/employees/<int:employee_id>', methods=['DELETE'])
def delete_employee(employee_id):

    connection = None
    cursor = None

    try:
        connection = get_db_connection()
        cursor = connection.cursor()

        query = """
            DELETE FROM employees
            WHERE id = %s
        """

        cursor.execute(query, (employee_id,))

        if cursor.rowcount == 0:
            return jsonify({"error": "Employee not found"}), 404

        connection.commit()

        return jsonify({
            "message": "Employee deleted successfully"
        }), 200

    except mysql.connector.Error:
        return jsonify({"error": "Database operation failed"}), 500

    finally:
        if cursor is not None:
            cursor.close()

        if connection is not None and connection.is_connected():
            connection.close()


if __name__ == "__main__":
     app.run(host="0.0.0.0", port=5000)
