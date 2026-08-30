# Authentication API Documentation

JWT-based authentication for the Arjun backend API.

## Base URL

```
http://localhost:8080/api
```

---

## Endpoints

### POST `/auth/register`

Create a new user account.

**Request:**
```json
{
  "email": "user@example.com",
  "password": "your-password",
  "display_name": "John Doe"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Registration successful",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "display_name": "John Doe",
    "created_at": "2025-12-25T10:00:00Z"
  }
}
```

**Errors:**
- `422` - Invalid email format or password too short (min 6 chars)
- `400` - Email already registered

---

### POST `/auth/login`

Login and get a JWT token.

**Request:**
```json
{
  "email": "user@example.com",
  "password": "your-password"
}
```

**Response (success):**
```json
{
  "success": true,
  "message": "Login successful",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "token_type": "bearer",
  "expires_in": 86400,
  "user": {
    "id": 1,
    "email": "user@example.com",
    "display_name": "John Doe"
  }
}
```

**Response (failure):**
```json
{
  "success": false,
  "message": "Invalid email or password"
}
```

---

### GET `/auth/me`

Get current authenticated user info. **Requires Bearer token.**

**Headers:**
```
Authorization: Bearer <your-jwt-token>
```

**Response:**
```json
{
  "user": {
    "id": 1,
    "email": "user@example.com",
    "display_name": "John Doe",
    "created_at": "2025-12-25T10:00:00Z",
    "is_active": true
  }
}
```

---

## Using the Token

After login, include the token in all protected API requests:

```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

---

## Example: Complete Auth Flow

```bash
# 1. Register
curl -X POST 'http://localhost:8080/api/auth/register' \
  -H 'Content-Type: application/json' \
  -d '{
    "email": "test@example.com",
    "password": "password123",
    "display_name": "Test User"
  }'

# 2. Login (get token)
curl -X POST 'http://localhost:8080/api/auth/login' \
  -H 'Content-Type: application/json' \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }'

# 3. Use token for protected endpoints
TOKEN="your-jwt-token-here"
curl 'http://localhost:8080/api/auth/me' \
  -H "Authorization: Bearer $TOKEN"
```

---

## JWT Token Details

| Field | Description |
|-------|-------------|
| `sub` | User ID |
| `email` | User's email |
| `iat` | Issued at timestamp |
| `exp` | Expiry timestamp |

Token expiry is configurable via `JWT_EXPIRY_HOURS` (default: 24 hours).

---

## Environment Variables

Add to `.env.local`:

```
JWT_SECRET=your-secret-key-here-min-32-chars
JWT_EXPIRY_HOURS=24
```

Generate a secure JWT_SECRET:
```bash
python -c "import secrets; print(secrets.token_hex(32))"
```

---

## Error Responses

| Status | Description |
|--------|-------------|
| `401` | Missing or invalid token |
| `422` | Validation error |
| `500` | Server error |

```json
{
  "detail": "Authentication required"
}
```
