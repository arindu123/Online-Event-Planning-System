# Booking Management System

A comprehensive React-based booking management system for playground and crematorium facilities. This system provides both admin and user interfaces for managing booking requests.

## 🚀 Features

### Admin Side (`Adminbooking.jsx`)
- **Multi-tab Interface**: Switch between playground and crematorium bookings
- **Real-time Status Management**: Approve, reject, or add comments to bookings
- **Advanced Filtering**: Filter by status (All, Pending, Approved, Rejected)
- **Search Functionality**: Search bookings by name, organizer, or event details
- **Expandable Details**: View complete booking information with collapsible sections
- **Document Management**: Download uploaded documents (death certificates, B.E. orders)
- **Responsive Design**: Works seamlessly on desktop and mobile devices
- **Dark Mode Support**: Full dark/light theme compatibility

### User Side (`UserBookingDisplay.jsx`)
- **Personal Booking Dashboard**: View only user's own bookings
- **Status Tracking**: Real-time status updates with visual indicators
- **Admin Response Display**: View admin comments and approval/rejection reasons
- **Document Access**: Download submitted documents
- **Booking Management**: Edit or cancel pending bookings
- **Search & Filter**: Find specific bookings quickly
- **Modern UI**: Clean, intuitive interface with smooth animations

### Booking Form (`BookingForm.jsx`)
- **Multi-step Wizard**: Guided form completion for better UX
- **Dual Booking Types**: Support for both playground and crematorium bookings
- **Form Validation**: Real-time validation with error messages
- **File Upload**: Support for document uploads (images, PDFs)
- **Progress Tracking**: Visual progress indicator
- **Responsive Design**: Mobile-friendly form interface
- **Success Feedback**: Clear confirmation messages

## 📁 File Structure

```
├── Adminbooking.jsx          # Admin dashboard for managing bookings
├── UserBookingDisplay.jsx    # User dashboard for viewing own bookings
├── BookingForm.jsx          # Multi-step booking form
└── README.md               # This documentation
```

## 🛠️ Installation & Setup

### Prerequisites
- Node.js (v14 or higher)
- React (v17 or higher)
- Axios for API calls
- Framer Motion for animations
- Lucide React for icons
- Tailwind CSS for styling

### Dependencies
```bash
npm install axios framer-motion lucide-react
```

### API Endpoints
The system expects the following API endpoints:

```javascript
// Playground bookings
const PLAYGROUND_URL = "http://localhost:5000/users";

// Crematorium bookings
const CREMATORIUM_URL = "http://localhost:5000/crematorium";
```

## 🎯 Usage

### Admin Dashboard
```jsx
import Adminbooking from './Adminbooking';

// Use in your app
<Adminbooking />
```

**Features:**
- View all booking requests
- Filter by status and search by name
- Approve/reject bookings with comments
- Download uploaded documents
- Switch between playground and crematorium bookings

### User Dashboard
```jsx
import UserBookingDisplay from './UserBookingDisplay';

// Use in your app
<UserBookingDisplay />
```

**Features:**
- View personal booking history
- Track approval status
- Access admin responses
- Download submitted documents
- Edit/cancel pending bookings

### Booking Form
```jsx
import BookingForm from './BookingForm';

// Use in your app
<BookingForm />
```

**Features:**
- Multi-step form wizard
- Real-time validation
- File upload support
- Progress tracking
- Success confirmation

## 📊 Data Structure

### Playground Booking
```javascript
{
  _id: "booking_id",
  eventName: "Event Name",
  organizerName: "Organizer Name",
  email: "email@example.com",
  phone: "Phone Number",
  eventDate: "2024-01-01",
  startTime: "10:00",
  endTime: "18:00",
  eventType: "Birthday Party",
  playgroundType: "Indoor Playground",
  expectedAttendees: "50",
  description: "Event description",
  specialRequirement: "Special requirements",
  approve: false,
  reject: false,
  comment: "Admin comment",
  createdAt: "2024-01-01T00:00:00.000Z",
  updatedAt: "2024-01-01T00:00:00.000Z"
}
```

### Crematorium Booking
```javascript
{
  _id: "booking_id",
  applicantFullName: "Applicant Name",
  applicantEmail: "email@example.com",
  applicantPhone: "Phone Number",
  address: "Full Address",
  deceasedFullName: "Deceased Name",
  dateOfDeath: "2024-01-01",
  residenceArea: "Residence Area",
  nic: "NIC Number",
  registrationNumber: "Registration Number",
  cremationDate: "2024-01-01",
  cremationTime: "10:00",
  deathCertificateImage: "path/to/certificate",
  beOrderImage: "path/to/order",
  approve: false,
  reject: false,
  comment: "Admin comment",
  createdAt: "2024-01-01T00:00:00.000Z",
  updatedAt: "2024-01-01T00:00:00.000Z"
}
```

## 🎨 UI Components

### Status Badges
- **Pending**: Amber color with alert icon
- **Approved**: Green color with check icon
- **Rejected**: Red color with X icon

### Loading States
- Spinning animation with progress text
- Skeleton loading for better UX

### Animations
- Smooth transitions between steps
- Fade-in/out effects for content
- Hover effects on interactive elements

## 🔧 Customization

### Styling
The components use Tailwind CSS classes. You can customize:
- Colors by modifying the color classes
- Spacing by adjusting padding/margin classes
- Typography by changing text classes

### API Integration
Update the API endpoints in each component:
```javascript
const PLAYGROUND_URL = "your-api-endpoint";
const CREMATORIUM_URL = "your-api-endpoint";
```

### Authentication
Add authentication logic to filter user-specific bookings:
```javascript
// In UserBookingDisplay.jsx
const userEmail = localStorage.getItem("userEmail") || "user@example.com";
```

## 🚀 Deployment

1. Build your React application:
```bash
npm run build
```

2. Deploy to your preferred hosting platform (Vercel, Netlify, etc.)

3. Update API endpoints to point to your production backend

## 🔒 Security Considerations

- Implement proper authentication and authorization
- Validate file uploads on the backend
- Sanitize user inputs
- Use HTTPS in production
- Implement rate limiting for API calls

## 📱 Responsive Design

All components are fully responsive and work on:
- Desktop (1024px+)
- Tablet (768px - 1023px)
- Mobile (320px - 767px)

## 🎯 Future Enhancements

- Email notifications for status updates
- Calendar integration for booking conflicts
- Payment processing integration
- Advanced reporting and analytics
- Multi-language support
- Push notifications

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License.

## 🆘 Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the documentation

---

**Note**: This system is designed to work with a Node.js/Express backend that handles the API endpoints for booking management. Make sure your backend implements the required endpoints and data structures.

