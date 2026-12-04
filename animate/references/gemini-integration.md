# Gemini 3.1 Pro Integration

Use Gemini 3.1 Pro for enhanced creative direction when generating animations. This is optional — if `GEMINI_API_KEY` is not set, skip this step entirely.

## Model Details

- **Model ID**: `gemini-3.1-pro-preview`
- **API Endpoint**: `https://generativelanguage.googleapis.com/v1beta/models/gemini-3.1-pro-preview:generateContent`
- **Capabilities**: Text generation, code generation, SVG generation, creative direction
- **Context**: 1M input tokens, 65K output tokens

## How to Call

Create a temporary Node.js script or use `fetch` in a script:

```bash
# Check if API key exists
if [ -z "$GEMINI_API_KEY" ]; then
  echo "No GEMINI_API_KEY set, skipping Gemini enhancement"
  exit 0
fi
```

```javascript
// scripts/gemini-enhance.mjs
const GEMINI_API_KEY = process.env.GEMINI_API_KEY;
const userPrompt = process.argv[2];

if (!GEMINI_API_KEY) {
  console.log(JSON.stringify({ enhanced: false }));
  process.exit(0);
}

const response = await fetch(
  `https://generativelanguage.googleapis.com/v1beta/models/gemini-3.1-pro-preview:generateContent`,
  {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', 'x-goog-api-key': GEMINI_API_KEY },
    body: JSON.stringify({
      contents: [{
        parts: [{
          text: `You are a creative director for animated video production. Given this description, create a detailed scene plan.

Description: ${userPrompt}

Return a JSON object with this exact structure:
{
  "title": "Video title",
  "totalDuration": 22000,
  "colorPalette": {
    "bgDark": "#0A1428",
    "bgMuted": "#1E293B",
    "accent": "#63B3ED",
    "accentGlow": "#4299E1",
    "textPrimary": "#FFFFFF",
    "textSecondary": "#E2E8F0",
    "success": "#48BB78"
  },
  "fonts": {
    "display": "Space Grotesk",
    "body": "DM Sans",
    "mono": "JetBrains Mono"
  },
  "scenes": [
    {
      "name": "hero",
      "title": "Scene headline",
      "description": "What happens visually",
      "duration": 4000,
      "transition": "fadeBlur",
      "content": {
        "headline": "Main text",
        "subtext": "Supporting text",
        "elements": ["icon names or descriptions"]
      }
    }
  ]
}

Rules:
- 3-7 scenes, each 3000-5000ms
- Pick transitions that match the mood (see options: fadeBlur, scaleFade, slideLeft, slideRight, slideUp, wipe, zoomThrough, crossDissolve, clipCircle, perspectiveFlip, morphExpand, splitHorizontal, splitVertical)
- Colors should match the brand/mood described
- Keep text concise — this is video, not a blog post
- Do not use emojis anywhere`
        }]
      }],
      generationConfig: {
        responseMimeType: "application/json"
      }
    })
  }
);

const data = await response.json();
const text = data.candidates?.[0]?.content?.parts?.[0]?.text;
console.log(text);
```

## Usage in Workflow

1. Run the script: `node scripts/gemini-enhance.mjs "user's description"`
2. Parse the JSON output
3. Use the scene plan to generate more targeted scene components
4. Apply the color palette to `index.css` CSS variables
5. Use the fonts in the Google Fonts link

## Fallback

If Gemini is not available, Claude should:
- Create its own scene plan based on the user's description
- Use a sensible default color palette (dark navy + blue accent)
- Pick fonts that match the tone (Space Grotesk for tech, Playfair for elegant)
- Generate 4-5 scenes with varied transitions

## SVG Generation

Gemini 3.1 Pro can generate animated SVGs. Use this for:
- Custom icons that aren't in Lucide
- Background patterns
- Logo animations
- Decorative elements

Prompt pattern:
```
Create an SVG icon for [description]. The SVG should:
- Be viewBox="0 0 64 64"
- Use a single accent color (currentColor)
- Be clean and minimal
- Work well at small sizes
Return only the SVG markup.
```
