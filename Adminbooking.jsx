import React, { useEffect, useState, useCallback } from "react";
import axios from "axios";
import { motion, AnimatePresence } from "framer-motion";
import Nav from "../Nav/Nav";
import {
  Calendar, Clock, Users, MapPin, Mail, Phone,
  AlertCircle, CheckCircle, XCircle, ChevronDown,
  User, FileText, Flame, Activity, Download, Building, Home, Hash,
  Search, Filter, Eye, EyeOff
} from "lucide-react";

// API endpoints
const PLAYGROUND_URL = "http://localhost:5000/users";
const CREMATORIUM_URL = "http://localhost:5000/crematorium";

// Enhanced Status Badge Component
const StatusBadge = ({ booking }) => {
  const statusConfig = {
    approved: {
      icon: <CheckCircle size={16} />,
      text: "Approved",
      className: "bg-emerald-50 text-emerald-700 border-emerald-200 dark:bg-emerald-900/20 dark:text-emerald-300 dark:border-emerald-800"
    },
    rejected: {
      icon: <XCircle size={16} />,
      text: "Rejected", 
      className: "bg-red-50 text-red-700 border-red-200 dark:bg-red-900/20 dark:text-red-300 dark:border-red-800"
    },
    pending: {
      icon: <AlertCircle size={16} />,
      text: "Pending",
      className: "bg-amber-50 text-amber-700 border-amber-200 dark:bg-amber-900/20 dark:text-amber-300 dark:border-amber-800"
    }
  };

  let status = "pending";
  if (booking.approve) status = "approved";
  if (booking.reject) status = "rejected";

  const config = statusConfig[status];

  return (
    <div className={`inline-flex items-center gap-2 px-3 py-1.5 rounded-full border text-sm font-medium ${config.className}`}>
      {config.icon}
      <span>{config.text}</span>
    </div>
  );
};

// Enhanced Info Item Component
const InfoItem = ({ icon, label, children, className = "" }) => (
  <div className={`flex flex-col gap-1.5 ${className}`}>
    <p className="text-xs font-semibold text-slate-500 dark:text-slate-400 uppercase tracking-wider">
      {label}
    </p>
    <div className="flex items-center gap-2.5 text-sm text-slate-700 dark:text-slate-200">
      <span className="text-slate-400 dark:text-slate-500 flex-shrink-0">{icon}</span>
      <span className="truncate font-medium">{children || "Not provided"}</span>
    </div>
  </div>
);

// Enhanced Loading Component
const LoadingSpinner = () => (
  <div className="flex flex-col items-center justify-center min-h-[60vh]">
    <div className="relative">
      <div className="w-16 h-16 border-4 border-slate-200 border-t-blue-600 rounded-full animate-spin"></div>
      <div className="absolute inset-0 w-16 h-16 border-4 border-transparent border-b-blue-400 rounded-full animate-pulse"></div>
    </div>
    <p className="mt-6 text-base font-medium text-slate-600 dark:text-slate-400">
      Loading booking requests...
    </p>
    <p className="mt-2 text-sm text-slate-500 dark:text-slate-500">
      Please wait while we fetch the latest data
    </p>
  </div>
);

// Enhanced Empty State Component
const EmptyState = ({ activeTab, searchTerm, filterStatus }) => (
  <motion.div
    initial={{ opacity: 0, y: 20 }}
    animate={{ opacity: 1, y: 0 }}
    className="text-center py-16 px-8"
  >
    <div className="mx-auto w-20 h-20 bg-slate-100 dark:bg-slate-800 rounded-full flex items-center justify-center mb-6">
      {activeTab === 'playground' ? (
        <Activity size={32} className="text-slate-400" />
      ) : (
        <Flame size={32} className="text-slate-400" />
      )}
    </div>
    <h3 className="text-xl font-semibold text-slate-900 dark:text-white mb-2">
      No matching requests found
    </h3>
    <p className="text-slate-600 dark:text-slate-400 max-w-md mx-auto">
      {searchTerm || filterStatus !== "all" 
        ? "Try adjusting your search criteria or filter settings to find what you're looking for."
        : `All caught up! No ${activeTab} booking requests are currently available.`}
    </p>
  </motion.div>
);

