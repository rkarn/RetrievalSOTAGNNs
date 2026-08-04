## Functionality-Aware Is Not Synthesis-Invariant: An End-to-End Audit of Circuit-GNN Representations

This repository contains the source code and Jupyter notebooks for reproducing and adapting representative circuit graph neural network (GNN) works under a unified **functional similarity retrieval** benchmark. The benchmark evaluates whether existing circuit-GNN representations can retrieve the original circuit from a gallery when the query is a structurally transformed but functionally related resynthesized netlist.

## [Supplementary document](Supplementary_Document.pdf) provide additional results that were omitted in the main paper due to space constraints.

The repository supports benchmarking and reproduction for the following works:

- **GNN-RE**
- **GNN4IP**
- **AppGNN**
- **TrojanSAINT**
- **DeepGate**
- **DeepGate2**
- **DeepGate3**
- **FGNN2**
- **NetlistGNN / CircuitGNN**
- **PolarGate**

The overall flow unifies heterogeneous circuit-GNN repositories into a common Python/Yosys/ABC workflow for dataset parsing, model training or reproduction, test-set resynthesis, resynthesized graph parsing, model evaluation, retrieval evaluation, and graph-statistics extraction.

---

## 1. Repository Structure

The repository contains the following notebooks:

```text
.
├── README.md
├── GNN-RE.ipynb
├── Resynthesis_GNN-RE_datasets.ipynb
├── Resynthesis_GNN4IP_datasets.ipynb
├── Resynthesis_AppGNN_datasets.ipynb
├── Resynthesis_TrojanSAINT_datasets.ipynb
├── Resynthesis_DeepGate_datasets.ipynb
├── Resynthesis_DeepGate2_datasets.ipynb
├── Resynthesis_DeepGate3_datasets.ipynb.ipynb
├── Resynthesis_FGNN2_datasets.ipynb
├── Resynthesis_NetlistGNN_datasets.ipynb
└── Resynthesis_PolarGate_datasets.ipynb
```

Each notebook is designed to be run independently for one reproduced method. The notebooks follow the same high-level structure:

1. **Cell 1:** Parse or load the original dataset, define stable train/validation/test graph names, train or reproduce the model, and save checkpoints.
2. **Cell 2:** Generate 12 Yosys/ABC resynthesis variants for the selected test-set netlists.
3. **Cell 3:** Parse the resynthesized netlists into graph data.
4. **Cell 4:** Evaluate the trained model on original and resynthesized graphs.
5. **Cell 5:** Compute functional-similarity retrieval metrics.
6. **Diagnostic/statistics cells:** Validate retrieval correctness and extract graph-level resynthesis statistics.

---

## 2. Benchmark Goal

Existing circuit-GNN methods are usually evaluated using task-specific metrics such as node classification, IP-pair detection, Trojan detection, congestion prediction, or functionality-aware embedding losses. These metrics do not directly answer whether the learned representation can support whole-netlist functional retrieval under synthesis transformations.

This repository converts each method into a common retrieval protocol:

- The **gallery** contains original test netlists.
- The **queries** contain original or resynthesized versions of the same test identities.
- The model produces graph embeddings or pairwise similarity scores.
- The retrieval system ranks gallery circuits for each query.
- The correct match is the original circuit corresponding to the query identity.

The main retrieval metrics are:

- Recall@1
- Recall@5
- Recall@10
- Mean Reciprocal Rank
- Median Rank
- Mean Rank

---

## 3. Dataset Access

Large third-party datasets are not redistributed directly in this repository. To run the notebooks, download the required datasets from each respective original GNN repository or from the prepared Google Drive dataset bundle.

```text
Google Drive dataset bundle:
https://drive.google.com/file/d/1YkOajjsXqoi-5EUgEQ6bYbEZQ5tzG2Oh/view?usp=sharing
```

After downloading, place each dataset under the corresponding method directory. A typical layout is:

```text
Retrieval_Known_GNN_Works/
├── GNN-RE/
├── GNN4IP/
├── AppGNN/
├── TrojanSAINT/
├── DeepGate/
├── DeepGate2/
├── DeepGate3/
├── FGNN2/
├── NetlistGNN/
└── PolarGate/
```

Most notebooks search for repositories under these default roots:

```python
/home/rrk307/Desktop/rupesh_projects/Retrieval_Known_GNN_Works
/data/desktop/rrk307/rupesh_projects/Retrieval_Known_GNN_Works
```

If your local path is different, update the `PROJECT_ROOT_CANDIDATES` variable near the top of each notebook.

---

## 4. Dataset Notes by Method

