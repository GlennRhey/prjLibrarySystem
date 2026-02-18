# Library Management System

A comprehensive library management system built with ASP.NET Web Forms and C#, designed to work with MySQL database.

## Features

- **Dashboard**: Overview with statistics and recent activity
- **Book Management**: Add, edit, delete, and search books
- **Member Management**: Manage library members with different membership types
- **Loan Management**: Handle book loans, returns, and renewals
- **Fine Management**: Calculate and manage overdue fines
- **Modern UI**: Responsive design using Bootstrap 5
- **Search & Filter**: Advanced search and filtering capabilities

## Technology Stack

- **Frontend**: ASP.NET Web Forms, Bootstrap 5, Font Awesome
- **Backend**: C# (.NET Framework 4.7.2)
- **Database**: MySQL 8.0+
- **IDE**: Visual Studio 2022

## Prerequisites

- Visual Studio 2022 with ASP.NET Web Forms development tools
- MySQL Server 8.0 or higher
- MySQL Connector/NET for .NET

## Setup Instructions

### 1. Database Setup

1. Install MySQL Server if not already installed
2. Open MySQL Command Line Client or MySQL Workbench
3. Run the database setup script:

```sql
source path/to/database_setup.sql
```

Or execute the SQL commands from `database_setup.sql` manually.

### 2. Configure Database Connection

1. Open `Web.config` in the project
2. Update the connection string in the `<connectionStrings>` section:

```xml
<add name="LibraryDB" 
     connectionString="Server=localhost;Database=library_system;Uid=your_username;Pwd=your_password;" 
     providerName="MySql.Data.MySqlClient" />
```

Replace:
- `your_username` with your MySQL username
- `your_password` with your MySQL password
- `localhost` if MySQL is on a different server

### 3. Install MySQL Connector

1. Right-click on the project in Solution Explorer
2. Select "Manage NuGet Packages"
3. Search for "MySql.Data" and install the latest version
4. Alternatively, install via Package Manager Console:

```powershell
Install-Package MySql.Data
```

### 4. Update Project References

Ensure the following references are included in your project:
- `MySql.Data`
- `System.Configuration`
- `System.Data`
- `System.Web`
- `System.Web.Extensions`

### 5. Build and Run

1. Open the solution in Visual Studio 2022
2. Build the solution (Ctrl+Shift+B)
3. Run the project (F5 or Debug > Start Debugging)

## Project Structure

```
prjLibrarySystem/
├── Models/
│   ├── Book.cs          # Book entity model
│   ├── Member.cs        # Member entity model
│   └── Loan.cs          # Loan entity model
├── Data/
│   └── DatabaseHelper.cs # Database connection helper
├── WebForm1.aspx        # Dashboard page
├── Books.aspx          # Book management page
├── Members.aspx        # Member management page
├── Loans.aspx          # Loan management page
├── Web.config          # Configuration file
└── database_setup.sql  # Database schema script
```

## Database Schema

### Books Table
- BookId (Primary Key)
- ISBN (Unique)
- Title
- Author
- Publisher
- PublicationYear
- Category
- TotalCopies
- AvailableCopies
- Price
- Description
- CreatedDate
- ModifiedDate

### Members Table
- MemberId (Primary Key)
- FirstName
- LastName
- Email (Unique)
- Phone
- Address
- DateOfBirth
- MembershipType
- MembershipDate
- ExpiryDate
- IsActive
- LibraryCardNumber (Unique)
- CreatedDate
- ModifiedDate

### Loans Table
- LoanId (Primary Key)
- BookId (Foreign Key)
- MemberId (Foreign Key)
- LoanDate
- DueDate
- ReturnDate
- FineAmount
- IsReturned
- Status
- Notes
- CreatedDate
- ModifiedDate

## Usage

### Dashboard
- View library statistics
- See recent loans
- View popular books

### Book Management
- Add new books with details
- Edit existing book information
- Delete books (if not currently loaned)
- Search books by title, author, or ISBN
- Filter by category and availability

### Member Management
- Register new members
- Edit member information
- Manage membership types (Student, Faculty, Staff, Public)
- Track membership expiry dates
- Search members by name, email, or card number

### Loan Management
- Create new loans
- Process book returns
- Calculate overdue fines
- Renew existing loans
- Track loan history

## Sample Data

The database setup script includes sample data for testing:
- 8 sample books
- 5 sample members
- 5 sample loan records

## Security Considerations

- Input validation is implemented for all user inputs
- SQL parameterization prevents SQL injection
- Connection strings should be encrypted in production
- Consider implementing user authentication and authorization

## Troubleshooting

### Common Issues

1. **Database Connection Error**
   - Verify MySQL server is running
   - Check connection string in Web.config
   - Ensure database exists and user has permissions

2. **Missing MySQL Connector**
   - Install MySql.Data NuGet package
   - Ensure correct version compatibility

3. **Build Errors**
   - Clean and rebuild the solution
   - Check for missing references
   - Verify .NET Framework version

4. **Runtime Errors**
   - Check browser console for JavaScript errors
   - Review Visual Studio Output window for exceptions
   - Verify database tables exist and have data

## Future Enhancements

- User authentication and role-based access
- Email notifications for due dates
- Advanced reporting and analytics
- Barcode scanning integration
- Mobile-responsive design improvements
- API endpoints for mobile app integration

## Support

For issues and questions, please refer to the error messages and logs. The system includes comprehensive error handling to provide meaningful feedback for troubleshooting.

## License

This project is provided as-is for educational and development purposes.
