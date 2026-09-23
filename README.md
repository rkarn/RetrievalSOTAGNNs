# STaR: Synthesis-Transformation-Aware Retrieval for Functional Similarity Search in Circuit GNNs

This repository contains the source code, Jupyter notebooks, resynthesis flows, training scripts, and evaluation utilities for **STaR: Synthesis-Transformation-Aware Retrieval for Functional Similarity Search in Circuit GNNs**.

## [Supplementary document](Supplementary_Document.pdf) provide additional results that were omitted in the main paper due to space constraints. It also contains the results from the Anonymous ASPDAC 2027 paper titled "Functionality-Aware Is Not Synthesis-Invariant: An End-to-End Audit of Circuit-GNN Representations" that are referred to in the paper. 

STaR studies whether circuit graph neural network (GNN) representations remain discriminative when a gate-level netlist is transformed by function-preserving synthesis. The core retrieval task is simple: given a transformed query netlist, rank a gallery of original netlists so that the correct source circuit appears near the top. This makes synthesis robustness measurable through whole-netlist retrieval metrics rather than only through native task accuracy, node-level prediction quality, or pairwise similarity.

At inference time, STaR is structure-only. It does not require simulation, truth-table generation, or formal equivalence checking to score a query against the gallery.

---

## Supported Circuit-GNN Pipelines

The repository supports reproduction and STaR adaptation for the following circuit-GNN and hardware-security works:

1. **GNN-RE**
2. **GNN4IP**
3. **AppGNN**
4. **TrojanSAINT**
5. **DeepGate**
6. **DeepGate2**
7. **DeepGate3**
8. **FGNN2**
9. **NetlistGNN / CircuitGNN**
10. **PolarGate**

Each work has a dedicated training notebook of the form:

```text
Resynthesis_training/Resynthesis_training_<WORK>.ipynb
```

Examples:

```text
Resynthesis_training/Resynthesis_training_GNN-RE.ipynb
Resynthesis_training/Resynthesis_training_GNN4IP.ipynb
Resynthesis_training/Resynthesis_training_AppGNN.ipynb
Resynthesis_training/Resynthesis_training_TrojanSAINT.ipynb
Resynthesis_training/Resynthesis_training_DeepGATE.ipynb
Resynthesis_training/Resynthesis_training_DeepGATE2.ipynb
Resynthesis_training/Resynthesis_training_DeepGATE3.ipynb
Resynthesis_training/Resynthesis_training_FGNN2.ipynb
Resynthesis_training/Resynthesis_training_NetlistGNN.ipynb
Resynthesis_training/Resynthesis_training_PolarGATE.ipynb
```

---

## Repository Layout

A typical checkout is organized as follows:

```text
Retrieval_Known_GNN_Works/
├── README.md
├── Supplementary_Document.pdf
├── Compare_encoder_time.ipynb
├── Compute_cost.ipynb
├── Hyperparameter_tuning_loss_impact.ipynb
├── Practical_robustness.ipynb
├── STaR vs ExhaustiveCheck.ipynb
│
├── Resynthesis_dataset_generation/
│   ├── GNN-RE.ipynb
│   ├── Resynthesis_GNN-RE_datasets.ipynb
│   ├── Resynthesis_GNN4IP_datasets.ipynb
│   ├── Resynthesis_AppGNN_datasets.ipynb
│   ├── Resynthesis_DeepGate_datasets.ipynb
│   ├── Resynthesis_DeepGate2_datasets.ipynb
│   ├── Resynthesis_DeepGate3_datasets.ipynb.ipynb
│   ├── Resynthesis_FGNN2_datasets.ipynb
│   ├── Resynthesis_NetlistGNN_datasets.ipynb
│   └── Resynthesis_PolarGate_datasets.ipynb
│
├── Resynthesis_training/
│   ├── Resynthesis_TrojanSAINT_datasets.ipynb
│   ├── Resynthesis_training_GNN-RE.ipynb
│   ├── Resynthesis_training_GNN4IP.ipynb
│   ├── Resynthesis_training_AppGNN.ipynb
│   ├── Resynthesis_training_TrojanSAINT.ipynb
│   ├── Resynthesis_training_DeepGATE.ipynb
│   ├── Resynthesis_training_DeepGATE2.ipynb
│   ├── Resynthesis_training_DeepGATE3.ipynb
│   ├── Resynthesis_training_FGNN2.ipynb
│   ├── Resynthesis_training_NetlistGNN.ipynb
│   └── Resynthesis_training_PolarGATE.ipynb
│
└── STaR_budget_cost_hyperparameterTuning_robustness/
    ├── _star_budgeted_ec/
    ├── _star_budgeted_ec_v2/
    ├── _star_budgeted_ec_v3/
    ├── _star_budgeted_ec_v4/
    ├── _star_cost_comparison/
    ├── _star_full_gallery_cost/
    ├── _star_full_gallery_cost_final/
    ├── _star_full_gallery_cost_final_v4/
    ├── _star_full_gallery_cost_v2/
    ├── _star_hparam_sensitivity/
    ├── _star_practical_robustness_v2/
    ├── _star_practical_robustness_v2_all10/
    └── _star_proxy_budgeted_verification/
```

