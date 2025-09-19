# Technical Documentation

## Algorithm Details

### Box-Muller Transform
The Box-Muller transform converts pairs of independent, uniformly distributed random numbers into pairs of independent, normally distributed random numbers.

**Algorithm:**
1. Generate two independent uniform random numbers U₁, U₂ ∈ (0,1)
2. Compute: Z₀ = √(-2 ln(U₁)) cos(2πU₂)
3. Compute: Z₁ = √(-2 ln(U₁)) sin(2πU₂)
4. Z₀ and Z₁ are independent N(0,1) random variables

**Implementation Notes:**
- Uses C standard library `rand()` for uniform generation
- Includes proper seeding with `srand(time(NULL))`
- Handles numerical edge cases (avoid ln(0))

### Histogram Construction
- **Binning**: Divides the range [μ-3σ, μ+3σ] into equal-width bins
- **Counting**: Increments bin count for each sample falling in range
- **Truncation**: Values outside ±3σ are clamped to boundary bins
- **Output**: Text format compatible with Python visualization

## Performance Considerations

### C Implementation
- **Time Complexity**: O(n) where n is number of samples
- **Space Complexity**: O(b) where b is number of bins
- **Optimization**: Compiled with `-O2` flag for production use
- **Precision**: Uses `double` precision for mathematical operations

### Python Implementation
- **I/O Bound**: Performance limited by file reading and PDF writing
- **Memory**: Matplotlib creates in-memory plot objects
- **Scalability**: Can handle hundreds of histogram files
- **Format**: PDF vector graphics for high-quality output

## Cross-Platform Notes

### Compilation
```bash
# Linux/macOS
gcc -std=c99 -Wall -Wextra -O2 -lm histogram_generator.c -o histogram_generator

# Windows (MinGW)
gcc -std=c99 -Wall -O2 histogram_generator.c -o histogram_generator.exe -lm
```

### Python Dependencies
- matplotlib >= 3.5.0 (core plotting)
- numpy >= 1.21.0 (numerical operations)
- reportlab (optional, for enhanced PDF features)
