"""Pobiera zbiory orzeczen z Hugging Face do data/hf_orzeczenia/<owner>__<name>/ (wznawialnie, Refs #45)."""
import sys
from pathlib import Path
from huggingface_hub import snapshot_download, HfApi

ROOT = Path(__file__).resolve().parent.parent / "data" / "hf_orzeczenia"
LIMIT = 60 * 10**9
# repo -> wzorce plikow (None = calosc); pyg_*.pt pominiete decyzja koordynatora
ZBIORY = {
    "JuDDGES/pl-court-graph": ["README.md", "data/judgment_graph.json", "assets/*"],
    "overthelex/pl-court-decisions": None,
}

def main():
    api = HfApi()
    total = 0
    for repo, pat in ZBIORY.items():
        info = api.dataset_info(repo, files_metadata=True)
        import fnmatch
        files = [s for s in info.siblings if pat is None or any(fnmatch.fnmatch(s.rfilename, p) for p in pat)]
        total += sum(s.size or 0 for s in files)
    if total > LIMIT:
        print(f"Przekroczony pulap: {total/1e9:.1f} GB > 60 GB", flush=True)
        return 1
    for repo, pat in ZBIORY.items():
        dest = ROOT / repo.replace("/", "__")
        dest.mkdir(parents=True, exist_ok=True)
        print("pobieram", repo, flush=True)
        snapshot_download(repo_id=repo, repo_type="dataset", local_dir=str(dest),
                          allow_patterns=pat, max_workers=4)
        print("gotowe", repo, flush=True)
    return 0

if __name__ == "__main__":
    sys.exit(main())
