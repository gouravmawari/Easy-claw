---
name: whatsapp-web
description: "Use WhatsApp Web to send messages, read chats, search contacts, and manage conversations using the browser. Use when the user asks to send WhatsApp messages, check chats, or communicate via WhatsApp."
emoji: 💬
---

# WhatsApp Web Browser Automation

## When to Use
Use this skill when the user asks to:
- Send messages to contacts or groups
- Read recent chats or messages
- Search for contacts or messages
- Send images, documents, or media
- Check unread messages

## Prerequisites
- User must have WhatsApp Web already linked to their phone
- Browser extension attached to WhatsApp tab
- Navigate to https://web.whatsapp.com
- If QR code shown: user must scan with phone (cannot automate this)

## Key UI Elements

### Layout
- Left panel: Chat list (conversations)
- Right panel: Active chat / message area
- Top-left: Profile icon, Status, Channels, New chat, Menu (three dots)
- Search bar: Top of left panel

### Sending Messages
1. Find contact: Click search bar (top of left panel) then type contact name
2. Select chat: Click on contact/group in results
3. Type message: Click message input bar at bottom of right panel
4. Send: Press Enter or click send arrow icon

### Reading Messages
- Unread chats show bold text and a green badge with count
- Click on any chat to open and read messages
- Scroll up in chat to load older messages

### Sending Media
1. Open a chat
2. Click paperclip/attachment icon (bottom-left of message area)
3. Choose: Photos and Videos, Document, Camera, Contact
4. Select file and click send

## Important Notes
- WhatsApp Web requires phone to be connected to internet
- For new contact: navigate to https://wa.me/91XXXXXXXXXX (with country code)
- Voice/video calls not available via web automation
- Always confirm before sending messages on behalf of user
- Never send messages without explicit user permission
