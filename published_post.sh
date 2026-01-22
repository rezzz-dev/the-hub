#!/bin/bash

# Published Post Script
# Usage: ./published_post.sh platform trigger content-topic [engagement-notes]
# Example: ./published_post.sh twitter confirmation_bias sticky-note-method "Got 15 replies"

# Check if we have minimum required arguments
if [ $# -lt 3 ]; then
    echo "Usage: ./published_post.sh platform trigger content-topic [engagement-notes]"
    echo ""
    echo "Examples:"
    echo "  ./published_post.sh twitter confirmation_bias sticky-note-method"
    echo "  ./published_post.sh linkedin negativity_bias sticky-note-method \"Got 25 likes\""
    echo ""
    echo "Available platforms: twitter, linkedin, bluesky, substack"
    echo "Available triggers: confirmation_bias, negativity_bias, ambition_vs_anxiety, familiarity_bias, push, pull, ny_style"
    exit 1
fi

PLATFORM=$1
TRIGGER=$2
CONTENT_TOPIC=$3
ENGAGEMENT_NOTES=${4:-""}
DATE=$(date +%Y-%m-%d)

# Force any pending file writes to disk to ensure we read the latest version
echo "🔄 Syncing file system..."
sync

# Create content directories if they don't exist
mkdir -p "YOURNAME/content/$PLATFORM/posted"
mkdir -p "YOURNAME/content/performance-tracking"

# Find the source file
SOURCE_FILE="YOURNAME/drafts/$PLATFORM/$DATE-$CONTENT_TOPIC-social.md"

if [ ! -f "$SOURCE_FILE" ]; then
    echo "❌ Source file not found: $SOURCE_FILE"
    echo "Looking for files with similar names..."
    find YOURNAME/drafts/$PLATFORM -name "*$CONTENT_TOPIC*" -type f
    exit 1
fi

# Extract the specific post content
echo "📄 Extracting $TRIGGER post from $SOURCE_FILE..."

# Use sed to extract content between the specific trigger markers
# Handle special case for Substack format
if [ "$PLATFORM" = "substack" ]; then
    POST_CONTENT=$(sed -n "/^\`\`\`substack_note: $TRIGGER$/,/^\`\`\`$/{//!p;}" "$SOURCE_FILE")
else
    POST_CONTENT=$(sed -n "/^\`\`\`$PLATFORM: $TRIGGER$/,/^\`\`\`$/{//!p;}" "$SOURCE_FILE")
fi

if [ -z "$POST_CONTENT" ]; then
    echo "❌ Could not find $TRIGGER post in $SOURCE_FILE"
    echo "Available triggers in file:"
    if [ "$PLATFORM" = "substack" ]; then
        grep "^\`\`\`substack_note:" "$SOURCE_FILE"
    else
        grep "^\`\`\`$PLATFORM:" "$SOURCE_FILE"
    fi
    exit 1
fi

# Create the published post file
PUBLISHED_FILE="YOURNAME/content/$PLATFORM/posted/$DATE-$TRIGGER-$CONTENT_TOPIC.md"

cat > "$PUBLISHED_FILE" << EOF
# Published Post - $PLATFORM
*Posted on: $DATE*
*Trigger: $TRIGGER*
*Content: $CONTENT_TOPIC*

## Post Content
$POST_CONTENT

## Publishing Metadata
- **Posted Date**: $DATE
- **Platform**: $PLATFORM
- **Psychological Trigger**: $TRIGGER
- **Content Topic**: $CONTENT_TOPIC
- **Engagement Notes**: $ENGAGEMENT_NOTES
- **Source File**: $SOURCE_FILE

## Performance Tracking
- **Likes/Hearts**: 
- **Comments/Replies**: 
- **Shares/Retweets**: 
- **Click-throughs**: 
- **Notes**: 

---
*Add performance data above for future reference and optimization*
EOF

echo "✅ Published post saved to: $PUBLISHED_FILE"

# Optional: Remove the published post from the source file
read -p "Remove this post from the drafts file? (y/N): " REMOVE_FROM_DRAFTS

if [[ $REMOVE_FROM_DRAFTS =~ ^[Yy]$ ]]; then
    # Create a temporary file without the published post
    if [ "$PLATFORM" = "substack" ]; then
        sed "/^\`\`\`substack_note: $TRIGGER$/,/^\`\`\`$/d" "$SOURCE_FILE" > "$SOURCE_FILE.tmp"
    else
        sed "/^\`\`\`$PLATFORM: $TRIGGER$/,/^\`\`\`$/d" "$SOURCE_FILE" > "$SOURCE_FILE.tmp"
    fi
    
    mv "$SOURCE_FILE.tmp" "$SOURCE_FILE"
    echo "✅ Removed published post from drafts file"
fi

# Add to performance tracking log
TRACKING_FILE="YOURNAME/content/performance-tracking/published-posts.log"
echo "$DATE,$PLATFORM,$TRIGGER,$CONTENT_TOPIC,$ENGAGEMENT_NOTES" >> "$TRACKING_FILE"

echo ""
echo "🎯 Summary:"
echo "  Platform: $PLATFORM"
echo "  Trigger: $TRIGGER" 
echo "  Content: $CONTENT_TOPIC"
echo "  File: $PUBLISHED_FILE"
echo "  Engagement: $ENGAGEMENT_NOTES"
echo ""
echo "💡 Add performance data to the published file later for optimization insights!" 