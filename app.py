from flask import Flask, render_template, request, redirect, url_for
import mysql.connector

app = Flask(__name__)

# Database connection helper
def get_db_connection():
    return mysql.connector.connect(
        host='localhost',
        user='root',
        password='brah',
        database='library'
    )

# Home page
@app.route('/')
def home():
    return render_template('index.html')

# Display all books
@app.route('/books')
def display_books():
    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("SELECT * FROM books")
    books = cursor.fetchall()

    connection.close()
    return render_template('books.html', books=books)

# Display all borrowers
@app.route('/borrowers')
def display_borrowers():
    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("SELECT * FROM borrowers")
    borrowers = cursor.fetchall()

    connection.close()
    return render_template('borrowers.html', borrowers=borrowers)

# Display borrowed books (corrected to use database data)
@app.route('/borrowed_books')
def display_borrowed_books():
    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("SELECT * FROM borrowed_books")
    borrowed_books = cursor.fetchall()

    connection.close()
    return render_template('borrowed_books.html', borrowed_books=borrowed_books)

if __name__ == '__main__':
    app.run(debug=True)
