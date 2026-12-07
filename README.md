# Hotel Room Reservation and Housekeeping System

A simple Hotel Room Reservation and Housekeeping System for a 3rd semester project.
Built with HTML, CSS and JavaScript. No framework, no server needed.
Data resets when the page is reloaded.

## Features

- Dashboard with total rooms, available rooms, occupied rooms and housekeeping pending
- Search and filter rooms by type and availability
- Add a room and add a guest
- Create a reservation, with check-in, check-out and cancel
- Check room availability for a date range
- Housekeeping board: cleaning tasks, mark a room clean and available
- Use case diagram with Receptionist, Housekeeping and Manager

## Business rules

- No overlapping reservations for the same room
- Check-in only for a confirmed reservation on or after the check-in date
- A room becomes Ready / Available only after housekeeping is completed
- A reservation is active only when the room, guest and dates are valid

## How to run

1. Download or clone this repository.
2. Open `index.html` in any browser. That is all, no installation needed.
3. Try searching for "Deluxe", adding a room, or creating a reservation for Room 101.

## Project structure

```
hotel-room-reservation-and-housekeeping-system/
  index.html              - The whole website in one file: HTML, CSS and JavaScript
  README.md               - This file
  schema.sql              - MySQL schema for room_types, rooms, guests, bookings, housekeeping_tasks
  hotel-api.postman_collection.json - Postman collection for all REST APIs (base URL http://localhost:8080)
```

This is kept as one file on purpose, so it is easy to explain and
to run for a 3rd semester project. Open `index.html` and everything works.

## Sample data

The app starts with 12 sample rooms, 6 sample guests, 5 active reservations
and housekeeping tasks. Reloading the page returns to the sample data.

## Tech used

- HTML
- CSS
- JavaScript (plain, no library)

## Screenshots

Add your screenshots here before submitting:

1. Dashboard
2. Rooms search ("Deluxe")
3. Add room form
4. Add guest form
5. Create reservation
6. Check-out / housekeeping task
7. Guests list
8. Use case diagram (from your project PDF)