| Method | Expected dataset/source location |
|---|---|
| GNN-RE | `GNN-RE/Netlist_to_graph/Circuits_datasets/Interconnected-Modules/` |
| GNN4IP | Adapted GNN4IP-style pairwise flow using available arithmetic-module graph data |
| AppGNN | `AppGNN/Netlist_to_graph/Circuits_datasets/example/` |
| TrojanSAINT | `TrojanSAINT/nets_updated.zip` or extracted TrojanSAINT Verilog netlists |
| DeepGate | Uses the available DeepGate data when present; otherwise falls back to the DeepGate2 dataset |
| DeepGate2 | `DeepGate2/data/train/graphs.npz` and `DeepGate2/data/train/labels.npz` |
| DeepGate3 | Uses the available DeepGate3 data when present; otherwise falls back to the DeepGate2 dataset |
| FGNN2 | `FGNN2/Dataset/pretrain_dataset/` and `FGNN2/Dataset/pretrain_rawdata/` |
| NetlistGNN / CircuitGNN | `NetlistGNN/data/` with processed NetlistGNN/CircuitGNN artifacts such as `superblue19_processed` |
| PolarGate | `PolarGate/AIGDataset/PolarGate_processed/` and, when available, `PolarGate/AIGDataset/PolarGate_raw/` |

Some public repositories do not include all raw synthesizable netlists. In those cases, the notebooks use the closest available processed data or deterministic proxy netlists to enable the same resynthesis and retrieval protocol.

---

## 5. Environment Setup

The notebooks use Python, PyTorch, PyTorch Geometric, Yosys, and ABC.

A typical Python environment is:

```bash
conda create -n circuit_retrieval python=3.10 -y
conda activate circuit_retrieval

pip install numpy pandas scipy scikit-learn matplotlib networkx tqdm
pip install torch torchvision torchaudio
pip install torch-geometric
```

Install `torch` and `torch-geometric` according to your CUDA and PyTorch version if the above generic installation is not suitable.

The resynthesis cells use Yosys and ABC. The notebooks currently assume:

```python
YOSYS_BIN = "/home/rrk307/yosys/yosys"
```

If Yosys is installed elsewhere, update `YOSYS_BIN` in each notebook.

Check Yosys with:

```bash
/home/rrk307/yosys/yosys -V
```

---

## 6. Resynthesis Tasks

The benchmark creates 12 netlist variants for each selected test circuit.

| Task ID | Folder name | Description |
|---|---|---|
| 01 | `01_original` | Original netlist copy |
| 02 | `02_balance` | ABC balancing |
| 03 | `03_rewrite` | ABC rewriting |
| 04 | `04_refactor` | ABC refactoring |
| 05 | `05_deep` | Deeper ABC optimization sequence |
| 06 | `06_gs_and_or_not` | AND/OR/NOT gate-set mapping |
| 07 | `07_gs_and_or_xor_not` | AND/OR/XOR/NOT gate-set mapping |
| 08 | `08_gs_nand_not` | NAND/NOT gate-set mapping |
| 09 | `09_lib_area` | Area-oriented GENLIB mapping |
| 10 | `10_lib_delay` | Delay-oriented GENLIB mapping |
| 11 | `11_lut4` | LUT4 mapping |
| 12 | `12_lut6_abc9` | LUT6 / ABC9-style mapping |

In several reproduced flows, `02_balance`, `03_rewrite`, `04_refactor`, and `05_deep` produce identical structural statistics. In the paper, these can be grouped into a compact row called `ABC-rewrite`. The notebooks still preserve all 12 folders for reproducibility.

---

## 7. Running the Benchmark

Run each notebook independently. The recommended workflow for each notebook is:

1. Run **Cell 1** to parse/load the original dataset, define stable splits, train/reproduce the model, and save checkpoints.
2. Run **Cell 2** to generate 12 resynthesized test-set netlist variants using Yosys/ABC.
3. Run **Cell 3** to parse resynthesized netlists into graph artifacts.
4. Run **Cell 4** to evaluate the reproduced model on original and resynthesized variants.
5. Run **Cell 5** to compute functional-similarity retrieval metrics.
6. Run diagnostics/statistics cells to verify retrieval correctness and extract graph-level resynthesis statistics.

Suggested notebook order:

