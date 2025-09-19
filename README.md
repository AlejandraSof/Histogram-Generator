# 📊 Histogram Generator

A comprehensive **data visualization toolkit** featuring both **C** and **Python** implementations for generating and visualizing statistical histograms from normal distributions. This project demonstrates statistical computing, random number generation, and data visualization techniques.

## 🎯 **Project Overview**

This dual-language implementation showcases:
- **Statistical histogram generation** using the Box-Muller transform
- **Normal distribution sampling** with configurable parameters
- **Professional data visualization** with Python/Matplotlib
- **Cross-platform compatibility** and modular design
- **PDF report generation** for multiple datasets

### **Key Features**
- **C Implementation**: High-performance histogram generation with Box-Muller transform
- **Python Visualization**: Professional plotting with PDF output support
- **Flexible Configuration**: Customizable distribution parameters (μ, σ, sample size)
- **Automated Workflow**: Complete pipeline from data generation to visualization
- **Educational Value**: Demonstrates statistical concepts and implementation techniques

## 🏗️ **Project Structure**

```
Histogram-Generator/
├── 📁 c_version/                    # C implementation
│   ├── histogram_generator.c        # Main histogram generation (Box-Muller)
│   ├── random_number_generator.c    # Random number utilities
│   └── file_io.c                   # File I/O operations
├── 📁 python_version/              # Python implementation  
│   └── histogramPlot.py            # Visualization and PDF generation
├── 📁 output/                      # Generated data and plots
├── 📁 examples/                    # Usage examples and demos
├── 📁 docs/                        # Additional documentation
├── 📦 requirements.txt             # Python dependencies
├── 🔧 Makefile                     # Build system and automation
└── 📚 README.md                    # This documentation
```

## 🚀 **Quick Start**

### **Prerequisites**
- **C Compiler**: GCC or compatible with math library support
- **Python 3.7+** with pip
- **Make** (optional, for automated builds)

### **Installation & Setup**

```bash
# Clone the repository
git clone https://github.com/AlejandraSof/Histogram-Generator.git
cd Histogram-Generator

# Install Python dependencies
pip install -r requirements.txt

# Build C implementations
make c-build
```

### **Generate Complete Demonstration**
```bash
# Run the full demo pipeline
make demo
```

This will:
1. ✅ Compile C programs
2. ✅ Set up Python environment  
3. ✅ Generate sample data
4. ✅ Create histogram visualizations
5. ✅ Output PDF report

## 📊 **Statistical Methods**

### **Box-Muller Transform**
The C implementation uses the Box-Muller transform to generate normally distributed random numbers:

```c
// Box-Muller transform implementation
double u1 = (double)rand() / RAND_MAX;
double u2 = (double)rand() / RAND_MAX;
double z0 = sqrt(-2.0 * log(u1)) * cos(2.0 * M_PI * u2);
double z1 = sqrt(-2.0 * log(u1)) * sin(2.0 * M_PI * u2);
```

### **Distribution Parameters**
- **μ (mu)**: Mean of the normal distribution
- **σ (sigma)**: Standard deviation  
- **n**: Number of random samples to generate
- **bins**: Number of histogram bins for data grouping

### **Key Statistical Concepts**
- **Normal Distribution**: Bell-shaped probability distribution
- **Histogram Binning**: Grouping continuous data into discrete intervals
- **Statistical Sampling**: Generating representative random samples
- **Data Truncation**: Handling values outside specified ranges

## 🔧 **Usage Examples**

### **C Implementation**

#### **Basic Histogram Generation**
```bash
# Compile the histogram generator
make c-build

# Generate histogram data
./c_version/histogram_generator > output/histogram_data.txt
```

#### **Custom Parameters** 
Modify the parameters in `histogram_generator.c`:
```c
#define N_SAMPLES 10000    // Number of random samples
#define N_BINS 20          // Number of histogram bins
#define MU 0.0            // Distribution mean
#define SIGMA 1.0         // Standard deviation
```

### **Python Visualization**

#### **Basic Usage**
```bash
# Create sample data
make create-sample-data

# Generate PDF plots
make generate-plots
```

#### **Custom Visualization**
```python
from python_version.histogramPlot import read_histogram_data, plot_histogram
import matplotlib.pyplot as plt

# Read data from file
bins, counts = read_histogram_data('output/histogram_data.txt')

# Create custom plot
plt.figure(figsize=(12, 6))
plot_histogram(bins, counts, 'Custom Histogram', 'data.txt')
plt.show()
```

## 📈 **Output Formats**

### **C Output**
The C program generates text-based histogram data:
```
Bin [0] ----> Count: 145
Bin [1] ----> Count: 289
Bin [2] ----> Count: 567
Bin [3] ----> Count: 823
Bin [4] ----> Count: 1245
```

### **Python Output**
The Python script creates:
- **Individual histogram plots** for each data file
- **Multi-page PDF report** (`histograms.pdf`)
- **Publication-quality graphics** with proper labeling
- **Customizable styling** and formatting options

## 🛠️ **Build System**

### **Available Make Targets**

#### **Building**
```bash
make all           # Build C implementations (default)
make c-build       # Build C histogram generators
make python-setup  # Install Python dependencies
```

#### **Data Generation**
```bash
make generate-data-c     # Generate data using C
make create-sample-data  # Create sample histogram files  
make generate-plots      # Create PDF visualizations
```

#### **Testing & Demo**
```bash
make demo        # Complete demonstration pipeline
make test-c      # Test C implementation
make test-python # Test Python setup
```

#### **Utilities**
```bash
make clean       # Remove all build artifacts
make help        # Show all available commands
```

## 🧮 **Mathematical Background**

