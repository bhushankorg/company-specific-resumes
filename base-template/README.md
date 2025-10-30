# Base Resume Template

This is the base template for all company-specific resumes. It contains:

- Standard structure and formatting
- Placeholder content that should be customized
- Common sections that appear in most resumes

## Customization Guidelines

When creating a company-specific resume:

1. **Personal Information**: Update with your actual details
2. **Experience**: Tailor descriptions to match job requirements
3. **Skills**: Emphasize relevant technologies mentioned in job posting
4. **Projects**: Choose projects that align with the company's domain
5. **Keywords**: Include keywords from the job description

## LaTeX Requirements

This template uses the `moderncv` document class. Make sure you have it installed:

```bash
# On macOS with MacTeX
tlmgr install moderncv

# On Ubuntu/Debian
sudo apt-get install texlive-latex-extra
```

## Compiling

To compile the resume:

```bash
pdflatex resume.tex
```

This will generate `resume.pdf` in the same directory.