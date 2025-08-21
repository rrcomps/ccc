# Replit Setup Guide for Credit Cleaners

## 🚨 If you're getting "Could not read package.json" error:

### Step 1: Check File Structure
Make sure your Replit project has this structure:
```
credit-cleaners/
├── package.json          ← This must exist in root
├── .replit               ← Replit configuration
├── index.js              ← Entry point for Replit
├── setup.sh              ← Setup script
├── pages/                ← Next.js pages
├── components/           ← React components
├── lib/                  ← Utilities
└── styles/               ← CSS files
```

### Step 2: Run Setup Script
In the Replit shell, run:
```bash
chmod +x setup.sh
./setup.sh
```

### Step 3: Manual Installation (if setup script fails)
```bash
# Install dependencies
npm install

# Create environment file
touch .env.local
```

### Step 4: Start Development Server
```bash
npm run dev
```

## 🔧 Common Issues & Solutions

### Issue: "npm error code ENOENT"
**Solution**: Make sure you're in the correct directory and all files are uploaded to Replit.

### Issue: "Could not read package.json"
**Solution**: 
1. Check if `package.json` exists in the root directory
2. Run `ls -la` to see all files
3. If missing, copy the `package.json` content from the repository

### Issue: "Module not found" errors
**Solution**: 
1. Run `npm install` to install dependencies
2. Check if `node_modules` folder exists
3. Restart the Replit workspace

### Issue: Port 3000 already in use
**Solution**: 
1. Stop any running processes
2. Use a different port: `npm run dev -- -p 3001`

## 📋 Environment Variables

Create `.env.local` with:
```env
# Supabase Configuration (Required)
SUPABASE_URL=your_supabase_url_here
SUPABASE_SERVICE_ROLE_KEY=your_supabase_service_role_key_here

# Email Octopus Configuration (Optional)
EMAILOCTOPUS_API_KEY=your_email_octopus_api_key_here
EMAILOCTOPUS_LIST_ID=your_email_octopus_list_id_here

# App Configuration
NODE_ENV=development
NEXT_PUBLIC_APP_URL=http://localhost:3000
```

## 🎯 Quick Start Commands

```bash
# 1. Setup project
chmod +x setup.sh && ./setup.sh

# 2. Start development server
npm run dev

# 3. Build for production
npm run build

# 4. Start production server
npm run start
```

## 🌐 Accessing Your App

Once running, your app will be available at:
- **Development**: `http://localhost:3000`
- **Replit Preview**: Check the "Webview" tab in Replit

## 🆘 Still Having Issues?

1. **Restart Replit**: Close and reopen the workspace
2. **Clear Cache**: Delete `.next` folder and restart
3. **Check Console**: Look for specific error messages
4. **Verify Files**: Make sure all files are properly uploaded

## 📞 Support

If you're still experiencing issues:
1. Check the browser console for errors
2. Look at the terminal output
3. Verify all files are present in the correct locations
