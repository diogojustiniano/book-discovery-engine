# Book Discovery Engine

A smart book recommendation generator that helps you find your next great read based on what you loved (and didn't love) about your last book.

## Features

- 🎯 Smart recommendations based on your preferences
- 📚 Curated database of popular and critically acclaimed books
- 🔄 Replace recommendations you've already read
- 📝 Search history to revisit previous searches
- 🎲 "Surprise Me" mode for unexpected discoveries
- 🛒 Direct links to Amazon UK for purchasing
- 📱 Fully responsive mobile-friendly design

## Quick Deploy to Vercel (Easiest)

1. Create a free account at [vercel.com](https://vercel.com)
2. Install Vercel CLI: `npm install -g vercel`
3. Navigate to the project folder in your terminal
4. Run: `vercel`
5. Follow the prompts (just press Enter for defaults)
6. Your site will be live in ~60 seconds!

## Deploy to Netlify (Alternative)

1. Create a free account at [netlify.com](https://netlify.com)
2. Drag and drop the entire project folder into Netlify's web interface
3. Or use Netlify CLI:
   ```bash
   npm install -g netlify-cli
   netlify deploy
   ```

## Local Development

```bash
# Install dependencies
npm install

# Run development server
npm run dev

# Build for production
npm run build
```

## How to Use

1. Enter a book title and author you recently enjoyed
2. Describe what you liked about it (optional but recommended)
3. Describe what you didn't like (optional)
4. Click "Get Recommendations"
5. Browse your personalized recommendations
6. Mark books as "Already Read" to get replacements
7. Click the Amazon UK button to purchase

## Customization

The book database is located in `src/App.jsx` under the `BOOK_DATABASE` constant. You can add more books by following the existing format:

```javascript
{
  title: "Book Title",
  author: "Author Name",
  genres: ["Genre1", "Genre2"],
  difficulty: "Easy|Moderate|Challenging",
  themes: ["Theme1", "Theme2"],
  amazonSearch: "book+title+author+name"
}
```

## Technologies Used

- React 18
- Vite
- Tailwind CSS
- Lucide React (icons)

## License

Free to use and modify for personal projects!

---

Made with ❤️ for book lovers