The older `Resynthesis_dataset_generation/Resynthesis_<WORK>_datasets.ipynb` notebooks reproduce the original parsing, test-set resynthesis, and diagnostic evaluation flow (with `Resynthesis_training/Resynthesis_TrojanSAINT_datasets.ipynb` retained in the `Resynthesis_training/` directory). The newer `Resynthesis_training/Resynthesis_training_<WORK>.ipynb` notebooks implement the full STaR training workflow over all available netlists.

---

## Repository-Level Analysis and Evaluation Notebooks

The repository-level analysis and evaluation notebooks are located at:

```text
Compare_encoder_time.ipynb
Compute_cost.ipynb
Hyperparameter_tuning_loss_impact.ipynb
Practical_robustness.ipynb
STaR vs ExhaustiveCheck.ipynb
```

Their generated budget, cost, hyperparameter-sensitivity, and robustness artifacts are organized under:

```text
STaR_budget_cost_hyperparameterTuning_robustness/
```

---

## STaR Transformation Set

The training notebooks use the following reported transformation set:

| Paper name | Description |
|---|---|
| `Original` | Original source netlist copied without modification |
| `ABC-rewrite` | Generic ABC rewrite outcome used to represent the generic rewrite family |
| `AON` | AND/OR/NOT gate-set mapping |
| `AOXN` | AND/OR/XOR/NOT gate-set mapping |
| `NAND` | NAND/NOT-oriented gate-set mapping |
| `Lib-A` | Library mapping optimized for area |
| `Lib-D` | Library mapping optimized for delay |
| `LUT4` | LUT4 mapping |
| `LUT6` | LUT6 / ABC9 mapping |

The common STaR split used in the training notebooks is:

| Split | Transformations |
|---|---|
| Training | `Original`, `ABC-rewrite`, `AON`, `NAND`, `Lib-D` |
| Validation | `LUT6` |
| Held-out test | `AOXN`, `Lib-A`, `LUT4` |

The held-out rows reported in the paper are therefore:

```text
AOXN
Lib-A
LUT4
All
```

where `All` aggregates the held-out test queries across `AOXN`, `Lib-A`, and `LUT4`.


The cell-level outputs of the repository-level analysis notebooks are collected under `STaR_budget_cost_hyperparameterTuning_robustness/` rather than being mixed with the work-specific training artifacts. In particular, `Compare_encoder_time.ipynb` contains the encoder-inference cost analysis for the evaluated pipelines; `Compute_cost.ipynb` measures full-gallery STaR ranking and exhaustive CEC cost; `Hyperparameter_tuning_loss_impact.ipynb` evaluates the STaR loss weights, temperature, score-fusion settings, and their retrieval sensitivity; `Practical_robustness.ipynb` evaluates robustness to internal-wire renaming, PI/PO renaming, port-order shuffling, and assignment rewriting; and `STaR vs ExhaustiveCheck.ipynb` studies budgeted/top-\(K\) formal verification and the cost of using STaR to pre-filter candidates before CEC. These notebooks and their location are also listed in the repository-level analysis section above. :contentReference[oaicite:0]{index=0}

