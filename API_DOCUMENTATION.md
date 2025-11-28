# Real Estate Management System - API Documentation

## Authentication

### Register User
**POST** `/api/auth/register`

Registers a new user in the system.

**Request Body:**
```json
{
  "name": "string",
  "email": "string",
  "password": "string",
  "role": "property_manager|tenant",
  "mobile": "string (optional)",
  "address": "string (optional)"
}
```

**Response:**
```json
{
  "message": "User registered successfully",
  "token": "jwt_token",
  "user": {
    "id": "integer",
    "name": "string",
    "email": "string",
    "role": "string",
    "mobile": "string",
    "address": "string"
  }
}
```

### Login User
**POST** `/api/auth/login`

Authenticates a user and returns a JWT token.

**Request Body:**
```json
{
  "email": "string",
  "password": "string"
}
```

**Response:**
```json
{
  "message": "Login successful",
  "token": "jwt_token",
  "user": {
    "id": "integer",
    "name": "string",
    "email": "string",
    "role": "string",
    "mobile": "string",
    "address": "string",
    "photo": "string"
  }
}
```

## Admin Routes

All admin routes require authentication with role `admin`.

### Get Property Managers
**GET** `/api/admin/managers`

Retrieves all property managers.

**Response:**
```json
[
  {
    "id": "integer",
    "name": "string",
    "email": "string",
    "mobile": "string",
    "address": "string",
    "created_at": "timestamp",
    "updated_at": "timestamp"
  }
]
```

### Add Property Manager
**POST** `/api/admin/managers`

Creates a new property manager.

**Request Body:**
```json
{
  "name": "string",
  "email": "string",
  "mobile": "string (optional)",
  "address": "string (optional)"
}
```

**Response:**
```json
{
  "message": "Property manager created successfully",
  "manager": {
    "id": "integer",
    "name": "string",
    "email": "string",
    "mobile": "string",
    "address": "string"
  }
}
```

### Update Property Manager
**PUT** `/api/admin/managers/:id`

Updates an existing property manager.

**Request Body:**
```json
{
  "name": "string",
  "email": "string",
  "mobile": "string (optional)",
  "address": "string (optional)"
}
```

**Response:**
```json
{
  "message": "Property manager updated successfully",
  "manager": {
    "id": "integer",
    "name": "string",
    "email": "string",
    "mobile": "string",
    "address": "string"
  }
}
```

### Delete Property Manager
**DELETE** `/api/admin/managers/:id`

Deletes a property manager.

**Response:**
```json
{
  "message": "Property manager deleted successfully"
}
```

### Get Tenants
**GET** `/api/admin/tenants`

Retrieves all tenants.

**Response:**
```json
[
  {
    "id": "integer",
    "name": "string",
    "email": "string",
    "mobile": "string",
    "address": "string",
    "created_at": "timestamp",
    "updated_at": "timestamp"
  }
]
```

### Get All Properties
**GET** `/api/admin/properties`

Retrieves all properties.

**Response:**
```json
[
  {
    "id": "integer",
    "title": "string",
    "description": "string",
    "location": "string",
    "price": "decimal",
    "type": "string",
    "bedrooms": "integer",
    "bathrooms": "integer",
    "area": "string",
    "furnished": "boolean",
    "approved": "boolean",
    "images": "json",
    "managerId": "integer",
    "created_at": "timestamp",
    "updated_at": "timestamp",
    "manager": {
      "id": "integer",
      "name": "string",
      "email": "string"
    }
  }
]
```

### Update Property Status
**PUT** `/api/admin/properties/:id/status`

Approves or rejects a property listing.

**Request Body:**
```json
{
  "approved": "boolean"
}
```

**Response:**
```json
{
  "message": "Property approved/rejected successfully",
  "property": {
    // property object
  }
}
```

### Get Dashboard Statistics
**GET** `/api/admin/dashboard/stats`

Retrieves dashboard statistics.

**Response:**
```json
{
  "totalManagers": "integer",
  "totalTenants": "integer",
  "totalProperties": "integer",
  "approvedProperties": "integer"
}
```

## Property Manager Routes

All property manager routes require authentication with role `property_manager`.

### Get My Properties
**GET** `/api/manager/properties`

Retrieves all properties owned by the authenticated manager.

**Response:**
```json
[
  {
    "id": "integer",
    "title": "string",
    "description": "string",
    "location": "string",
    "price": "decimal",
    "type": "string",
    "bedrooms": "integer",
    "bathrooms": "integer",
    "area": "string",
    "furnished": "boolean",
    "approved": "boolean",
    "images": "json",
    "managerId": "integer",
    "created_at": "timestamp",
    "updated_at": "timestamp"
  }
]
```

### Add Property
**POST** `/api/manager/properties`

Creates a new property listing.

**Request Body (multipart/form-data):**
```
title: string
description: string
location: string
price: decimal
type: apartment|house|villa|commercial
bedrooms: integer
bathrooms: integer
area: string
furnished: boolean (optional)
images: file[] (up to 5 images)
```

**Response:**
```json
{
  "message": "Property listing created successfully",
  "property": {
    // property object
  }
}
```

### Update Property
**PUT** `/api/manager/properties/:id`

Updates an existing property listing.

**Request Body (multipart/form-data):**
```
title: string
description: string
location: string
price: decimal
type: apartment|house|villa|commercial
bedrooms: integer
bathrooms: integer
area: string
furnished: boolean (optional)
images: file[] (up to 5 images, optional)
```

**Response:**
```json
{
  "message": "Property listing updated successfully",
  "property": {
    // property object
  }
}
```

