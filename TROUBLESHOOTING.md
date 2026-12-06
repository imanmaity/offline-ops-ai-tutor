# Troubleshooting

## The "Ollama Model" dropdown is empty or stuck on "loading"

AnythingLLM can't see any models. Work through these in order:

1. **Is the Base URL filled in?** Grey text in the box is only a placeholder. Click **Auto-Detect**, or type `http://127.0.0.1:11434`.
2. **Is Ollama running?** Open a browser and go to `http://127.0.0.1:11434`. You should see "Ollama is running". If not, open **Ollama** from the Start menu and try again.
3. **Is a model downloaded?** Open Command Prompt and run `ollama list`. If the list is empty, run `1_setup_local_ai.bat` (or `ollama pull qwen3.5:9b`) and wait for "success".
4. **Restart AnythingLLM.** Close it completely (also from the system tray near the clock) and reopen it.

## "Could not respond to message: model is required"

AnythingLLM has no model saved.

1. Go to **Settings → AI Providers → LLM**.
2. Pick the model in the **Ollama Model** dropdown.
3. Click **Save changes**.
4. Open your workspace, click the **gear icon → Chat Settings**, and make sure the LLM provider is **System default** (or Ollama with your model). Click **Update workspace**.
5. Start a **new thread** and try again.

## The first answer is very slow

This is normal. The model has to load into memory first, often a minute or two.

- Ollama unloads the model after 5 idle minutes by default, so the next question after a break is slow again.
- Close Chrome, Brave, Discord and other heavy apps to free memory.
- If every answer is slow, switch to the lighter model: run `3_download_smaller_model.bat`, then select `qwen3.5:4b` in AnythingLLM and click **Save changes**.

## The computer freezes or the answer never finishes

Your laptop is probably short of memory for the 9B model. Use the 4B model (`3_download_smaller_model.bat`) and close other apps.

## `1_setup_local_ai.bat` says it can't install Ollama

The script uses `winget`, which isn't on every PC. Install Ollama manually from [ollama.com/download](https://ollama.com/download), then run `1_setup_local_ai.bat` again to download the model.

## The download stops or fails part way

Run the same file again. Ollama resumes where it stopped. Make sure you're online and have enough free disk space.

## Windows warns about running the `.bat` file

Windows warns about downloaded scripts. Open the file in Notepad to check what it does, then choose **More info → Run anyway**.

## The answers don't match my book

- Make sure the file was moved into the workspace and embedded (**Move to Workspace → Save and Embed**).
- Name the chapter or topic in your question.
- Scanned pages and images may not be read. Use text-based PDFs.
- The model can be wrong. Check important answers and all calculations against your book.

## `ollama` isn't recognised in Command Prompt

Close and reopen Command Prompt. If it still fails, use the full path: `"%LOCALAPPDATA%\Programs\Ollama\ollama.exe" list`.