Their generated artifacts are retained in the corresponding subdirectories of `STaR_budget_cost_hyperparameterTuning_robustness/`, including `_star_budgeted_ec/`, `_star_budgeted_ec_v2/`, `_star_budgeted_ec_v3/`, `_star_budgeted_ec_v4/`, and `_star_proxy_budgeted_verification/` for budgeted verification experiments; `_star_cost_comparison/`, `_star_full_gallery_cost/`, `_star_full_gallery_cost_v2/`, `_star_full_gallery_cost_final/`, and `_star_full_gallery_cost_final_v4/` for computational-cost measurements; `_star_hparam_sensitivity/` for hyperparameter-sensitivity results; and `_star_practical_robustness_v2/` and `_star_practical_robustness_v2_all10/` for the practical naming/interface robustness experiments. These folders preserve the CSV summaries, detailed per-query results, timing outputs, intermediate experiment artifacts, and other files produced by the respective notebook cells. :contentReference[oaicite:1]{index=1}

---

## Training Notebook Workflow

Each `Resynthesis_training/Resynthesis_training_<WORK>.ipynb` notebook follows the same high-level structure.

### Cell 1: Resynthesize All Netlists

Cell 1 generates all reported STaR resynthesis outcomes for the available source netlists of that work.

Typical output folders include:

```text
<WORK>/<work>_functional_retrieval/star_resynthesized_netlists_reported8/
```

or, for GNN-RE:

```text
GNN-RE/Netlist_to_graph/STaR_Resynthesized_Datasets_Reported8/Interconnected-Modules/
```

A successful Cell 1 creates one folder per reported outcome:

```text
Original/
ABC-rewrite/
AON/
AOXN/
NAND/
Lib-A/
Lib-D/
LUT4/
LUT6/
```

Common Cell 1 outputs include:

```text
*_resynthesis_manifest.csv
*_resynthesis_completion_summary.csv
*_resynthesis_failures.csv
*_resynthesis_diversity_summary.csv
_logs/
_libs/
_normalized_sources/
```

### Cell 2: Diagnostic Checks and Statistics

Cell 2 verifies resynthesis coverage and consistency.

Typical checks include:

- expected number of source identities;
- generated netlist count per transformation;
- missing source/transformation pairs;
- duplicate source/transformation pairs;
- manifest consistency;
- source-name consistency across transformations;
- optional diversity summaries;
- optional structural statistics.

A successful Cell 2 run should show that every selected source identity exists for every reported transformation.

### Cell 3: Native-Style Training with Resynthesized Netlists

Cell 3 trains or evaluates the method using the native architecture, graph abstraction, and training assumptions of the corresponding work, but now using the STaR resynthesized netlists.

This cell establishes the native-style STaR baseline.

Typical outputs include:

```text
star_native_<work>_cell3/
├── parsed_graphs/
├── *_graph_metadata.csv
├── *_parse_failures.csv
├── *_training_history.csv
├── *_eval_summary.csv
├── retrieval_metrics/
│   ├── *_retrieval_summary.csv
│   └── *_retrieval_details.csv
├── models/
└── *_manifest.json
```

The native-style objective depends on the original work. Examples include:

- graph or node classification for GNN-RE, AppGNN, and TrojanSAINT;
- pairwise IP/source classification for GNN4IP;
- node-probability prediction and functionality-aware embedding losses for DeepGate-family models;
- functionality-aware contrastive learning for FGNN2;
- signed-edge probability learning for PolarGate;
- prediction or regression-style objectives for NetlistGNN/CircuitGNN.

### Cell 4 and Later: Custom STaR Training

Cell 4 and later cells train custom STaR-adapted models and scoring functions. These cells are used to inspect whether stronger source-equivalence objectives, enhanced features, descriptor models, or retrieval-specific GNN architectures improve held-out retrieval.

Depending on the work, custom cells may include:

- enhanced graph descriptors;
- relation-aware GNNs;
- signed-edge message passing;
- source-aware contrastive losses;
- supervised contrastive learning;
- prototype alignment;
- pairwise retrieval heads;
- descriptor ensembles;
- validation-tuned score fusion;
- memory-safe descriptor-only variants;
- scoring-only post-processing cells that do not retrain the model.

Typical custom outputs include:

```text
star_custom_<work>_cell4/
star_custom_<work>_cell4_v2_sigfast/
star_enhanced_<work>_cell4_lite_descriptor/
```

with files such as:

