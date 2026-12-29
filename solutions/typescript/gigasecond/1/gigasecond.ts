const GIGASECOND_IN_MILLISECONDS = 1_000_000_000 * 1_000

export class Gigasecond {
  constructor(private readonly startDate: Date) {}

  date(): Date {
    return new Date(this.startDate.getTime() + GIGASECOND_IN_MILLISECONDS)
  }
}
