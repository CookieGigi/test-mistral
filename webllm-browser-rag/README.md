# webllm-browser-rag — full RAG in the browser

A retrieval-augmented generation app that runs **entirely in the browser** — no
server, no API keys. Every stage of the RAG pipeline uses browser capabilities:

| Stage | Plan | Browser capability |
| --- | --- | --- |
| Ingestion | load documents (files, paste, URLs) | File System Access API / drag & drop |
| Chunking | split documents into passages | plain JS |
| Embedding | vectorize passages locally | transformers.js (WebGPU/WASM) |
| Vector store | persist + search passages | IndexedDB |
| Generation | answer grounded in retrieved context | [WebLLM](https://github.com/mlc-ai/web-llm) (WebGPU) |
| Caching | model weights + embeddings across sessions | Cache API / IndexedDB |

## Status

**Skeleton only.** Structure, tooling and repo wiring are in place; no pipeline
code yet.

## Develop

```bash
npm install
npm run dev      # local dev server
npm run build    # typecheck + production build to dist/
```

Deployed at `/rag/` on GitHub Pages (assembled by
`.github/workflows/deploy-pages.yml`, sibling of `/loop/` and `/canvas/`).