```text
*_custom_retrieval_summary.csv
*_custom_retrieval_details.csv
*_descriptor_only_retrieval_summary.csv
*_gnn_only_retrieval_summary.csv
*_pair_eval_summary.csv
*_eval_summary.csv
*_embeddings.npz
*_embedding_metadata.csv
*_manifest.json
models/
retrieval_metrics/
```

The paper reports the best valid held-out test-set configuration for each method.

---

## Notebook Mapping by Work

| Work | Main training notebook | Notes |
|---|---|---|
| GNN-RE | `Resynthesis_training/Resynthesis_training_GNN-RE.ipynb` | Generates and trains on the GNN-RE reported STaR netlists. |
| GNN4IP | `Resynthesis_training/Resynthesis_training_GNN4IP.ipynb` | Reuses the GNN-RE resynthesized dataset because GNN4IP uses the same source netlist family. |
| AppGNN | `Resynthesis_training/Resynthesis_training_AppGNN.ipynb` | Resynthesizes all AppGNN netlists and evaluates native/custom AppGNN-style retrieval. |
| TrojanSAINT | `Resynthesis_training/Resynthesis_training_TrojanSAINT.ipynb` | Includes robust resynthesis handling and sampling-style native training. |
| DeepGate | `Resynthesis_training/Resynthesis_training_DeepGATE.ipynb` | Uses the reproduced DeepGate setup; may use the DeepGate2 dataset fallback. |
| DeepGate2 | `Resynthesis_training/Resynthesis_training_DeepGATE2.ipynb` | Resynthesizes and trains on the DeepGate2 dataset. |
| DeepGate3 | `Resynthesis_training/Resynthesis_training_DeepGATE3.ipynb` | Reuses DeepGate2-style dataset artifacts where appropriate. |
| FGNN2 | `Resynthesis_training/Resynthesis_training_FGNN2.ipynb` | Supports balanced identity selection for memory-safe training. |
| NetlistGNN / CircuitGNN | `Resynthesis_training/Resynthesis_training_NetlistGNN.ipynb` | Uses NetlistGNN/CircuitGNN-style graph construction and descriptor-enhanced retrieval. |
| PolarGate | `Resynthesis_training/Resynthesis_training_PolarGATE.ipynb` | Uses signed AIG-style graph data and PolarGate-style probability/signed-edge supervision. |

---

## Recommended Execution Order

Run notebooks from the repository root:

```bash
cd /path/to/Retrieval_Known_GNN_Works
jupyter notebook
```

Then open the desired notebook:

```text
Resynthesis_training/Resynthesis_training_<WORK>.ipynb
```

Run cells in order:

1. Cell 1: generate all reported STaR resynthesis outcomes;
2. Cell 2: verify resynthesis coverage and diagnostics;
3. Cell 3: train/evaluate the native-style model;
4. Cell 4 and later: train custom STaR models or run scoring-only post-processing.

For example:

```text
Resynthesis_training/Resynthesis_training_DeepGATE3.ipynb
```

Expected flow:

```text
Cell 1 -> Cell 2 -> Cell 3 -> Cell 4 -> optional post-processing cells
```

---

## Environment Requirements

The notebooks were developed with Python, PyTorch, PyTorch Geometric, Yosys, and ABC.

Recommended Python packages:

```bash
pip install numpy pandas scipy scikit-learn matplotlib networkx tqdm
pip install torch
pip install torch-geometric
```

Install PyTorch and PyTorch Geometric according to the CUDA and Python versions of your machine.

The resynthesis cells require:

- Python 3.9 or newer;
- Jupyter Notebook or JupyterLab;
- Yosys;
- ABC;
- PyTorch;
- PyTorch Geometric.

Many notebooks expect a local Yosys binary such as:

```text
/home/rrk307/yosys/yosys
```

If your Yosys binary is installed elsewhere, update the relevant notebook variable:

```python
YOSYS_BIN = "/path/to/yosys"
```

or edit:

```python
YOSYS_BIN_CANDIDATES = [
    "/path/to/yosys",
]
```

Check your Yosys installation with:

```bash
yosys -V
```

or:

```bash
/home/rrk307/yosys/yosys -V
```

---

## Common Output Directories

Each work writes outputs inside a work-specific `*_functional_retrieval` directory.

Examples:

