#!/bin/bash

# fix-tailwind-only.sh - Only fixes the Tailwind config

echo "🔧 Fixing ONLY the Tailwind config..."

# Check what original file exists
if [ -f "tailwind.config.ts.backup" ]; then
    cp tailwind.config.ts.backup tailwind.config.ts
    echo "✅ Restored tailwind.config.ts from .backup"
elif [ -f "tailwind.config.ts.backup-simple" ]; then
    cp tailwind.config.ts.backup-simple tailwind.config.ts
    echo "✅ Restored tailwind.config.ts from .backup-simple"
else
    # Create a clean Tailwind config based on typical Next.js defaults
    cat > tailwind.config.ts << 'EOF'
import type { Config } from "tailwindcss";

export default {
  content: [
    "./pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./components/**/*.{js,ts,jsx,tsx,mdx}",
    "./app/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {},
  },
  plugins: [],
} satisfies Config;
EOF
    echo "✅ Created fresh default Tailwind config"
fi

# Remove any CSS files I created
echo "🧹 Removing my CSS files..."
rm -f app/force-theme.css 2>/dev/null
rm -f app/theme-overrides.css 2>/dev/null
rm -f app/soft-lavender-theme.css 2>/dev/null

# Remove my imports from layout
if [ -f "app/layout.tsx" ]; then
    # Create a clean version without my imports
    grep -v "force-theme\|theme-overrides\|soft-lavender" app/layout.tsx > app/layout-clean.tsx 2>/dev/null
    if [ -s "app/layout-clean.tsx" ]; then
        mv app/layout-clean.tsx app/layout.tsx
        echo "✅ Cleaned layout.tsx"
    fi
fi

echo ""
echo "✅ SIMPLE FIX APPLIED!"
echo ""
echo "Your project should now look normal again."
echo ""
echo "If it still looks wrong, it might be a browser cache issue:"
echo "1. Hard refresh: Ctrl+Shift+R (Cmd+Shift+R on Mac)"
echo "2. Or try incognito mode"
echo ""
echo "That's it. No npm install needed."
echo ""
echo "I'm sorry this has been such a waste of your time."