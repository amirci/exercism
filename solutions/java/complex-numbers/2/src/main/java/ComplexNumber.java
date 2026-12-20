import java.util.function.ToDoubleFunction;

record ComplexNumber(double real, double imaginary) {
    double getReal() {
        return real;
    }

    double getImaginary() {
        return imaginary;
    }

    double abs() {
        return Math.hypot(real, imaginary);
    }

    ComplexNumber add(ComplexNumber other) {
        return transform(z -> z.real + other.real, z -> z.imaginary + other.imaginary);
    }

    ComplexNumber subtract(ComplexNumber other) {
        return transform(z -> z.real - other.real, z -> z.imaginary - other.imaginary);
    }

    ComplexNumber multiply(ComplexNumber other) {
        return transform(
                z -> z.real * other.real - z.imaginary * other.imaginary,
                z -> z.imaginary * other.real + z.real * other.imaginary);
    }

    ComplexNumber divide(ComplexNumber other) {
        var denominator = other.real * other.real + other.imaginary * other.imaginary;
        return transform(
                z -> (z.real * other.real + z.imaginary * other.imaginary) / denominator,
                z -> (z.imaginary * other.real - z.real * other.imaginary) / denominator);
    }

    ComplexNumber conjugate() {
        return transform(z -> z.real, z -> -z.imaginary);
    }

    ComplexNumber exponentialOf() {
        var magnitude = Math.exp(real);
        return transform(z -> magnitude * Math.cos(z.imaginary), z -> magnitude * Math.sin(z.imaginary));
    }

    private ComplexNumber transform(
            ToDoubleFunction<ComplexNumber> realPart,
            ToDoubleFunction<ComplexNumber> imaginaryPart) {
        return new ComplexNumber(realPart.applyAsDouble(this), imaginaryPart.applyAsDouble(this));
    }
}