```text
GNN-RE/Netlist_to_graph/STaR_Resynthesized_Datasets_Reported8/Interconnected-Modules/
GNN4IP/gnn4ip_functional_retrieval/
AppGNN/appgnn_functional_retrieval/
TrojanSAINT/trojansaint_functional_retrieval/
DeepGate/deepgate_functional_retrieval/
DeepGate2/deepgate2_functional_retrieval/
DeepGate3/deepgate3_functional_retrieval/
FGNN2/fgnn2_functional_retrieval/
NetlistGNN/netlistgnn_functional_retrieval/
PolarGate/polargate_functional_retrieval/
```

Common subfolders include:

```text
raw_graph_data/
star_resynthesized_netlists_reported8/
star_native_<work>_cell3/
star_custom_<work>_cell4/
star_custom_<work>_cell4_v2_sigfast/
retrieval_metrics/
models/
parsed_graphs/
```

---

## Key Result Files

The most important files are the native/custom evaluation summaries and retrieval summaries.

### Native-style Cell 3 files

```text
star_native_<work>_cell3/*_eval_summary.csv
star_native_<work>_cell3/retrieval_metrics/*_retrieval_summary.csv
star_native_<work>_cell3/retrieval_metrics/*_retrieval_details.csv
```

### Custom Cell 4 files

```text
star_custom_<work>_cell4/*_eval_summary.csv
star_custom_<work>_cell4/retrieval_metrics/*_custom_retrieval_summary.csv
star_custom_<work>_cell4/retrieval_metrics/*_custom_retrieval_details.csv
star_custom_<work>_cell4/*_embeddings.npz
star_custom_<work>_cell4/*_manifest.json
```

### Descriptor-only and scoring-only files

Some works use descriptor-only or retuned scoring summaries. These may include:

```text
*_DESCRIPTOR_FINAL_retrieval_summary.csv
*_RETUNED_FUSION_retrieval_summary.csv
*_SCORING_METHOD_COMPARISON.csv
*_descriptor_only_retrieval_summary.csv
*_signature_only_retrieval_summary.csv
```

When multiple variants exist, use the best validated held-out result reported by the notebook.

---

## Metrics

STaR uses original netlists as gallery entries and transformed netlists as queries.

Main retrieval metrics:

| Metric | Meaning | Direction |
|---|---|---|
| `R@1` | Fraction of queries whose correct original source is ranked first | Higher is better |
| `R@5` | Fraction of queries whose correct source appears in the top 5 | Higher is better |
| `R@10` | Fraction of queries whose correct source appears in the top 10 | Higher is better |
| `MRR` | Mean reciprocal rank of the correct source | Higher is better |
| `MedianRank` / `Med.` | Median rank of the correct source | Lower is better |
| `MeanRank` / `Mean` | Mean rank of the correct source | Lower is better |

Classification-oriented works additionally report:

```text
accuracy
precision
recall
F1
confusion matrix
classification report
```

Embedding-oriented works report method-specific diagnostics, such as:

- prediction mean and standard deviation;
- probability prediction RMSE;
- correlation;
- transformed-to-original cosine similarity;
- L2 displacement;
- true-source similarity;
- best-negative similarity;
- similarity margin;
- fraction of queries where the true source outranks every negative.

---

## Paper Table Mapping

The paper reports two main post-training result tables.

### Classification-oriented pipelines

Classification-oriented pipelines:

- GNN-RE
- GNN4IP
- TrojanSAINT
- AppGNN

Rows:

```text
AOXN
Lib-A
LUT4
All
```

Columns:

```text
Acc., Prec., Rec., F1, R@1, R@5, R@10, MRR, Med., Mean
```

### Embedding-oriented pipelines

Embedding-oriented pipelines:

- DeepGate
- DeepGate2
- DeepGate3
- FGNN2
- PolarGate
- NetlistGNN / CircuitGNN

Rows:

```text
AOXN
Lib-A
LUT4
All
```

Columns:

```text
method-specific diagnostics, R@1, R@5, R@10, MRR, Med., Mean
```

---

## Dataset Reuse Notes

### GNN4IP

GNN4IP uses the same source netlist family as GNN-RE in this repository. Its training notebook therefore reuses the GNN-RE STaR resynthesized netlists instead of regenerating a separate resynthesis dataset.

### DeepGate and DeepGate3

In the reproduced setup, DeepGate and DeepGate3 may reuse DeepGate2 dataset artifacts or DeepGate2-style graph data. The corresponding notebooks include path discovery and fallback logic for this case.

