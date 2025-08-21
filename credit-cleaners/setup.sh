#!/bin/bash

# Setup script for Credit Cleaners project in Replit

echo "🚀 Setting up Credit Cleaners project..."

# Check if we're in the right directory
if [ ! -f "package.json" ]; then
    echo "❌ Error: package.json not found. Make sure you're in the project root directory."
    exit 1
fi

echo "✅ Found package.json"

# Install dependencies
echo "📦 Installing dependencies..."
npm install

# Check if installation was successful
if [ $? -eq 0 ]; then
    echo "✅ Dependencies installed successfully"
else
    echo "❌ Failed to install dependencies"
    exit 1
fi

# Create .env.local if it doesn't exist
if [ ! -f ".env.local" ]; then
    echo "📝 Creating .env.local template..."
    cat > .env.local << EOF
# Supabase Configuration (Required)
SUPABASE_URL=your_supabase_url_here
SUPABASE_SERVICE_ROLE_KEY=your_supabase_service_role_key_here

# Email Octopus Configuration (Optional)
EMAILOCTOPUS_API_KEY=your_email_octopus_api_key_here
EMAILOCTOPUS_LIST_ID=your_email_octopus_list_id_here

# App Configuration
NODE_ENV=development
NEXT_PUBLIC_APP_URL=http://localhost:3000
EOF
    echo "✅ Created .env.local template"
    echo "⚠️  Please update .env.local with your actual values"
fi

echo "🎉 Setup complete! Run 'npm run dev' to start the development server"
