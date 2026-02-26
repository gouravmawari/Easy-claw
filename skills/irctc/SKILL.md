---
name: irctc
description: "Use IRCTC website to search trains, check PNR status, book tickets, and manage train reservations using the browser. Use when the user asks about train booking, PNR status, train schedule, or IRCTC-related tasks."
emoji: 🚂
---

# IRCTC Browser Automation

## When to Use
Use this skill when the user asks to:
- Search trains between stations
- Check train availability
- Check PNR status
- Book train tickets
- Check train schedule or running status

## Prerequisites
- User must be logged into IRCTC (https://www.irctc.co.in)
- Browser extension attached to IRCTC tab
- IRCTC often has CAPTCHAs - user must solve these manually

## Key Actions

### Train Search
1. Navigate to https://www.irctc.co.in
2. Fill in: From Station, To Station, Journey Date, Class, Quota
3. Click "Search" button
4. Results show train list with availability

### Common Station Codes
- NDLS: New Delhi, BCT: Mumbai Central, HWH: Howrah
- MAS: Chennai Central, SBC: Bangalore City

### Classes
- SL: Sleeper, 3A: Third AC, 2A: Second AC, 1A: First AC, CC: Chair Car

### Booking Tickets
1. Search trains
2. Click availability cell then "Book Now"
3. Fill passenger details: Name, Age, Gender, Berth preference
4. CAPTCHA will appear - ask user to solve
5. Select payment method - user must complete payment

### PNR Status
1. Click "PNR Status" option
2. Enter 10-digit PNR number
3. Click "Submit"

## Important Notes
- CAPTCHAs CANNOT be automated - always ask user to solve
- Payment must be done by user - never enter payment details
- Tatkal booking opens at 10 AM (AC) and 11 AM (non-AC)
- IRCTC sessions timeout quickly
- Maximum 6 passengers per ticket
- Always confirm passenger details with user before proceeding
