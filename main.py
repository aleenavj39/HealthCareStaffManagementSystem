from flask import Flask,render_template
from public import public
from admin import admin
from hospital import hospital
from doctor import doctor
from api import api
from nurse import nurse



app=Flask(__name__)
app.secret_key='alex'

@app.errorhandler(404)
def not_found(e):
  return render_template("404.html")

app.register_blueprint(public)
app.register_blueprint(admin,url_prefix='/admin')
app.register_blueprint(hospital,url_prefix='/hospital')
app.register_blueprint(doctor,url_prefix='/doctor')
app.register_blueprint(api,url_prefix='/api')
app.register_blueprint(nurse,_url_prefix='/nurse')
app.run(debug=True,port=5595,host="0.0.0.0")