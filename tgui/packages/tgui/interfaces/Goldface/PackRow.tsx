import {
  compactButtonStyle,
  denseRowStyle,
  ellipsisCellStyle,
  FONT_LEAD,
  FONT_SMALL,
  FONT_TITLE,
  INK,
  INK_FAINT,
  INK_SOFT,
  PriceTag,
} from '../common/parchment';
import type { ActFn, VendingPack } from './types';
import { starsIfIlliterate } from './util';

type Props = {
  pack: VendingPack;
  budget: number;
  accountBalance?: number | null;
  canRead: boolean;
  showCategory: boolean;
  browseOnly: boolean;
  act: ActFn;
};

export const PackRow = (props: Props) => {
  const {
    pack,
    budget,
    accountBalance,
    canRead,
    showCategory,
    browseOnly,
    act,
  } = props;
  // Firearms are paid for from the buyer's nervelock account, not with coins
  const fromAccount = !!pack.from_account;
  const cantAfford =
    (fromAccount ? (accountBalance ?? 0) : budget) < pack.price;
  const buyTitle = !fromAccount
    ? `Buy ${pack.name} for ${pack.price}m`
    : accountBalance == null
      ? 'You need a nervelock account to buy a firearm'
      : `Buy ${pack.name} for ${pack.price}m from your account (${accountBalance}m)`;
  const hasTariff = pack.price_tariff > 0;
  const priceTitle = hasTariff
    ? `${pack.price_base}m + ${pack.price_tariff}m tariff = ${pack.price}m`
    : `${pack.price}m`;
  return (
    <div style={denseRowStyle}>
      <div
        style={{
          ...ellipsisCellStyle,
          fontSize: FONT_TITLE,
          color: INK,
        }}
        title={showCategory ? `${pack.name} - ${pack.category}` : pack.name}
      >
        {pack.qty > 1 && (
          <span
            style={{
              color: INK_SOFT,
              marginRight: '4px',
              fontSize: FONT_LEAD,
            }}
          >
            x{pack.qty}
          </span>
        )}
        {starsIfIlliterate(pack.name, canRead)}
      </div>
      <PriceTag
        price={pack.price}
        tariff={pack.price_tariff}
        cantAfford={cantAfford}
        title={priceTitle}
      />
      <div style={{ flexShrink: 0 }}>
        {browseOnly ? (
          <span
            style={{
              color: INK_FAINT,
              fontSize: FONT_SMALL,
            }}
          >
            browse
          </span>
        ) : (
          <button
            type="button"
            style={compactButtonStyle({ disabled: cantAfford })}
            disabled={cantAfford}
            onClick={() => act('buy', { ref: pack.ref })}
            title={buyTitle}
          >
            Buy
          </button>
        )}
      </div>
    </div>
  );
};
