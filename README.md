# Offline Operations Management AI Tutor

A free, private study helper that runs **on your own laptop**. Upload your Operations Management and Supply Chain books and chapter slides, then ask questions about them. After setup it works **without internet**.

It combines two free tools:

- **[Ollama](https://ollama.com)** runs the AI model on your computer.
- **[AnythingLLM Desktop](https://anythingllm.com)** lets you upload your books and PPTs and chat with them.

## What it can and can't do

| It can | It can't |
|---|---|
| Answer from your uploaded books and slides | Search the internet while offline |
| Explain concepts, definitions and formulas in simple words | Know anything newer than the model's training |
| Walk through case-style questions | Guarantee correct numericals. Always check calculations against your book |
| Work offline after the first setup | Read scanned pages or images well (use text-based PDFs) |

A small local model is weaker than online AI tools. Treat its answers as a study aid, not a final authority.

## What you need

- Windows 10 or 11
- About 20 GB free disk space
- Internet **only for setup** (about 7 GB of downloads)
- Recommended hardware:

| Your laptop | Choose |
|---|---|
| NVIDIA graphics card with 8 GB or more, and 16 GB RAM | `qwen3.5:9b` (better answers) |
| No NVIDIA card, or 8 GB RAM | `qwen3.5:4b` (lighter and faster) |

To check: press **Ctrl + Shift + Esc**, open the **Performance** tab, and look at Memory and GPU.

## Quick start

1. **Download and unzip** this folder.
2. **Double-click `1_setup_local_ai.bat`.** Choose the model for your laptop. It installs Ollama (if needed) and downloads the model. Keep the window open until it finishes.
3. **Double-click `2_check_setup.bat`.** It should show that Ollama is installed, running, and that your model is listed.
4. **Install AnythingLLM Desktop** from [anythingllm.com](https://anythingllm.com). If it asks about downloading "Meeting Assistant" models, click **No**. You don't need them.
5. **Connect AnythingLLM to Ollama.** Go to **Settings → AI Providers → LLM**:
   - Provider: **Ollama**
   - Ollama Base URL: type `http://127.0.0.1:11434` (or click **Auto-Detect**). The grey text in the box is only a placeholder, so the field must actually be filled in.
   - Ollama Model: pick the model you downloaded.
   - Click **Save changes**. The model isn't stored until you do.
6. **Create a workspace** called `Operations Management`.
7. **Upload your files.** Click the upload icon, add one chapter first, select it, click **Move to Workspace**, then **Save and Embed**.
8. **Ask a question**, for example: `Summarise the main concepts in this chapter.`

The first answer can take a minute or two while the model loads into memory. Later answers are faster.

## Test that it really works offline

Once step 8 works, turn off Wi-Fi (and unplug Ethernet), then ask another question. If it still answers, everything is running locally.

## Tips for better answers

- **Name the chapter or topic** in your question: "From the Inventory chapter, explain EOQ with an example."
- **Ask one question at a time.**
- Use **text-based PDFs**. Save PPTs as PDF first.
- Start with one or two chapters, check the answers, then add the rest.
- For numericals, ask for **step-by-step working** and verify it against your book.
- Close heavy apps (browsers, Discord) before you start so the model has enough memory.
- Add more files over time. See `RESOURCES.md` for free textbooks.

More ideas are in `SAMPLE_QUESTIONS.md`.

## If something goes wrong

See `TROUBLESHOOTING.md`. It covers the empty model dropdown, the "model is required" error, slow answers and more.

## Files in this package

| File | Purpose |
|---|---|
| `1_setup_local_ai.bat` | Installs Ollama and downloads the model |
| `2_check_setup.bat` | Checks Ollama and lists installed models |
| `3_download_smaller_model.bat` | Downloads the lighter 4B model if the 9B is too slow |
| `TROUBLESHOOTING.md` | Fixes for common errors |
| `SAMPLE_QUESTIONS.md` | Example questions to try |
| `RESOURCES.md` | Free textbooks and learning resources |
| `PUBLISHING_TO_GITHUB.md` | How to share this package on GitHub |

## Important notes

- **Don't share copyrighted books or slides publicly.** Keep your own study files on your computer only.
- The `.bat` files are plain text. Open one in Notepad to see exactly what it does before running it.
- Model names and sizes change over time. If a download fails, check [ollama.com/library](https://ollama.com/library) for current names.

## License

MIT. See `LICENSE`.
