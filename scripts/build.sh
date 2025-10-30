#!/bin/bash

# Build script for company-specific resumes
# Usage: ./build.sh [company-name]

if [ $# -eq 0 ]; then
    echo "Usage: $0 <company-name>"
    echo "Example: $0 google"
    exit 1
fi

COMPANY_NAME=$1
COMPANY_DIR="companies/$COMPANY_NAME"

if [ ! -d "$COMPANY_DIR" ]; then
    echo "Error: Directory $COMPANY_DIR does not exist"
    echo "Please create the company directory first using: ./new-company.sh $COMPANY_NAME"
    exit 1
fi

echo "Building resume for $COMPANY_NAME..."

cd "$COMPANY_DIR"

# Clean previous builds
rm -f *.aux *.log *.out *.toc *.fdb_latexmk *.fls *.synctex.gz

# Compile LaTeX
pdflatex resume.tex

if [ $? -eq 0 ]; then
    echo "✅ Resume built successfully: $COMPANY_DIR/resume.pdf"
    
    # Clean auxiliary files
    rm -f *.aux *.log *.out *.toc *.fdb_latexmk *.fls *.synctex.gz
    
    # Open PDF (macOS)
    if command -v open &> /dev/null; then
        echo "Opening PDF..."
        open resume.pdf
    fi
else
    echo "❌ Build failed. Check the LaTeX errors above."
    exit 1
fi