```text
GNN-RE.ipynb
Resynthesis_GNN-RE_datasets.ipynb
Resynthesis_GNN4IP_datasets.ipynb
Resynthesis_AppGNN_datasets.ipynb
Resynthesis_TrojanSAINT_datasets.ipynb
Resynthesis_DeepGate2_datasets.ipynb
Resynthesis_DeepGate3_datasets.ipynb.ipynb
Resynthesis_DeepGate_datasets.ipynb
Resynthesis_FGNN2_datasets.ipynb
Resynthesis_NetlistGNN_datasets.ipynb
Resynthesis_PolarGate_datasets.ipynb
```

---

## 8. Main Output Structure

Each method writes its results into a method-specific functional retrieval folder.

Examples:

```text
AppGNN/appgnn_functional_retrieval/
TrojanSAINT/trojansaint_functional_retrieval/
DeepGate/deepgate_functional_retrieval/
DeepGate2/deepgate2_functional_retrieval/
DeepGate3/deepgate3_functional_retrieval/
FGNN2/fgnn2_functional_retrieval/
NetlistGNN/netlistgnn_functional_retrieval/
PolarGate/polargate_functional_retrieval/
```

Typical outputs include:

```text
raw_graph_data/
    per_graph_npz/
    raw_graph_metadata.csv
    raw_netlist_mapping.csv
    cell1_split_manifest.json
    cell1_train_graph_names.csv
    cell1_val_graph_names.csv
    cell1_test_graph_names.csv

resynthesized_netlists/
    01_original/
    02_balance/
    03_rewrite/
    04_refactor/
    05_deep/
    06_gs_and_or_not/
    07_gs_and_or_xor_not/
    08_gs_nand_not/
    09_lib_area/
    10_lib_delay/
    11_lut4/
    12_lut6_abc9/
    _logs/
    _libs/
    *_resynthesis_manifest.csv
    *_resynthesis_completion_summary.csv
    *_resynthesis_diversity_summary.csv

resynthesized_graph_data/
    per_graph_npz/
    graph_metadata.csv
    graph_coverage_by_task.csv
    parsed_graph_diversity_summary.csv
    task_gate_type_summary.csv

*_reproduced_model/
    model checkpoint
    training_history.csv
    model_manifest.json

*_resynthesis_model_eval/
    model evaluation summaries
    graph embeddings
    plots

*_resynthesis_retrieval_eval/
    retrieval_summary_*.csv
    retrieval_ranks_*.csv
    retrieval_top*.csv
    graph_embeddings_cache_*.npz
    retrieval_eval_manifest_*.json

*_selected_graph_statistics_all12/
    per_graph_structural_stats.csv
    per_graph_drift_vs_original.csv
    task_structural_summary_all_tasks.csv
    selected_resynthesis_graph_statistics.csv
    selected_resynthesis_graph_statistics_latex_table.tex
```

---

## 9. Retrieval Protocol

For every method, the retrieval protocol is:

1. Use `01_original` versions of the Cell-1 test identities as the gallery.
2. Use original or resynthesized versions of the same identities as queries.
3. Compute graph embeddings or pairwise scores using the reproduced method-specific model.
4. Rank gallery circuits for each query.
5. Report Recall@1, Recall@5, Recall@10, MRR, median rank, and mean rank.

For embedding-based models, retrieval uses cosine similarity between graph embeddings. For GNN4IP, the primary retrieval score is the native learned pairwise `pairhead` score because GNN4IP is a pairwise IP-similarity model. Cosine retrieval is also computed as a secondary diagnostic.

---

## 10. Evaluation Metrics

The model-evaluation metrics depend on the original objective of each method.

For classification-based methods, the evaluation reports:

- Accuracy
- Precision
- Recall
- F1-score

For representation-learning or regression-style methods without valid resynthesized labels, the evaluation reports method-specific representation diagnostics, such as:

- Prediction mean
- Prediction standard deviation
- Cosine similarity to the original embedding
- L2 distance to the original embedding

For FGNN2, the evaluation reports contrastive similarity diagnostics:

- Mean true-original similarity
- Mean best-negative similarity
- True-minus-best-negative margin
- Fraction of queries whose true match beats all negatives

---

## 11. Structural Statistics

The benchmark also extracts graph-level structural statistics for each resynthesis transformation. These statistics explain why certain transformations are easier or harder for retrieval.

The extracted statistics include:

- Nodes
- Edges
- Directed depth
- Average fan-in
- Average fan-out
- Maximum fan-in
- Maximum fan-out
- Graph density
- Weakly connected components
- Node/gate-type entropy
- Gate-composition L1 drift from the original graph
- Raw structural drift from the original graph
- Percentage change in nodes, edges, and depth

Each method-specific statistics cell saves a CSV summary and a LaTeX table.

---

## 12. Diagnostics

Several notebooks include diagnostic checks to verify the retrieval pipeline. These diagnostics inspect:

- Embedding-cache shape and metadata alignment
- Whether original queries retrieve themselves correctly
- Whether saved retrieval ranks match recomputed similarity scores
- Whether repeated metrics are caused by identical resynthesized artifacts
- Whether task-pair graph hashes or structural signatures collapse across transformations

These diagnostics are important because some resynthesis transformations generate identical or near-identical graph artifacts.

---

## 13. Reproduced Methods

| Work | Original task | Adaptation in this benchmark |
|---|---|---|
| GNN-RE | Hardware reverse engineering / module classification | Node classification + graph-embedding retrieval |
| GNN4IP | Hardware IP piracy detection / pairwise similarity | Pairwise classification + pairhead retrieval |
| AppGNN | Gate/module-level classification | Node classification + graph-embedding retrieval |
| TrojanSAINT | Hardware Trojan detection | Trojan-node classification + graph-embedding retrieval |
| DeepGate | Circuit representation learning | Embedding diagnostics + retrieval |
| DeepGate2 | Functionality-aware circuit representation learning | Probability/embedding diagnostics + retrieval |
| DeepGate3 | Scalable circuit representation learning | Probability/embedding diagnostics + retrieval |
| FGNN2 | Functionality-aware contrastive pretraining | Contrastive similarity diagnostics + retrieval |
| NetlistGNN / CircuitGNN | Heterogeneous circuit representation / congestion prediction | Regression/embedding diagnostics + retrieval |
| PolarGate | Polarity-aware AIG representation learning | Probability/embedding diagnostics + retrieval |

---

## 14. Important Notes

- Some public repositories do not include all raw datasets or synthesizable sources.
- DeepGate and DeepGate3 may fall back to the DeepGate2 dataset when their own prepared datasets are unavailable.
- NetlistGNN uses topology-derived proxy Verilog sources when original synthesizable netlists are not available.
- GNN4IP is adapted as a GNN4IP-style pairwise model when the original collected dataset is unavailable.
- Resynthesis can be time-consuming, so most notebooks restrict resynthesis to Cell-1 test identities.
- Full 12-task outputs are preserved even when paper tables group repeated transformations as `ABC-rewrite`.

---

## 15. How to Add a New Circuit-GNN Method

To add another circuit-GNN method:

1. Parse or load the method's original dataset.
2. Save stable train/validation/test graph names.
3. Train or load the method-specific model.
4. Generate the 12 Yosys/ABC resynthesis variants for the test identities.
5. Parse resynthesized netlists into graph artifacts.
6. Evaluate the trained model on every resynthesis task.
7. Compute retrieval metrics using original netlists as the gallery.
8. Run retrieval diagnostics and structural-statistics extraction.

The key requirement is that each circuit must have a stable `graph_label_name`, which aligns the original and resynthesized versions of the same circuit.

---

## 16. Troubleshooting

### Yosys not found

Update the path in the notebook:

```python
YOSYS_BIN = "/path/to/yosys"
```

### Dataset not found

Check that the dataset is placed under the expected method directory, or update:

```python
PROJECT_ROOT_CANDIDATES
```

### Missing raw sources

Some methods ship processed graph data but not synthesizable Verilog or BENCH files. Use the prepared Google Drive dataset bundle or run the method-specific proxy-source generation provided in the notebook.

### Resynthesis failures

Inspect:

```text
resynthesized_netlists/_logs/
*_resynthesis_failures.csv
*_resynthesis_manifest.csv
```

Some notebooks include repair cells for failed resynthesis cases.

### Repeated retrieval values

Repeated retrieval values often indicate that two or more resynthesis transformations produced identical graph artifacts. Check the task-pair identity matrices saved under:

```text
*_selected_graph_statistics_all12/
```

---

## 17. Citation

If you use this repository, please cite the benchmark paper:

```bibtex
@article{functional_retrieval_benchmark,
  title   = {Functional Similarity Retrieval as a Benchmark for Circuit Graph Representation Learning},
  author  = {Anonymous},
  journal = {Under review},
  year    = {2026}
}
```

Please also cite the original papers for the reproduced methods when using their adapted results.

---

## 18. License

This repository is intended for academic research and reproducibility. Individual datasets and third-party repositories may have their own licenses. Please follow the license terms of each original project when downloading or using its dataset.

---

## 19. Acknowledgment

This benchmark builds on public circuit-GNN, hardware-security, and EDA representation-learning repositories. The goal is to provide a common resynthesis-based retrieval protocol so that future circuit-GNN methods can be evaluated under a shared functional-similarity benchmark.
