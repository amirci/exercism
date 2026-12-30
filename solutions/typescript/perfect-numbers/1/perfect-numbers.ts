export type Classification = "perfect" | "abundant" | "deficient";

const aliquotSum = (number: number): number => {
  let sum = 1;

  for (let divisor = 2; divisor * divisor <= number; divisor++) {
    if (number % divisor === 0) {
      sum += divisor;
      const pairedDivisor = number / divisor;
      if (pairedDivisor !== divisor) {
        sum += pairedDivisor;
      }
    }
  }

  return number === 1 ? 0 : sum;
};

export function classify(number: number): Classification {
  if (number <= 0) {
    throw new Error("Classification is only possible for natural numbers.");
  }

  const sum = aliquotSum(number);
  if (sum === number) return "perfect";
  return sum > number ? "abundant" : "deficient";
}
