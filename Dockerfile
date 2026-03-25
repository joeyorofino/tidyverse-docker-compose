FROM rocker/tidyverse:latest

# Install additional system dependencies for bioinformatics packages
RUN apt-get update && apt-get install -y \
    libxml2-dev \
    libssl-dev \
    libcurl4-openssl-dev \
    libgit2-dev \
    libhdf5-dev \
    libgsl-dev \
    libudunits2-dev \
    libgdal-dev \
    libproj-dev \
    libglpk40 \
    && rm -rf /var/lib/apt/lists/*

# Install BiocManager first
RUN R -e "install.packages('BiocManager', repos='https://cran.rstudio.com/')"

# Install popular Bioconductor packages
RUN R -e "BiocManager::install(c( \
    'DESeq2', \
    'GenomicRanges', \
    'GenomicFeatures', \
    'rtracklayer', \
    'biomaRt' \
    ), ask=FALSE, update=FALSE)"

# Install additional plotting packages
RUN R -e "install.packages(c( \
    'plotly', \
    'patchwork', \
    'cowplot', \
    'pheatmap', \
    'ComplexHeatmap', \
    'viridis', \
    'RColorBrewer' \
    ), repos='https://cran.rstudio.com/')"

# Install other popular bioinformatics tools
RUN R -e "install.packages(c( \
    'Seurat', \
    'data.table', \
    'dtplyr' \
    ), repos='https://cran.rstudio.com/')"
