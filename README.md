## Project introduction
This is a school project with a purpose to learn and practice basic vanilla JavaScript before we learn React.
Since I needed an easy way to remember what seeds to plant and when, I decided to make a small project that does that, and thus the plant planting planner was born!

You can add a plant by filling in the form, it'll show up in the table below. Clicking on an entry in the table will open a modal with planting advice and how many months are left, if any, before you should plant your seeds.
You can also delete a plant (no confirmation, be careful!) and edit an entry by using the respective buttons.
The search function is a live, case-insensitive substring search, you can search based on plant names.

## Getting started
### Requirements
* Node.js >= 22
### Installing project and starting server
1. Clone the repo:
```bash
git clone https://github.com/Sebaelo/plant-planting-planner.git
cd plant-planting-planner
```
2. Install dependencies:
```bash
npm i
```
3. Start the app:
```bash
npm run dev
```
This will also create the database automatically.
## Usage
Open `http://localhost:3000` in your browser if it doesn't automatically open.
### Sample data (optional)
The table starts empty. To add test data without filling in the form, you can either:
* Open `server/db/db.sql` and run its `INSERT INTO plants` statement once in your database client, then refresh the page.
* If you want permanent data, open `server/db/db.js` and remove the `--` comments from the `INSERT INTO plants` statements and restart the server.
### Connecting to the database (optional)
The database file is `server/db/plant-planner.db`, which is created on the first server start.
* VSCode: SQLite3 Editor or preferred extension
* DBeaver: Create new SQLite connection to `full/path/to/project/server/db/plant-planner.db`
* CLI: `sqlite3 server/db/plant-planner.db`
## API documentation
### Get all categories
**Endpoint**:
`GET /api/categories`

Returns all category names.
Success status code: `200 OK`
### Get all plants
**Endpoint**:
`GET /api/plants`

Returns all plants, including their category names.
Success status code: `200 OK`
### Create a new plant entry
**Endpoint**:
`POST /api/plants`

**Headers**:
`Content-Type: application/json`

**Body**:
```jsonc
{
  "plantName": string,         // Required
  "amountToPlant": int,        // Required and greater than 0
  "monthToPlant": int,         // Required and between 1-12
  "plantingAdvice": string,    // Required
  "plantCategory": int         // Required, id of an existing category
}
```
Returns an object with the newly added entry, including the category name. Response body uses snake_case instead of camelCase field names.
Success status code: `201 Created`
### Update an existing plant entry
**Endpoint**:
`PUT /api/plants/{id}`

**Headers**:
`Content-Type: application/json`

**Body**:
```jsonc
{
  "plantName": string,         // Required
  "amountToPlant": int,        // Required and greater than 0
  "monthToPlant": int,         // Required and between 1-12
  "plantingAdvice": string,    // Required
  "plantCategory": int         // Required, id of an existing category
}
```
Returns an object with the updated entry, including the category name. Response body uses snake_case instead of camelCase field names.
Success status code: `200 OK`
### Delete a plant
**Endpoint**:
`DELETE /api/plants/{id}`

Success status code: `204 No Content`
### Search for a plant
**Endpoint**:
`GET /api/plants/search?q={query}`

Search matches based on plant name and is case-insensitive.  
Success status code: `200 OK`
## Project structure
```
├── client
│   ├── assets
│   │   └── icons
│   │       ├── delete.svg
│   │       ├── edit.svg
│   │       └── search.png
│   ├── js
│   │   ├── api.js
│   │   ├── form.js
│   │   ├── main.js
│   │   ├── modals.js
│   │   ├── plants.js
│   │   ├── table.js
│   │   └── utils.js
│   ├── index.html
│   └── style.css
├── server
│   ├── controllers
│   │   ├── categoryControllers.js
│   │   └── plantControllers.js
│   ├── db
│   │   ├── db.js
│   │   ├── db.sql
│   │   └── plant-planner.db
│   ├── models
│   │   └── plantModels.js
│   ├── routes
│   │   ├── categoryRoutes.js
│   │   └── plantRoutes.js
│   └── server.js
├── jsconfig.json
├── package.json
├── package-lock.json
├── README.md
└── requests.sh
```
