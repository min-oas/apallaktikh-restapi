Todo API (Rails 8 + JWT + TDD)
Αυτή η εφαρμογή είναι ένα RESTful API για τη διαχείριση λιστών εργασιών (Todos) και των αντικειμένων τους (Items). Έχει κατασκευαστεί με Ruby on Rails και χρησιμοποιεί JWT (JSON Web Tokens) για την αυθεντικοποίηση των χρηστών.

Τεχνολογίες & Χαρακτηριστικά
    Framework: Ruby on Rails (API Mode).

    Database: SQLite (Development/Test).

    Authentication: JWT (JSON Web Tokens) με custom Services.

    Testing: TDD προσέγγιση με RSpec, FactoryBot και Faker.

    Security: Password hashing με την βιβλιοθήκη bcrypt.

    Documentation: OpenAPI 3.0 (Swagger).

Εγκατάσταση & Ρύθμιση
1. Κλωνοποίηση/Λήψη του project:
        cd todo_api

2. Εγκατάσταση των Gems:
        bundle install
3. Προετοιμασία της Βάσης Δεδομένων:
        rails db:create
        rails db:migrate
Εκτέλεση των Tests (TDD)
Η εφαρμογή αναπτύχθηκε με τη μέθοδο Test-Driven Development. Όλα τα endpoints καλύπτονται από Request και Model Specs.

Για να τρέξετε τα tests:
        bundle exec rspec
Αναμενόμενο αποτέλεσμα: 39 examples, 0 failures.

Δεδομένα Δοκιμών (Factories)
    Για τη δημιουργία δοκιμαστικών δεδομένων χρησιμοποιείται το FactoryBot σε συνδυασμό με το Faker. Αυτό επιτρέπει τη δημιουργία ρεαλιστικών αντικειμένων για τις ανάγκες των tests χωρίς χειροκίνητη εισαγωγή στη βάση.

        User Factory: Δημιουργεί χρήστες με τυχαία ονόματα, μοναδικά emails και κρυπτογραφημένους κωδικούς.

        Todo Factory: Παράγει λίστες εργασιών που συνδέονται αυτόματα με έναν χρήστη.

        Item Factory: Δημιουργεί αντικείμενα εντός των λιστών με τυχαία ονόματα.

Οδηγίες Χρήσης (Live Testing)
1. Εκκίνηση του Server
        rails s
2. Δοκιμή με HTTPie
Για τη δοκιμή των endpoints προτείνεται το εργαλείο HTTPie.

    Signup (Εγγραφή):
        http POST :3000/signup name="User Name" email="user@example.com" password="password123" password_confirmation="password123"

Αντιγράψτε το auth_token από την απάντηση.

    Login (Σύνδεση):
        http POST :3000/auth/login email="user@example.com" password="password123"

    Create Todo (Δημιουργία Λίστας):
        http POST :3000/todos Authorization:"<YOUR_TOKEN>" title="My List"

    List Todos (Προβολή Λιστών):
        http GET :3000/todos Authorization:"<YOUR_TOKEN>"

Documentation (Swagger)
Το API συνοδεύεται από ένα αρχείο τεκμηρίωσης swagger.yaml.
Μπορείτε να δείτε το διαδραστικό εγχειρίδιο ανοίγοντας το αρχείο swagger.yaml και αντιγράφοντας το περιεχόμενο του στο editor.swagger.io

Δομή Φακέλων - Σημαντικά αρχεία:
    app/models/: Ορισμός User, Todo, Item και Validations.

    app/controllers/: Logic για τα Endpoints και Exception Handling.

    app/auth/: Services για AuthenticateUser και AuthorizeApiRequest.

    app/lib/: Custom κλάση JsonWebToken και μηνύματα σφαλμάτων.