### Delete Property
**DELETE** `/api/manager/properties/:id`

Deletes a property listing.

**Response:**
```json
{
  "message": "Property listing deleted successfully"
}
```

### Get Inquiries
**GET** `/api/manager/inquiries`

Retrieves all inquiries for properties owned by the authenticated manager.

**Response:**
```json
[
  {
    "id": "integer",
    "propertyId": "integer",
    "tenantId": "integer",
    "message": "string",
    "status": "pending|responded|closed",
    "response": "string",
    "created_at": "timestamp",
    "updated_at": "timestamp",
    "property": {
      // property object
    }
  }
]
```

### Respond to Inquiry
**PUT** `/api/manager/inquiries/:id/respond`

Responds to an inquiry.

**Request Body:**
```json
{
  "response": "string"
}
```

**Response:**
```json
{
  "message": "Inquiry responded successfully",
  "inquiry": {
    // inquiry object
  }
}
```

### Get Bookings
**GET** `/api/manager/bookings`

Retrieves all bookings for properties owned by the authenticated manager.

**Response:**
```json
[
  {
    "id": "integer",
    "propertyId": "integer",
    "tenantId": "integer",
    "startDate": "date",
    "endDate": "date",
    "status": "requested|approved|rejected|completed",
    "totalPrice": "decimal",
    "created_at": "timestamp",
    "updated_at": "timestamp",
    "property": {
      // property object
    }
  }
]
```

### Update Booking Status
**PUT** `/api/manager/bookings/:id/status`

Approves or rejects a booking request.

**Request Body:**
```json
{
  "status": "approved|rejected|completed"
}
```

**Response:**
```json
{
  "message": "Booking approved/rejected/completed successfully",
  "booking": {
    // booking object
  }
}
```

## Tenant Routes

All tenant routes require authentication with role `tenant`.

### Get Properties
**GET** `/api/tenant/properties`

Retrieves properties with optional filtering.

**Query Parameters:**
- `location`: string
- `type`: apartment|house|villa|commercial
- `minPrice`: decimal
- `maxPrice`: decimal
- `bedrooms`: integer
- `furnished`: boolean

**Response:**
```json
[
  {
    "id": "integer",
    "title": "string",
    "description": "string",
    "location": "string",
    "price": "decimal",
    "type": "string",
    "bedrooms": "integer",
    "bathrooms": "integer",
    "area": "string",
    "furnished": "boolean",
    "approved": "boolean",
    "images": "json",
    "managerId": "integer",
    "created_at": "timestamp",
    "updated_at": "timestamp"
  }
]
```

### Get Property Details
**GET** `/api/tenant/properties/:id`

Retrieves details for a specific property.

**Response:**
```json
{
  "id": "integer",
  "title": "string",
  "description": "string",
  "location": "string",
  "price": "decimal",
  "type": "string",
  "bedrooms": "integer",
  "bathrooms": "integer",
  "area": "string",
  "furnished": "boolean",
  "approved": "boolean",
  "images": "json",
  "managerId": "integer",
  "created_at": "timestamp",
  "updated_at": "timestamp"
}
```

### Send Inquiry
**POST** `/api/tenant/inquiries`

Sends an inquiry about a property.

**Request Body:**
```json
{
  "propertyId": "integer",
  "message": "string"
}
```

**Response:**
```json
{
  "message": "Inquiry sent successfully",
  "inquiry": {
    "id": "integer",
    "propertyId": "integer",
    "tenantId": "integer",
    "message": "string",
    "status": "pending",
    "created_at": "timestamp",
    "updated_at": "timestamp"
  }
}
```

### Book Property
**POST** `/api/tenant/bookings`

Requests to book a property.

**Request Body:**
```json
{
  "propertyId": "integer",
  "startDate": "date",
  "endDate": "date"
}
```

**Response:**
```json
{
  "message": "Booking request sent successfully",
  "booking": {
    "id": "integer",
    "propertyId": "integer",
    "tenantId": "integer",
    "startDate": "date",
    "endDate": "date",
    "status": "requested",
    "totalPrice": "decimal",
    "created_at": "timestamp",
    "updated_at": "timestamp"
  }
}
```

### Get My Inquiries
**GET** `/api/tenant/inquiries`

Retrieves all inquiries made by the authenticated tenant.

**Response:**
```json
[
  {
    "id": "integer",
    "propertyId": "integer",
    "tenantId": "integer",
    "message": "string",
    "status": "pending|responded|closed",
    "response": "string",
    "created_at": "timestamp",
    "updated_at": "timestamp",
    "property": {
      // property object
    }
  }
]
```

### Get My Bookings
**GET** `/api/tenant/bookings`

Retrieves all bookings made by the authenticated tenant.

**Response:**
```json
[
  {
    "id": "integer",
    "propertyId": "integer",
    "tenantId": "integer",
    "startDate": "date",
    "endDate": "date",
    "status": "requested|approved|rejected|completed",
    "totalPrice": "decimal",
    "created_at": "timestamp",
    "updated_at": "timestamp",
    "property": {
      // property object
    }
  }
]
```

### Update Profile
**PUT** `/api/tenant/profile`

Updates the authenticated tenant's profile.

**Request Body:**
```json
{
  "name": "string (optional)",
  "email": "string (optional)",
  "mobile": "string (optional)",
  "address": "string (optional)"
}
```

**Response:**
```json
{
  "message": "Profile updated successfully",
  "user": {
    "id": "integer",
    "name": "string",
    "email": "string",
    "mobile": "string",
    "address": "string"
  }
}
```