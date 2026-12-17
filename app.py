from flask import Flask, render_template

app = Flask(__name__)
app.secret_key = "parking_secret_key_2024"

from modules.auth import auth_bp
from modules.admin import admin_bp
from modules.customer import customer_bp

app.register_blueprint(auth_bp)
app.register_blueprint(admin_bp)
app.register_blueprint(customer_bp)

@app.route('/')
def home():
    return render_template("index.html")

if __name__ == "__main__":
    app.run(debug=True)