---
name: gmail
description: "Manage Gmail: compose, reply, search, label, archive, and organize emails using the browser. Use when the user asks to send email, check inbox, reply to messages, search emails, manage labels, or organize their mailbox."
emoji: 📧
---

# Gmail Browser Automation

## When to Use
Use this skill when the user asks to:
- Send, compose, or draft an email
- Read, check, or search their inbox
- Reply to or forward emails
- Archive, delete, star, or label emails
- Unsubscribe from newsletters
- Search for specific emails
- Manage labels or filters

## Prerequisites
- User must be logged into Gmail in Chrome
- Browser extension must be attached (ON) to the Gmail tab
- Navigate to https://mail.google.com if not already there

## Key UI Elements

### Navigation
- **Compose button**: Top-left, large button labeled "Compose"
- **Inbox**: Left sidebar, first item
- **Starred**: Left sidebar, below Inbox
- **Sent**: Left sidebar, below Starred
- **Search bar**: Top of page, large search input field

### Composing Email
1. Click "Compose" button (top-left)
2. A compose window appears at bottom-right
3. Fill in fields:
   - **To**: Recipients field at top
   - **Subject**: Subject line below To
   - **Body**: Large text area below Subject
4. Click **Send** button (blue, bottom-left of compose window)
5. For CC/BCC: Click "Cc" or "Bcc" links next to the To field

### Reading Email
1. Click on any email row in the inbox to open it
2. Email opens in full view
3. **Reply**: Click "Reply" button at bottom of email or arrow icon
4. **Forward**: Click "Forward" button or three-dot menu
5. **Back to inbox**: Click back arrow (top-left) or press "u"

### Searching
1. Click the search bar at the top
2. Type search query (supports Gmail search operators)
3. Press Enter
4. Useful operators:
   - from:sender@email.com - emails from specific sender
   - to:recipient@email.com - emails to specific recipient
   - subject:keyword - search in subject
   - has:attachment - emails with attachments
   - is:unread - unread emails
   - after:2025/01/01 - emails after date
   - before:2025/12/31 - emails before date

### Managing Emails
- **Archive**: Select email(s) checkbox, click Archive icon (box with down arrow)
- **Delete**: Select email(s), click Trash icon
- **Star**: Click star icon on the left of email row
- **Label**: Select email(s), click Label icon, choose label
- **Mark as read/unread**: Select email(s), click three-dot menu, choose option

## Important Notes
- Always wait for Gmail to fully load before interacting
- The compose window is a floating overlay, not a new page
- After sending, look for "Message sent" confirmation at bottom
- For attachments: Click paperclip icon in compose window
- Gmail uses infinite scroll - scroll down to load more emails
- Never delete emails without explicit user confirmation
