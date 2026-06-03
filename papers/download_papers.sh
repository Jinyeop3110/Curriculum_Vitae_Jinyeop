#!/bin/bash
# Script to download all publication PDFs with proper names
# Run from the papers/ directory

set -e

echo "Downloading publication PDFs..."

# AI Related Papers

# 1. Blessing of Dimensionality (arXiv 2026)
echo "Downloading: Blessing_of_Dimensionality_2026.pdf"
curl -sL "https://arxiv.org/pdf/2602.00170.pdf" -o "Blessing_of_Dimensionality_2026.pdf"

# 2. KG-R1 - already exists at jinyeop3110.github.io, copy from there or skip
echo "Downloading: KG_R1_2026.pdf"
curl -sL "https://jinyeop3110.github.io/assets/pdf/KG_R1_2026.pdf" -o "KG_R1_2026.pdf"

# 3. EELMA (arXiv 2025)
echo "Downloading: EELMA_Empowerment_2025.pdf"
curl -sL "https://arxiv.org/pdf/2509.22504.pdf" -o "EELMA_Empowerment_2025.pdf"

# 4. Bayesian Optimization LLM (NeurIPS 2025 Workshop)
echo "Downloading: Bayesian_LLM_NeurIPS2025.pdf"
curl -sL "https://openreview.net/pdf?id=x3Y2TwVXwE" -o "Bayesian_LLM_NeurIPS2025.pdf"

# 5. SPOT Benchmark (arXiv 2025)
echo "Downloading: SPOT_Benchmark_2025.pdf"
curl -sL "https://arxiv.org/pdf/2505.11855.pdf" -o "SPOT_Benchmark_2025.pdf"

# 6. ICL Task Vectors (ICML 2025 Spotlight)
echo "Downloading: ICL_TaskVectors_ICML2025.pdf"
curl -sL "https://arxiv.org/pdf/2412.12276.pdf" -o "ICL_TaskVectors_ICML2025.pdf"

# 7. Protein ID Analysis (NeurIPS 2025 Workshop)
echo "Downloading: ProteinID_NeurIPS2025.pdf"
curl -sL "https://openreview.net/pdf?id=r9OUQpwhVo" -o "ProteinID_NeurIPS2025.pdf"

# 8. MethylGPT (bioRxiv 2024)
echo "Downloading: MethylGPT_2024.pdf"
curl -sL "https://www.biorxiv.org/content/10.1101/2024.10.30.621013v1.full.pdf" -o "MethylGPT_2024.pdf"

# 9. Reconciling Scaling Laws (TMLR 2024)
echo "Downloading: Reconciling_ScalingLaws_TMLR2024.pdf"
curl -sL "https://arxiv.org/pdf/2406.12907.pdf" -o "Reconciling_ScalingLaws_TMLR2024.pdf"

# 10. Resource Model (ICLR 2024 Workshop)
echo "Downloading: Resource_Model_ICLR2024.pdf"
curl -sL "https://arxiv.org/pdf/2402.05164.pdf" -o "Resource_Model_ICLR2024.pdf"

# Biophysics Related Papers

# 11. Microbial Coalescence (bioRxiv 2026)
echo "Downloading: Microbial_Coalescence_2026.pdf"
curl -sL "https://www.biorxiv.org/content/10.64898/2026.02.11.704923v1.full.pdf" -o "Microbial_Coalescence_2026.pdf"

# 12. Microcosm Attractors (Research Square 2025)
echo "Downloading: Microcosm_Attractors_2025.pdf"
curl -sL "https://www.researchsquare.com/article/rs-7669527/v1.pdf" -o "Microcosm_Attractors_2025.pdf" || echo "Note: Research Square may require different URL format"

# 13. Antibody Catenation (eLife 2023)
echo "Downloading: Antibody_Catenation_eLife2023.pdf"
curl -sL "https://cdn.elifesciences.org/articles/81646/elife-81646-v1.pdf" -o "Antibody_Catenation_eLife2023.pdf"

# 14. CAR-T Cells (eLife 2020)
echo "Downloading: CART_Cells_eLife2020.pdf"
curl -sL "https://cdn.elifesciences.org/articles/49023/elife-49023-v2.pdf" -o "CART_Cells_eLife2020.pdf"

# 15. Pathogen ID (Light Science & Applications 2022)
echo "Downloading: Pathogen_ID_LSA2022.pdf"
curl -sL "https://www.nature.com/articles/s41377-022-00881-x.pdf" -o "Pathogen_ID_LSA2022.pdf"

echo ""
echo "Download complete! Files saved in: $(pwd)"
echo ""
ls -la *.pdf 2>/dev/null || echo "No PDFs found"
