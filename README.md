# Online Real Estate Management System

A comprehensive full-stack web application for managing real estate properties, tenants, and bookings with role-based access control.

## Features

### User Roles
- **Admin**: Full system access to manage users and properties
- **Property Manager**: Manage property listings and bookings
- **Tenant/Customer**: Browse properties and make bookings

### Core Modules

#### Authentication
- Secure JWT-based authentication
- User registration and login
- Role-based access control

#### Admin Dashboard
- Manage property managers (add/edit/delete)
- View all tenants
- Manage all properties
- Approve/reject property listings
- View system statistics

#### Property Manager Dashboard
- Add property listings with image upload
- Edit/delete own listings
- View and respond to customer inquiries
- Manage rented properties and bookings

#### Tenant Dashboard
- Browse all properties with advanced filters
- View detailed property information
- Send inquiries to property managers
- Request to book properties
- Maintain personal profile

#### Property Listings
- Searchable property database
- Advanced filtering (location, price, type, etc.)
- Property detail pages with image galleries
- Responsive property cards

#### Profile Management
- All users can update personal information
- Profile picture upload
- Contact information management

## Technology Stack

### Backend
- **Node.js** with Express.js
- **MySQL** database with Sequelize ORM
- **JWT** for authentication
- **Multer** for file uploads
- **Joi** for request validation

### Frontend
- **React** with functional components and hooks
- **React Router** for navigation
- **Axios** for API communication
- **Vite** for fast development and build
- **Responsive CSS** with mobile-first design

## Project Structure

```
real-estate-management-system/
├── backend/           # Node.js Express server
├── frontend/          # React frontend application
├── database.sql       # Database schema and sample data
├── API_DOCUMENTATION.md # Comprehensive API documentation
└── SETUP_GUIDE.md     # Detailed installation guide
```

## Quick Start

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd real-estate-management-system
   ```

2. **Set up the backend**
   ```bash
   cd backend
   npm install
   # Configure .env file
   # Set up MySQL database
   npm run dev
   ```

3. **Set up the frontend**
   ```bash
   cd frontend
   npm install
   npm run dev
   ```

4. **Access the application**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:5000

## Default Users

| Role | Email | Password |
|------|-------|----------|
| Admin | admin@example.com | admin123 |
| Property Manager | john@example.com | admin123 |
| Tenant | alice@example.com | admin123 |

## Documentation

- [Setup Guide](SETUP_GUIDE.md) - Complete installation and configuration instructions
- [API Documentation](API_DOCUMENTATION.md) - Detailed API endpoints and usage

## Security Features

- Password hashing with bcrypt
- JWT token authentication
- Input validation and sanitization
- Role-based access control
- Secure file uploads
- SQL injection prevention through Sequelize ORM

## Responsive Design

The application is fully responsive and works on:
- Desktop computers
- Tablets
- Mobile devices

## Dark/Light Mode

The application includes both dark and light themes that can be toggled based on user preference or system settings.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Support

For support, please open an issue on the GitHub repository or contact the development team.