#!/bin/bash

# Simple Publish Script
# Usage: ./simple_publish.sh platform trigger content-topic [engagement-notes]
# Example: ./simple_publish.sh linkedin push like-father-like-son "Got 25 likes"

# Check arguments
if [ $# -lt 3 ]; then
    echo "Usage: ./simple_publish.sh platform trigger content-topic [engagement-notes]"
    echo ""
    echo "Examples:"
    echo "  ./simple_publish.sh linkedin push like-father-like-son"
    echo "  ./simple_publish.sh twitter confirmation_bias sticky-note-method \"Got 15 replies\""
    echo ""
    exit 1
fi

PLATFORM=$1
TRIGGER=$2
CONTENT_TOPIC=$3
ENGAGEMENT_NOTES=${4:-""}
DATE=$(date +%Y-%m-%d)

# Force file system sync
echo "🔄 Syncing file system..."
sync

# Create directories
mkdir -p "YOURNAME/content/$PLATFORM/posted"
mkdir -p "YOURNAME/content/performance-tracking"

# Find source file - try original format first, then fall back to -social suffix
SOURCE_FILE="YOURNAME/drafts/$PLATFORM/$DATE-$CONTENT_TOPIC.md"

if [ ! -f "$SOURCE_FILE" ]; then
    # Try with -social suffix for backward compatibility
    SOURCE_FILE="YOURNAME/drafts/$PLATFORM/$DATE-$CONTENT_TOPIC-social.md"
    if [ ! -f "$SOURCE_FILE" ]; then
        echo "❌ Source file not found. Tried:"
        echo "  - YOURNAME/drafts/$PLATFORM/$DATE-$CONTENT_TOPIC.md"
        echo "  - YOURNAME/drafts/$PLATFORM/$DATE-$CONTENT_TOPIC-social.md"
        echo ""
        echo "Available files:"
        ls -la "YOURNAME/drafts/$PLATFORM/" 2>/dev/null
        exit 1
    fi
fi

# Create published file name
PUBLISHED_FILE="YOURNAME/content/$PLATFORM/posted/$DATE-$TRIGGER-$CONTENT_TOPIC.md"

# Simply copy the entire source file and add metadata header
echo "📄 Publishing $TRIGGER version from $SOURCE_FILE..."

cat > "$PUBLISHED_FILE" << EOF
# Published Post - $PLATFORM
*Posted on: $DATE*
*Trigger: $TRIGGER*
*Content: $CONTENT_TOPIC*

---

EOF

# Append the entire source file
cat "$SOURCE_FILE" >> "$PUBLISHED_FILE"

# Add performance tracking footer
cat >> "$PUBLISHED_FILE" << EOF

---

## Performance Tracking
- **Posted Date**: $DATE
- **Platform**: $PLATFORM
- **Psychological Trigger**: $TRIGGER
- **Content Topic**: $CONTENT_TOPIC
- **Engagement Notes**: $ENGAGEMENT_NOTES
- **Source File**: $SOURCE_FILE

### Metrics
- **Likes/Hearts**: 
- **Comments/Replies**: 
- **Shares/Retweets**: 
- **Click-throughs**: 
- **Notes**: 

*Add performance data above for future reference and optimization*
EOF

echo "✅ Published post saved to: $PUBLISHED_FILE"

# Add to tracking log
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
echo "💡 The entire drafts file was copied. You can manually note which trigger was used in the performance tracking section!" 