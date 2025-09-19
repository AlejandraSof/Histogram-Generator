# Usage Examples

## Quick Start Examples

### 1. Basic Histogram Generation
```bash
# Build the project
make c-build

# Generate sample histogram data
./c_version/histogram_generator > sample_output.txt

# Create visualizations
make create-sample-data
make generate-plots
```

### 2. Custom Parameters
Edit `c_version/histogram_generator.c` to modify:
```c
#define MU 2.0        // Change mean to 2.0
#define SIGMA 0.5     // Change std dev to 0.5
#define N_SAMPLES 50000 // Generate 50,000 samples
```

### 3. Multiple Distributions
Generate different distributions for comparison:
```bash
# Normal(0,1) - Standard normal
./c_version/histogram_generator > output1.txt

# Modify parameters and rebuild for Normal(2,0.5)
# Then generate second dataset
./c_version/histogram_generator > output2.txt
```

## Advanced Usage

### Python Customization
Modify `python_version/histogramPlot.py` for custom visualization:
```python
# Change plot styling
plt.bar(bins, counts, color='red', alpha=0.8, width=1.0)

# Custom figure size
plt.figure(figsize=(15, 8))

# Add more statistical information
mean = sum(b*c for b,c in zip(bins, counts)) / sum(counts)
plt.axvline(mean, color='red', linestyle='--', label=f'Mean: {mean:.2f}')
```

### Batch Processing
```bash
#!/bin/bash
# Generate multiple histograms with different parameters
for mu in 0 1 2; do
    for sigma in 0.5 1.0 1.5; do
        echo "Generating histogram for μ=$mu, σ=$sigma"
        # Modify source, recompile, and run
        # This requires manual parameter changes in source code
    done
done
```
