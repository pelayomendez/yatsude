import { expect, test } from 'vitest';
import { applyDiscount } from '../src/price.js';

test('no discount keeps the total', () => {
  expect(applyDiscount(50, 0)).toBe(50);
});