function Adminbooking() {
  const [bookings, setBookings] = useState([]);
  const [loading, setLoading] = useState(true);
  const [commentInputs, setCommentInputs] = useState({});
  const [expanded, setExpanded] = useState({});
  const [activeTab, setActiveTab] = useState("playground");
  const [searchTerm, setSearchTerm] = useState("");
  const [filterStatus, setFilterStatus] = useState("all");

  const fetchBookings = useCallback(async () => {
    setLoading(true);
    try {
      const url = activeTab === "playground" ? PLAYGROUND_URL : CREMATORIUM_URL;
      const response = await axios.get(url);
      const data = activeTab === "playground" ? response.data.users : response.data.data;
      setBookings(data || []);
    } catch (error) {
      console.error(`Failed to fetch ${activeTab} bookings:`, error);
      setBookings([]);
    } finally {
      setLoading(false);
    }
  }, [activeTab]);

  useEffect(() => {
    fetchBookings();
  }, [fetchBookings]);

  const handleCommentChange = (bookingId, value) => {
    setCommentInputs(prev => ({ ...prev, [bookingId]: value }));
  };

  const updateStatus = async (bookingId, approve, reject) => {
    try {
      const comment = commentInputs[bookingId] || "";
      const url = activeTab === "playground"
        ? `${PLAYGROUND_URL}/update-status/${bookingId}`
        : `${CREMATORIUM_URL}/update-status/${bookingId}`;
      
      await axios.patch(url, { approve, reject, comment });
      
      setBookings(prev =>
        prev.map(b => (b._id === bookingId ? { ...b, approve, reject, comment } : b))
      );
      setCommentInputs(prev => {
        const newComments = { ...prev };
        delete newComments[bookingId];
        return newComments;
      });
    } catch (error) {
      console.error("Status update error:", error);
    }
  };

  const toggleExpand = (id) => {
    setExpanded(prev => ({ ...prev, [id]: !prev[id] }));
  };

  const filteredBookings = bookings.filter(booking => {
    const matchesSearch = activeTab === "playground"
      ? booking.eventName?.toLowerCase().includes(searchTerm.toLowerCase()) ||
        booking.organizerName?.toLowerCase().includes(searchTerm.toLowerCase())
      : booking.deceasedFullName?.toLowerCase().includes(searchTerm.toLowerCase()) ||
        booking.applicantFullName?.toLowerCase().includes(searchTerm.toLowerCase());
    
    const matchesStatus = filterStatus === "all" ||
      (filterStatus === "pending" && !booking.approve && !booking.reject) ||
      (filterStatus === "approved" && booking.approve) ||
      (filterStatus === "rejected" && booking.reject);
    
    return matchesSearch && matchesStatus;
  });

  const renderBookingContent = (booking) => {
    const isPlayground = activeTab === "playground";
    const isExpanded = !!expanded[booking._id];
    
    const summaryDetails = isPlayground ? (
      <>
        <InfoItem icon={<User size={16} />} label="Organizer" className="col-span-2 md:col-span-1">
          {booking.organizerName}
        </InfoItem>
        <InfoItem icon={<Mail size={16} />} label="Email" className="col-span-2 md:col-span-1">
          {booking.email}
        </InfoItem>
        <InfoItem icon={<Calendar size={16} />} label="Event Date" className="col-span-2 md:col-span-1">
          {new Date(booking.eventDate).toLocaleDateString('en-US', { 
            year: 'numeric', 
            month: 'long', 
            day: 'numeric' 
          })}
        </InfoItem>
      </>
    ) : (
      <>
        <InfoItem icon={<User size={16} />} label="Applicant" className="col-span-2 md:col-span-1">
          {booking.applicantFullName}
        </InfoItem>
        <InfoItem icon={<MapPin size={16} />} label="Address" className="col-span-2 md:col-span-1">
          {booking.address}
        </InfoItem>
        <InfoItem icon={<Calendar size={16} />} label="Cremation Date" className="col-span-2 md:col-span-1">
          {new Date(booking.cremationDate).toLocaleDateString('en-US', { 
            year: 'numeric', 
            month: 'long', 
            day: 'numeric' 
          })}
        </InfoItem>
      </>
    );

    const expandedDetails = isPlayground ? (
      <>
        <InfoItem icon={<Activity size={16} />} label="Event Type">
          {booking.eventType}
        </InfoItem>
        <InfoItem icon={<Building size={16} />} label="Venue">
          {booking.playgroundType}
        </InfoItem>
        <InfoItem icon={<Phone size={16} />} label="Contact">
          {booking.phone}
        </InfoItem>
        <InfoItem icon={<Users size={16} />} label="Expected Attendees">
          {booking.expectedAttendees}
        </InfoItem>
        <InfoItem icon={<Clock size={16} />} label="Time Slot">
          {`${booking.startTime} - ${booking.endTime}`}
        </InfoItem>
        {booking.description && (
          <InfoItem icon={<FileText size={16} />} label="Description" className="col-span-2">
            {booking.description}
          </InfoItem>
        )}
        {booking.specialRequirement && (
          <InfoItem icon={<FileText size={16} />} label="Special Requirements" className="col-span-2">
            {booking.specialRequirement}
          </InfoItem>
        )}
      </>
    ) : (
      <>
        <InfoItem icon={<User size={16} />} label="Deceased Name">
          {booking.deceasedFullName}
        </InfoItem>
        <InfoItem icon={<Calendar size={16} />} label="Date of Death">
          {new Date(booking.dateOfDeath).toLocaleDateString('en-US', { 
            year: 'numeric', 
            month: 'long', 
            day: 'numeric' 
          })}
        </InfoItem>
        <InfoItem icon={<Home size={16} />} label="Residence Area">
          {booking.residenceArea}
        </InfoItem>
        <InfoItem icon={<Hash size={16} />} label="NIC Number">
          {booking.nic}
        </InfoItem>
        <InfoItem icon={<Hash size={16} />} label="Registration No.">
          {booking.registrationNumber}
        </InfoItem>
        <div className="col-span-2">
          <p className="text-xs font-semibold text-slate-500 dark:text-slate-400 uppercase tracking-wider mb-3">
            Supporting Documents
          </p>
          <div className="flex flex-col gap-3">
            {booking.deathCertificateImage && (
              <a 
                href={`http://localhost:5000/${booking.deathCertificateImage.replace(/\\/g, "/")}`} 
                target="_blank" 
                rel="noopener noreferrer" 
                className="inline-flex items-center gap-2 px-3 py-2 text-sm font-medium text-blue-600 hover:text-blue-700 bg-blue-50 hover:bg-blue-100 dark:bg-blue-900/20 dark:text-blue-300 dark:hover:bg-blue-900/30 rounded-lg transition-colors"
              >
                <Download size={16} />
                Death Certificate
              </a>
            )}
            {booking.beOrderImage && (
              <a 
                href={`http://localhost:5000/${booking.beOrderImage.replace(/\\/g, "/")}`} 
                target="_blank" 
                rel="noopener noreferrer" 
                className="inline-flex items-center gap-2 px-3 py-2 text-sm font-medium text-blue-600 hover:text-blue-700 bg-blue-50 hover:bg-blue-100 dark:bg-blue-900/20 dark:text-blue-300 dark:hover:bg-blue-900/30 rounded-lg transition-colors"
              >
                <Download size={16} />
                B.E. Order
              </a>
            )}
          </div>
        </div>
      </>
    );

    return (
      <motion.div
        key={booking._id}
        layout
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        exit={{ opacity: 0, y: -20 }}
        transition={{ duration: 0.3, ease: "easeOut" }}
        className="bg-white dark:bg-slate-800 rounded-xl border border-slate-200 dark:border-slate-700 shadow-sm hover:shadow-md transition-shadow"
      >
        {/* Header Section */}
        <div className="p-6 border-b border-slate-100 dark:border-slate-700">
          <div className="flex justify-between items-start gap-4">
            <div className="flex-1 min-w-0">
              <h3 className="text-xl font-bold text-slate-900 dark:text-white mb-3">
                {isPlayground ? booking.eventName : `Cremation Request: ${booking.deceasedFullName}`}
              </h3>
              <div className="grid grid-cols-2 md:grid-cols-3 gap-6">
                {summaryDetails}
              </div>
            </div>
            <StatusBadge booking={booking} />
          </div>
        </div>

        {/* Expanded Details Section */}
        <AnimatePresence>
          {isExpanded && (
            <motion.div
              initial={{ height: 0, opacity: 0 }}
              animate={{ height: "auto", opacity: 1 }}
              exit={{ height: 0, opacity: 0 }}
              transition={{ duration: 0.3, ease: "easeInOut" }}
              className="overflow-hidden border-b border-slate-100 dark:border-slate-700"
            >
              <div className="p-6 grid grid-cols-1 md:grid-cols-2 gap-6">
                {expandedDetails}
              </div>
            </motion.div>
          )}
        </AnimatePresence>
        
        {/* Action Section */}
        <div className="p-6 bg-slate-50 dark:bg-slate-800/50">
          <div className="flex justify-between items-center mb-4">
            <button
              onClick={() => toggleExpand(booking._id)}
              className="inline-flex items-center gap-2 text-sm font-semibold text-slate-600 hover:text-slate-800 dark:text-slate-300 dark:hover:text-slate-100 transition-colors"
            >
              {isExpanded ? <EyeOff size={16} /> : <Eye size={16} />}
              {isExpanded ? "Hide Details" : "View Details"}
            </button>
          </div>

          {(!booking.approve && !booking.reject) ? (
            <div className="space-y-4">
              <div>
                <label htmlFor={`comment-${booking._id}`} className="block text-sm font-semibold text-slate-700 dark:text-slate-300 mb-2">
                  Administrative Feedback
                </label>
                <textarea
                  id={`comment-${booking._id}`}
                  rows={3}
                  className="w-full px-4 py-3 text-sm rounded-lg border border-slate-300 focus:border-blue-500 focus:ring-2 focus:ring-blue-500/20 dark:bg-slate-700 dark:border-slate-600 dark:text-slate-200 dark:focus:border-blue-400 dark:focus:ring-blue-400/20 transition-all"
                  placeholder="Provide constructive feedback for the applicant..."
                  value={commentInputs[booking._id] || ""}
                  onChange={e => handleCommentChange(booking._id, e.target.value)}
                />
              </div>
              <div className="flex gap-3">
                <button 
                  onClick={() => updateStatus(booking._id, true, false)}
                  className="flex-1 inline-flex items-center justify-center gap-2 rounded-lg bg-emerald-600 hover:bg-emerald-700 px-4 py-3 text-sm font-semibold text-white transition-all hover:shadow-lg"
                >
                  <CheckCircle size={16} />
                  Approve Request
                </button>
                <button 
                  onClick={() => updateStatus(booking._id, false, true)}
                  className="flex-1 inline-flex items-center justify-center gap-2 rounded-lg bg-red-600 hover:bg-red-700 px-4 py-3 text-sm font-semibold text-white transition-all hover:shadow-lg"
                >
                  <XCircle size={16} />
                  Reject Request
                </button>
              </div>
            </div>
          ) : (
            <div className="p-4 rounded-lg bg-slate-100 dark:bg-slate-700/50 border border-slate-200 dark:border-slate-600">
              <p className="text-sm font-semibold text-slate-700 dark:text-slate-200 mb-2">
                Administrative Decision:
              </p>
              <p className="text-sm text-slate-600 dark:text-slate-300 leading-relaxed">
                {booking.comment || "No additional feedback provided."}
              </p>
            </div>
          )}
        </div>
      </motion.div>
    );
  };

  if (loading) return <LoadingSpinner />;

  return (
    <div className="min-h-screen bg-gradient-to-br from-slate-50 to-slate-100 dark:from-slate-900 dark:to-slate-800">
      <Nav />
      
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        {/* Header Section */}
        <div className="mb-8">
          <div className="flex flex-col lg:flex-row justify-between items-start lg:items-end gap-6 mb-8">
            <div>
              <h1 className="text-3xl font-bold text-slate-900 dark:text-white mb-2">
                Booking Management System
              </h1>
              <p className="text-lg text-slate-600 dark:text-slate-400">
                Administrative dashboard for {activeTab === "playground" ? "playground" : "crematorium"} booking requests
              </p>
            </div>
            <div className="flex items-center gap-4 text-sm text-slate-600 dark:text-slate-400">
              <span className="font-medium">
                {filteredBookings.length} of {bookings.length} requests
              </span>
            </div>
          </div>
          
          {/* Controls Section */}
          <div className="flex flex-col lg:flex-row gap-6 mb-8">
            {/* Search Bar */}
            <div className="flex-1">
              <div className="relative">
                <div className="absolute left-4 top-1/2 transform -translate-y-1/2 text-slate-400">
                  <Search size={20} />
                </div>
                <input
                  type="text"
                  placeholder={`Search ${activeTab === "playground" ? "events and organizers" : "applicants and deceased"}...`}
                  className="w-full pl-12 pr-4 py-3 text-base rounded-xl border border-slate-300 focus:border-blue-500 focus:ring-2 focus:ring-blue-500/20 dark:bg-slate-800 dark:border-slate-700 dark:text-slate-200 dark:focus:border-blue-400 dark:focus:ring-blue-400/20 transition-all"
                  value={searchTerm}
                  onChange={(e) => setSearchTerm(e.target.value)}
                />
              </div>
            </div>
            
            {/* Filters and Tabs */}
            <div className="flex gap-4">
              <div className="relative">
                <div className="absolute left-3 top-1/2 transform -translate-y-1/2 text-slate-400">
                  <Filter size={18} />
                </div>
                <select
                  className="pl-10 pr-8 py-3 text-base rounded-xl border border-slate-300 focus:border-blue-500 focus:ring-2 focus:ring-blue-500/20 dark:bg-slate-800 dark:border-slate-700 dark:text-slate-200 dark:focus:border-blue-400 dark:focus:ring-blue-400/20 transition-all appearance-none bg-white dark:bg-slate-800"
                  value={filterStatus}
                  onChange={(e) => setFilterStatus(e.target.value)}
                >
                  <option value="all">All Statuses</option>
                  <option value="pending">Pending Review</option>
                  <option value="approved">Approved</option>
                  <option value="rejected">Rejected</option>
                </select>
              </div>
              
              {/* Tab Switcher */}
              <div className="inline-flex rounded-xl border border-slate-300 dark:border-slate-700 overflow-hidden bg-white dark:bg-slate-800 shadow-sm">
                <button
                  onClick={() => setActiveTab("playground")}
                  className={`px-6 py-3 text-sm font-semibold transition-all ${
                    activeTab === 'playground' 
                      ? 'bg-blue-600 text-white shadow-sm' 
                      : 'text-slate-700 hover:bg-slate-50 dark:text-slate-300 dark:hover:bg-slate-700'
                  }`}
                >
                  Playground
                </button>
                <button
                  onClick={() => setActiveTab("crematorium")}
                  className={`px-6 py-3 text-sm font-semibold transition-all ${
                    activeTab === 'crematorium' 
                      ? 'bg-blue-600 text-white shadow-sm' 
                      : 'text-slate-700 hover:bg-slate-50 dark:text-slate-300 dark:hover:bg-slate-700'
                  }`}
                >
                  Crematorium
                </button>
              </div>
            </div>
          </div>
        </div>

        {/* Content Section */}
        <AnimatePresence mode="wait">
          {filteredBookings.length > 0 ? (
            <motion.div
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              exit={{ opacity: 0 }}
              className="grid grid-cols-1 gap-6"
            >
              {filteredBookings.map(booking => renderBookingContent(booking))}
            </motion.div>
          ) : (
            <motion.div
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              exit={{ opacity: 0 }}
              className="bg-white dark:bg-slate-800 rounded-xl border border-slate-200 dark:border-slate-700 shadow-sm"
            >
              <EmptyState activeTab={activeTab} searchTerm={searchTerm} filterStatus={filterStatus} />
            </motion.div>
          )}
        </AnimatePresence>
      </div>
    </div>
  );
}

export default Adminbooking;