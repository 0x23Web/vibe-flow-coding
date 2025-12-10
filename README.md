![Vibe Coding Workflows Banner](assets/banner.png)

# 🎯 Vibe Coding Workflows

**Structured AI coding workflows for Antigravity & Cursor**

Stop AI from jumping straight to code. Enforce **Research → Plan → Human Review → Implement** workflow to ensure AI understands the problem before solving it.

---

## 🚀 Why Use These Workflows?

Traditional AI coding assistants often:
- ❌ Jump to implementation without understanding the problem
- ❌ Make assumptions instead of asking clarifying questions
- ❌ Create solutions that don't align with your mental model

**Vibe Coding Workflows** enforce a structured process:
- ✅ **Research first** - AI reads code, finds root causes (NO fixes yet)
- ✅ **Plan second** - AI proposes solutions step-by-step
- ✅ **Human checkpoint** - You review and approve before any code is written
- ✅ **Implement last** - AI codes according to approved plan

---

## 📦 What's Included?

### 🐛 **Bug-Fix Workflow** (`/vc-fixing`)
Fix bugs systematically:
1. **Research** - Find root cause by reading code/logs
2. **Plan** - Propose fix approach
3. **Human Review** - Get approval
4. **Implement** - Apply the fix

### 🚀 **Feature Workflow** (`/vc-feature`)
Build new features properly:
1. **Research** - Survey existing patterns and architecture
2. **Design** - Plan component structure and data flow
3. **Human Review** - Validate architecture
4. **Implement** - Code the feature

### 🎨 **UI/UX Workflow** (`/vc-ui-ux`)
Brainstorm interfaces before coding:
1. **Discovery** - Research design trends and aesthetics
2. **Brainstorming** - Propose multiple design options
3. **Mockup** - Create detailed wireframes
4. **Human Review** - Choose preferred design
5. **Strategy** - Plan implementation

---

## 🛠️ Installation

### Quick Install (Recommended)

```bash
# Clone or download this repo
git clone https://github.com/YOUR_USERNAME/vibe-coding.git
cd vibe-coding

# Run installer in your project
./install-workflows.sh /path/to/your/project
```

The installer will:
- Create `.agent/workflows/` directory
- Copy all workflow files
- Install `.cursorrules` for Cursor (with backup if exists)

### Manual Install

Copy these files to your project:

```
your-project/
├── .agent/
│   └── workflows/
│       ├── vc-fixing.md
│       ├── vc-feature.md
│       └── vc-ui-ux.md
└── .cursorrules
```

---

## 📖 Usage

### With Antigravity

Type slash commands to trigger workflows:

```
/vc-fixing   → Bug fix workflow
/vc-feature  → New feature workflow
/vc-ui-ux    → UI/UX brainstorming workflow
```

### With Cursor

Cursor automatically reads `.cursorrules` and follows the appropriate workflow based on your request:

- "Fix the login error" → 🐛 Bug-Fix workflow
- "Add user profile page" → 🚀 Feature workflow
- "Make the dashboard prettier" → 🎨 UI/UX workflow

---

## 💡 Examples

### Example 1: Bug Fix

**You:**
```
The login button doesn't work when email is empty
```

**AI (Research Phase):**
```markdown
## 🔍 RESEARCH RESULTS

### Root Cause Found:
- Form validation is missing in LoginForm.tsx
- Submit handler doesn't check for empty fields

### Related Files:
- src/components/LoginForm.tsx
- src/utils/validation.ts

### Complexity: Low
```

**AI (Plan Phase):**
```markdown
## 📐 IMPLEMENTATION PLAN

### Solution Overview:
Add email validation before form submission

### Steps:
1. [ ] Add email validation in handleSubmit
2. [ ] Show error message for empty email
3. [ ] Disable submit button when invalid

### Verification:
- Test with empty email
- Test with valid email
```

**AI (Review):**
```markdown
## 🚦 PERMISSION TO PROCEED

✅ Confirm to start implementation?
❌ Any adjustments needed?
```

**You approve** → AI implements the fix

---

### Example 2: UI/UX Design

**You:**
```
I need a modern dashboard design
```

**AI (Discovery Phase):**
```markdown
## 🎨 DESIGN CONCEPTS

### Recommended Style:
- Glassmorphism with dark mode
- Color Palette:
  - Primary: #6366f1 (Indigo)
  - Secondary: #8b5cf6 (Purple)
  - Accent: #ec4899 (Pink)

### Option A: Bento Grid Layout
- Layout: Card-based grid with mixed sizes
- Pros: Modern, scannable, flexible
- Cons: Needs careful spacing

### Option B: Sidebar + Canvas
- Layout: Fixed sidebar, main content area
- Pros: Traditional, easy navigation
- Cons: Less modern feel

### ✨ Wow Factor:
- Smooth card hover effects with backdrop blur
- Staggered animations on load
```

**You choose Option A** → AI creates detailed mockup → Implementation

---

## 🎯 Workflow Decision Guide

| Your Request | Workflow |
|--------------|----------|
| "Fix bug...", "Error...", "Not working..." | 🐛 Bug-Fix |
| "Add feature...", "New component...", "Build..." | 🚀 Feature |
| "Make it pretty...", "Design ideas...", "UI brainstorm..." | 🎨 UI/UX |

---

## 🌐 Language Support

All workflows work with **any language input**

The AI will understand your request and follow the workflow regardless of the language used.

---

## 🤝 Contributing

Contributions are welcome! Feel free to:
- Report issues
- Suggest new workflows
- Improve existing workflows
- Submit pull requests

---

## 📄 License

MIT License - feel free to use in your projects!

---

## 🙏 Credits

Created for developers who want AI to **think first, code later**.

Built with ❤️ for the Antigravity & Cursor communities.

---

## 📞 Support

- 🐛 Issues: [GitHub Issues](https://github.com/YOUR_USERNAME/vibe-coding/issues)
- 💬 Discussions: [GitHub Discussions](https://github.com/YOUR_USERNAME/vibe-coding/discussions)
- ⭐ If this helps you, give it a star!
