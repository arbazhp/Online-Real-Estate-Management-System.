# Real Estate Management System - Setup Guide

## Prerequisites

Before you begin, ensure you have the following installed on your system:
- Node.js (version 14 or higher)
- npm (comes with Node.js)
- MySQL (version 5.7 or higher)
- Git (optional, for version control)

## Project Structure

```
real-estate-management-system/
├── backend/
│   ├── config/
│   ├── controllers/
│   ├── middleware/
│   ├── models/
│   ├── routes/
│   ├── utils/
│   ├── scripts/
│   ├── uploads/
│   ├── .env
│   ├── package.json
│   └── server.js
├── frontend/
│   ├── public/
│   ├── src/
│   │   ├── assets/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── utils/
│   │   ├── App.jsx
│   │   ├── main.jsx
│   │   └── ...
│   ├── index.html
│   ├── package.json
│   └── vite.config.js
├── database.sql
├── API_DOCUMENTATION.md
└── SETUP_GUIDE.md
```

## Backend Setup

### 1. Navigate to the Backend Directory

```bash
cd backend
```

### 2. Install Dependencies

```bash
npm install
```

### 3. Configure Environment Variables

Create a `.env` file in the backend directory with the following content:

```env
DB_HOST=localhost
DB_USER=your_mysql_username
DB_PASSWORD=your_mysql_password
DB_NAME=real_estate_db
JWT_SECRET=your_jwt_secret_key
PORT=5000
```

Replace the values with your actual MySQL credentials and a strong JWT secret.

### 4. Set Up the Database

#### Option 1: Using the provided SQL file

1. Create a MySQL database named `real_estate_db`:
   ```sql
   CREATE DATABASE real_estate_db;
   ```

2. Import the database schema:
   ```bash
   mysql -u your_username -p real_estate_db < ../database.sql
   ```

#### Option 2: Using Sequelize CLI (if installed)

1. Run the database initialization script:
   ```bash
   node scripts/init-db.js
   ```

### 5. Create Uploads Directory

Create a directory for storing uploaded images:

```bash
mkdir uploads
```

### 6. Start the Backend Server

For development:
```bash
npm run dev
```

For production:
```bash
npm start
```

The backend server will start on port 5000 (or the port specified in your .env file).

## Frontend Setup

### 1. Navigate to the Frontend Directory

```bash
cd frontend
```

### 2. Install Dependencies

```bash
npm install
```

### 3. Start the Development Server

```bash
npm run dev
```

The frontend development server will start on port 3000.

### 4. Build for Production

To create a production build:

```bash
npm run build
```

To preview the production build locally:

```bash
npm run preview
```

## Default User Credentials

The database comes with pre-configured users for testing:

### Admin
- Email: admin@example.com
- Password: admin123

### Property Managers
- Email: john@example.com
- Password: admin123

- Email: jane@example.com
- Password: admin123

### Tenants
- Email: alice@example.com
- Password: admin123

- Email: bob@example.com
- Password: admin123

## API Endpoints

The backend API is available at `http://localhost:5000/api/`. Refer to the [API Documentation](API_DOCUMENTATION.md) for detailed information about all endpoints.

## Project Features

### User Roles
1. **Admin** - Full system access
2. **Property Manager** - Manage properties and bookings
3. **Tenant** - Browse properties and make bookings

### Core Modules
1. **Authentication** - JWT-based authentication with registration and login
2. **Admin Dashboard** - Manage users and properties
3. **Property Manager Dashboard** - Manage property listings and bookings
4. **Tenant Dashboard** - Browse properties and manage bookings
5. **Property Listings** - Searchable property listings with filters
6. **Profile Management** - Update personal information
7. **Notifications** - System notifications
8. **Transactions** - Payment tracking (conceptual)

## Customization

### Changing the Port

To change the backend port, modify the `PORT` variable in the `.env` file.

To change the frontend port, modify the `vite.config.js` file:

```javascript
export default defineConfig({
  // ...
  server: {
    port: 3000, // Change this value
    // ...
  }
})
```

### Database Configuration

To use a different database, update the database configuration in `backend/config/database.js` and the corresponding environment variables in `.env`.

## Troubleshooting

### Common Issues

1. **Port already in use**: Change the port in the `.env` file or kill the process using that port.

2. **Database connection failed**: 
   - Verify your MySQL server is running
   - Check your database credentials in `.env`
   - Ensure the database exists

3. **JWT token issues**: 
   - Verify your JWT_SECRET in `.env`
   - Clear browser cookies/localStorage and re-login

4. **File upload issues**:
   - Ensure the `uploads` directory exists in the backend
   - Check file permissions on the uploads directory

### Getting Help

If you encounter issues not covered in this guide:
1. Check the console logs for error messages
2. Verify all prerequisites are installed and running
3. Ensure all environment variables are correctly set
4. Refer to the API documentation for endpoint details

## Deployment

### Backend Deployment

1. Set up a production database
2. Update environment variables for production
3. Run `npm start` or use a process manager like PM2
4. Set up a reverse proxy (nginx, Apache) if needed

### Frontend Deployment

1. Build the production version: `npm run build`
2. Deploy the `dist` folder to your web server
3. Configure your web server to serve the static files
4. Set up routing fallback to index.html for SPA functionality

## Security Considerations

1. **Environment Variables**: Never commit `.env` files to version control
2. **JWT Secrets**: Use strong, randomly generated secrets in production
3. **Database Security**: Use strong passwords and limit database permissions
4. **Input Validation**: All inputs are validated both client-side and server-side
5. **File Uploads**: Validate and sanitize uploaded files
6. **CORS**: Configure CORS appropriately for your domain

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Write tests if applicable
5. Commit your changes
6. Push to the branch
7. Create a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.