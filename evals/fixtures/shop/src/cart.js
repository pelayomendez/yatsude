export const CHECKOUT_LABEL = 'Buy';
export const TAX_RATE = 0.21;

export function withTax(amount) {
  return Math.round(amount * (1 + TAX_RATE) * 100) / 100;
}
