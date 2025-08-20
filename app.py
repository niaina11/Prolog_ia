from flask import Flask, render_template, request
from pyswip import Prolog

app = Flask(__name__)

prolog = Prolog()
prolog.consult("enquete.pl")

@app.route('/', methods=['GET', 'POST'])
def index():
    result = None
    suspect = None
    crime = None

    if request.method == 'POST':
        suspect = request.form.get('suspect')
        crime = request.form.get('crime')

        if suspect and crime:
            # Construire la requête Prolog.
            query = f"is_guilty({suspect.lower()}, {crime.lower()})"
            
            # Exécuter la requête et vérifier si elle réussit.
            is_guilty_result = list(prolog.query(query))

            if is_guilty_result:
                result = f"Le suspect {suspect} est coupable de {crime}."
            else:
                result = f"Le suspect {suspect} n'est pas coupable de {crime}."

    suspects = [s['S'] for s in prolog.query("suspect(S)")]
    crimes = [c['C'] for c in prolog.query("crime_type(C)")]

    return render_template('index.html', suspects=suspects, crimes=crimes, result=result)

if __name__ == '__main__':
    app.run(debug=True)