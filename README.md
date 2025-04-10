# YouTube Video Uploader (Rails + Tailwind)

This is a simple Ruby on Rails app that allows uploading a video and posting it to YouTube using YouTube's Data API v3. The app uses **Tailwind CSS** for styling and does not use React.

---

## 🚀 Features

- Upload a video file
- Provide title and description
- Uploads the video to YouTube using YouTube API
- Video is set as **unlisted** on YouTube
- OAuth2 authorization for first-time token generation

---

## ⚙️ Setup Instructions

### 1. Install dependencies
bundle install
yarn install

### 2. Setup DB & Active Storage
rails db:setup
rails active_storage:install
rails db:migrate

### 3. Create .env from sample
cp .env.sample .env

### 4. Add Google API credentials
YOUTUBE_CLIENT_ID=your-google-client-id
YOUTUBE_CLIENT_SECRET=your-google-client-secret
YOUTUBE_REDIRECT_URI=urn:ietf:wg:oauth:2.0:oob

### 5. Run Server
rails server


