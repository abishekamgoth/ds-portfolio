# ─────────────────────────────────────────────────────────────
# DS Portfolio — Amgoth Abhishek
# Runs all three Data Science notebooks in one container
# Projects: Credit Card Fraud | Customer Churn | Loan Approval
# ─────────────────────────────────────────────────────────────
FROM python:3.10-slim

LABEL maintainer="abhishek.am23@iiits.in"
LABEL description="DS Portfolio: Credit Card Fraud Detection | Customer Churn | Loan Approval Prediction"

# Set working directory
WORKDIR /workspace

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy and install Python dependencies first (layer caching)
COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt

# Copy all project files
COPY . .

# Expose Jupyter port
EXPOSE 8888

# Start Jupyter Notebook
CMD ["jupyter", "notebook", \
     "--ip=0.0.0.0", \
     "--port=8888", \
     "--no-browser", \
     "--allow-root", \
     "--NotebookApp.token=''", \
     "--NotebookApp.password=''", \
     "--notebook-dir=/workspace"]
