# Optimized embedding models

This repository mirrors only the files needed to load selected embedding models with `@huggingface/transformers` from GitHub-only environments.

The ONNX files are stored as Git-friendly chunks below `_model_chunks/` because GitHub rejects regular Git blobs larger than 100 MB and Git LFS may not be available in some restricted environments.

## Restore ONNX files after clone

Run this once after cloning:

```powershell
.\restore-models.ps1
```

The script rebuilds each quantized ONNX file into its expected location:

```text
_models/<owner>/<model>/onnx/model_quantized.onnx
```

## Included models

- `_models/Xenova/paraphrase-multilingual-MiniLM-L12-v2`
- `_models/Xenova/multilingual-e5-base`
- `_models/onnx-community/gte-multilingual-base`
- `_models/Xenova/bge-m3`

Only the quantized ONNX variant is included:

```text
onnx/model_quantized.onnx
```

Full precision ONNX variants were intentionally omitted to reduce storage and download size.
