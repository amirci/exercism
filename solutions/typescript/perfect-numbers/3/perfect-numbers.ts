export type Classification = "perfect" | "abundant" | "deficient";

function range(start: number, end: number): IteratorObject<number> {
  return (function* () {
    for (let value = start; value <= end; value++) {
      yield value;
    }
  })();
}

const aliquotSum = (number: number): number => {
  if (number === 1) return 0;

  return range(2, Math.floor(Math.sqrt(number)))
    .filter((divisor) => number % divisor === 0)
    .reduce((sum, divisor) => {
      const pairedDivisor = number / divisor;
      return sum + divisor + (pairedDivisor === divisor ? 0 : pairedDivisor);
    }, 1);
};

export function classify(number: number): Classification {
  if (number <= 0) {
    throw new Error("Classification is only possible for natural numbers.");
  }

  const sum = aliquotSum(number);
  if (sum === number) return "perfect";
  return sum > number ? "abundant" : "deficient";
}
