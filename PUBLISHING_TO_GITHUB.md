# Publishing this package on GitHub

## What to include

- The three `.bat` files
- `README.md`, `TROUBLESHOOTING.md`, `SAMPLE_QUESTIONS.md`, `RESOURCES.md`
- `LICENSE` and `.gitignore`

## What to leave out

- Your **books, chapter PPTs and PDFs**. They are copyrighted, and a public upload can get the repository taken down.
- AnythingLLM workspace or storage folders, which hold your documents and chat history.
- Screenshots showing your name, browser tabs, notifications or other personal details.

## Before you publish

1. Open `LICENSE` and replace `[Your Name]` with your name.
2. Check that no personal files are in the folder.
3. If you can, test the setup on a computer that has neither Ollama nor AnythingLLM. The `.bat` files haven't been tested end to end on a fresh install.

## Upload using the website

1. Sign in at [github.com](https://github.com), or create a free account.
2. Click **+ → New repository**.
3. Name it, for example, `offline-ops-ai-tutor`. Choose **Public**.
4. Leave the README, `.gitignore` and licence options **unticked**, because this package already has them. Click **Create repository**.
5. Click **uploading an existing file**, drag in all the files from the unzipped folder (not the zip itself), and click **Commit changes**.
6. Open the repository page and check that `README.md` displays properly.
7. Copy the repository's address and share it.

## Upload using Git (optional)

```
cd offline-ops-ai-tutor
git init
git add .
git commit -m "Offline Operations Management AI tutor setup"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/offline-ops-ai-tutor.git
git push -u origin main
```

## After publishing

- Add a short description and topics such as `ollama`, `anythingllm`, `operations-management`, `supply-chain`, `study-tool`.
- If someone reports a problem, add the fix to `TROUBLESHOOTING.md`.
