# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Wichtel-App: An intelligent Secret Santa (Wichteln) web application with interest-based matching for Christmas gift exchanges.

## Running the Application

```bash
./start.sh
```

Or open `index.html` directly in a browser.

## Architecture

**Single-file architecture**: Everything in `index.html`:
- HTML structure
- Embedded CSS (in `<style>` block)
- Embedded JavaScript (in `<script>` block)

**Two modes**:
1. **Smart Matching**: Participants enter name, interests, and gift ideas. Algorithm matches givers to receivers based on compatibility scores.
2. **Simple Mode**: Random derangement (original functionality preserved)

**Key algorithms**:
- `calculateMatchScore()`: Scores giver-receiver pairs by comparing giver's gift ideas to receiver's interests using substring similarity
- `findOptimalAssignment()`: Greedy algorithm with multiple attempts to find high-scoring valid derangement
- `generateDerangement()`: Fisher-Yates shuffle with validation for simple random mode

**Data flow**:
- Participants stored in `participants[]` array with `{id, name, interests[], giftIdeas[]}`
- Assignments stored in `currentAssignments[]` with match scores and explanation tags
- Shareable via URL parameter `?d=` (base64 encoded JSON)

**No build process required** - static HTML/CSS/JS only.
