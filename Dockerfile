FROM rocker/rstudio:4.6.0

# 1. Install system requirements
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    libcurl4-openssl-dev \
    && rm -rf /var/lib/apt/lists/*

# 2. Install renv globally into the system library
RUN R -s -e "install.packages('renv', repos = 'https://cloud.r-project.org')"

WORKDIR /home/rstudio/project

# 3. Copy ONLY renv infrastructure first (ensures Docker caches this layer)
COPY renv.lock renv.lock
COPY .Rprofile .Rprofile
COPY renv/activate.R renv/activate.R
COPY renv/settings.json renv/settings.json

# 4. CRITICAL: Force renv to use the system library instead of a root cache folder
ENV RENV_PATHS_LIBRARY=/usr/local/lib/R/site-library
ENV RENV_CONFIG_CACHE_ENABLED=FALSE

# 5. Restore directly to the system library path
RUN R -s -e "renv::restore(library='/usr/local/lib/R/site-library', prompt = FALSE)"

# 6. Copy code files LAST, explicitly assigning ownership to the rstudio user
COPY --chown=rstudio:rstudio . .

# 7. Secure global and project folder read/write permissions for the rstudio user
RUN chown -R rstudio:rstudio /home/rstudio/project /usr/local/lib/R/site-library
