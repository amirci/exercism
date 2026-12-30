export type Classification = "perfect" | "abundant" | "deficient";

function range(start: number, end: number): IteratorObject<number> {
  return (function* () {
    for (let value = start; value <= end; value++) {
      yield value;
    }
  })();
}

function divisorPairSum(divisor: number, number: number): number {
  const pairedDivisor = number / divisor;
  return divisor + (pairedDivisor === divisor ? 0 : pairedDivisor);
}

const aliquotSum = (number: number): number => {
  if (number === 1) return 0;

  return range(2, Math.floor(Math.sqrt(number)))
    .filter((divisor) => number % divisor === 0)
    .reduce((sum, divisor) => sum + divisorPairSum(divisor, number), 1);
};

export function classify(number: number): Classification {
  if (number <= 0) {
    throw new Error("Classification is only possible for natural numbers.");
  }

  const sum = aliquotSum(number);
  if (sum === number) return "perfect";
  return sum > number ? "abundant" : "deficient";
}