### **Normal Distribution**
The probability density function for a normal distribution:

```
f(x) = (1 / (σ√(2π))) * e^(-½((x-μ)/σ)²)
```

Where:
- **x**: Random variable
- **μ**: Mean (center of distribution)
- **σ**: Standard deviation (spread of distribution)
- **π**: Pi (3.14159...)
- **e**: Euler's number (2.71828...)

### **Box-Muller Transform**
Converts uniform random variables to normally distributed:

```
Z₀ = √(-2 ln(U₁)) cos(2πU₂)
Z₁ = √(-2 ln(U₁)) sin(2πU₂)
```

Where U₁, U₂ are independent uniform random variables on (0,1).

## 📊 **Visualization Features**

### **Python Plotting Capabilities**
- **Multi-file processing**: Handle multiple histogram files
- **PDF compilation**: Combine all plots into single document
- **Professional styling**: Clean, publication-ready graphics
- **Flexible formatting**: Customizable colors, sizes, and layouts
- **Error handling**: Robust parsing of data files
- **Metadata display**: Show source file information

### **Customization Options**
```python
# In histogramPlot.py, modify these constants:
FOLDER = "Histogram"        # Input directory
OUTPUT_PDF = "histograms.pdf"  # Output filename
MAX_FILES = 6              # Number of files to process

# Styling options in plot_histogram():
color='blue'               # Bar color
alpha=0.7                 # Transparency
width=0.8                 # Bar width
figsize=(10, 5)           # Figure dimensions
```

## 🔬 **Educational Applications**

### **Statistics & Probability**
- **Random sampling** from theoretical distributions
- **Histogram analysis** and interpretation
- **Central Limit Theorem** demonstrations
- **Distribution parameter** effects on shape

### **Programming Concepts**
- **C programming**: Pointers, memory management, math libraries
- **Python scripting**: File I/O, data processing, visualization
- **Cross-language integration**: Combining C performance with Python ease
- **Build automation**: Makefiles and dependency management

### **Data Science Skills**
- **Data generation** from mathematical models
- **Statistical visualization** best practices
- **Report automation** and batch processing
- **Quality assurance** through testing frameworks

## 🎓 **Learning Objectives**

This project teaches:

### **Mathematical Concepts**
- **Normal distribution** properties and applications
- **Random number generation** algorithms
- **Statistical sampling** techniques
- **Histogram construction** and interpretation

### **Programming Skills**
- **C programming** for numerical computing
- **Python scripting** for data visualization
- **Cross-platform development** practices
- **Professional documentation** and code organization

### **Software Engineering**
- **Modular design** with clear separation of concerns
- **Build systems** and automation tools
- **Testing strategies** for numerical code
- **Version control** and collaborative development

## 🚀 **Advanced Usage**

### **Performance Optimization**
```c
// For large-scale generation, consider:
#define N_SAMPLES 1000000  // Million samples
// Enable compiler optimizations:
// gcc -O3 -march=native histogram_generator.c -lm
```

### **Custom Distributions**
Modify the Box-Muller implementation for different distributions:
```c
// Exponential distribution
double lambda = 1.5;
double exponential_sample = -log(1.0 - uniform_sample) / lambda;

// Log-normal distribution  
double log_normal_sample = exp(mu + sigma * normal_sample);
```

### **Batch Processing**
```bash
# Generate multiple datasets with different parameters
for mu in 0 1 2; do
    for sigma in 0.5 1.0 1.5; do
        # Modify parameters and run generation
        ./c_version/histogram_generator > "output/hist_mu${mu}_sigma${sigma}.txt"
    done
done
```

## 🔧 **Technical Requirements**

### **C Implementation**
- **Compiler**: GCC 4.8+ or Clang 3.3+
- **Libraries**: Standard C library + math library (`-lm`)
- **Standards**: C99 or later
- **Platform**: Unix-like systems (Linux, macOS, WSL)

### **Python Implementation**  
- **Version**: Python 3.7+
- **Core libraries**: matplotlib, numpy
- **Optional**: seaborn, plotly for enhanced visualization
- **PDF support**: Automatic with matplotlib backends

## 📚 **References & Resources**

### **Mathematical Background**
- **Box-Muller Transform**: G. E. P. Box and M. E. Muller (1958)
- **Normal Distribution**: Carl Friedrich Gauss
- **Statistical Computing**: Numerical Recipes in C

### **Implementation Resources**
- **C Math Library**: ISO C99 Standard
- **Matplotlib Documentation**: Python visualization library
- **Statistical Methods**: Handbook of Mathematical Functions

## 🤝 **Contributing**

Contributions welcome for:
- **Additional distributions** (exponential, gamma, beta)
- **Enhanced visualizations** (3D plots, interactive charts)  
- **Performance optimizations** (SIMD, parallel processing)
- **Cross-platform support** (Windows compatibility)
- **Documentation improvements** and examples

## 📊 **Sample Output**

The program generates histograms showing the characteristic bell curve of normal distributions:

```
Sample Statistics:
- Mean (μ): 0.0
- Standard Deviation (σ): 1.0
- Sample Size (n): 10000
- Bins: 20

Generated Histogram:
Bin [-3.0] ----> Count: 15
Bin [-2.5] ----> Count: 58  
Bin [-2.0] ----> Count: 185
Bin [-1.5] ----> Count: 445
Bin [-1.0] ----> Count: 821
Bin [-0.5] ----> Count: 1234
Bin [ 0.0] ----> Count: 1456
Bin [ 0.5] ----> Count: 1298
...
```

---

*This project demonstrates the intersection of mathematical theory, statistical computing, and data visualization, providing both theoretical understanding and practical implementation experience.*