### FGNN2

FGNN2 can use a large pretraining dataset. For memory-safe training, the notebook may select a balanced subset of source identities while ensuring coverage across the reported STaR transformations.

### TrojanSAINT

TrojanSAINT includes robust handling for Verilog extraction, inferred leaf-cell models, and fallback resynthesis strategies. The notebook writes detailed manifest and failure summaries.

---

## Reproducing the Paper Results

A typical reproduction workflow is:

1. Clone or place all original circuit-GNN repositories under the repository root.
2. Install Python, PyTorch, PyTorch Geometric, Yosys, and ABC.
3. Open the relevant `Resynthesis_training/Resynthesis_training_<WORK>.ipynb` notebook.
4. Run Cell 1 to generate all reported STaR transformations.
5. Run Cell 2 to verify resynthesis coverage.
6. Run Cell 3 to obtain the native-style baseline.
7. Run Cell 4 and later cells to obtain custom STaR-trained results.
8. Use the best held-out test-set summary for the paper table.

The paper reports the held-out transformations:

```text
AOXN
Lib-A
LUT4
```

and their aggregate:

```text
All
```

---

## Troubleshooting

### Yosys not found

Update the notebook path:

```python
YOSYS_BIN = "/path/to/yosys"
```

or edit:

```python
YOSYS_BIN_CANDIDATES = [
    "/path/to/yosys",
]
```

### ABC or mapping failure

Inspect:

```text
*_resynthesis_failures.csv
*_resynthesis_manifest.csv
_logs/
```

Some notebooks include fallback rewriting or wrapper-generation logic.

### Missing graph identities

Run Cell 2 and inspect:

```text
*_coverage_by_task.csv
*_completion_summary.csv
*_missing*.csv
```

Every selected source identity should exist for every reported transformation before training.

### Kernel dies during training

Use the memory-safe variants included in Cell 4 or later cells. These usually rely on:

- descriptor-only retrieval;
- smaller batches;
- capped identity subsets;
- cached graph descriptors;
- no repeated reparsing;
- no large all-pairs tensors.

### Rerunning after a crash

Most custom cells write caches and CSV files. If a cell supports resume or caching, it reuses existing artifacts. Otherwise, remove the specific output folder before rerunning that cell.

---

## Clean Rerun

To rerun a specific work from scratch, remove the generated STaR output folders for that work. For example:

```bash
rm -rf AppGNN/appgnn_functional_retrieval/star_resynthesized_netlists_reported8
rm -rf AppGNN/appgnn_functional_retrieval/star_native_appgnn_cell3
rm -rf AppGNN/appgnn_functional_retrieval/star_custom_appgnn_cell4
```

Then rerun the corresponding `Resynthesis_training/Resynthesis_training_<WORK>.ipynb` notebook from Cell 1.

Do not delete the original downloaded repository files unless you intend to reclone them.

---

## Supplementary Material

Additional structural statistics, omitted tables, and extended results are provided in:

```text
Supplementary_Document.pdf
```

---

## Citation

If you use this repository, cite the STaR paper and the corresponding original circuit-GNN works used in your experiment.

```bibtex
@article{star2026retrieval,
  title={STaR: Synthesis-Transformation-Aware Retrieval for Functional Similarity Search in Circuit GNNs},
  author={Anonymous},
  year={2026}
}
```

Also cite the original methods as appropriate:

- GNN-RE
- GNN4IP
- AppGNN
- TrojanSAINT
- DeepGate
- DeepGate2
- DeepGate3
- FGNN2
- NetlistGNN / CircuitGNN
- PolarGate

---

## License and Original Repositories

This repository contains STaR adaptation code, reproduction notebooks, and evaluation scripts. The original circuit-GNN works may have their own licenses, data-use restrictions, and citation requirements. Follow the license and citation terms of each original repository and dataset.

---

## Summary

STaR provides an end-to-end workflow for synthesis-transformation-aware whole-netlist retrieval. The `Resynthesis_training/Resynthesis_training_<WORK>.ipynb` notebooks extend the earlier resynthesis-only evaluation flow by generating all reported transformations, verifying coverage, training native-style baselines, and training custom retrieval models. The final outputs support direct paper-table reporting for both classification-oriented and embedding-oriented circuit-GNN pipelines.
