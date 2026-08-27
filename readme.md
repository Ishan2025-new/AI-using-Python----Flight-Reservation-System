# Flight Reservation System Using Gemini

A command-line flight reservation system built with Python and MySQL. It lets users manage flights, passengers, and reservations, and includes an optional Gemini-powered assistant that explains flight details in simple language.

## Features

- Add, view, search, update, and delete flights
- Add and view passenger records
- Reserve seats on available flights
- View and cancel reservations
- Automatically update available seat counts after booking or cancellation
- Ask Gemini to explain a selected flight to a customer

## Project Structure

```text
.
|-- app.py                  # Menu-driven command-line entry point
|-- flight_reservation.py   # Database operations and Gemini integration
|-- flight_db.sql           # MySQL database schema and sample flight data
|-- requirements.txt        # Python dependencies
```

## Requirements

- Python 3.10 or later
- MySQL Server
- A Gemini API key, only needed for the Gemini assistant option

Python packages:

```text
mysql-connector-python
python-dotenv
google-genai
```

## Setup

1. Create and activate a virtual environment.

```powershell
python -m venv chatbot
.\chatbot\Scripts\Activate.ps1
```

2. Install dependencies.

```powershell
pip install -r requirements.txt
```

3. Create the MySQL database.

Open MySQL and run the SQL in `flight_db.sql`.

```powershell
mysql -u root -p < flight_db.sql
```

If your MySQL client reports an error on plain text lines such as `5. Create Passenger Table`, remove those label lines and run the SQL again.

4. Configure the database connection.

The MySQL connection is currently defined in `flight_reservation.py`. Update the username, password, host, or database name if your local MySQL setup is different.

5. Add your Gemini API key.

Create or update `.env` in the project root:

```env
GOOGLE_API_KEY=your_api_key_here
```

The main reservation features work without this key, but option `11. Ask Gemini About Flight` requires it.

## Run the App

```powershell
python app.py
```

You will see a menu like this:

```text
1. Add Flight
2. View Flights
3. Search Flight
4. Update Flight
5. Delete Flight
6. Add Passenger
7. View Passengers
8. Reserve Flight
9. View Reservations
10. Cancel Reservation
11. Ask Gemini About Flight
0. Exit
```

Enter the number for the action you want to perform and follow the prompts.

## Database Tables

The application uses three main tables:

- `flights`: stores flight number, route, travel date, timings, price, and available seats
- `passengers`: stores passenger name, email, and phone number
- `reservations`: connects passengers to flights with seat and booking details

## Notes

- Keep `.env` private because it stores your API key.
- Do not commit virtual environment folders such as `chatbot/`.
- Reservation cancellation increases the available seat count for the related flight.
- The Gemini assistant does not create new flight data; it only explains flight details already stored in the database.
