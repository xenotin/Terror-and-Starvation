import { useState } from 'react';
import { DmIcon } from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { cls } from './Grimoire/helpers';

type Ability = {
  path: string;
  name: string;
  desc: string;
  helptext: string;
  icon_state: string;
  category: string;
  cost: number;
  chemicals: number;
  absorbs_required: number;
  dna_required: number;
};

type Data = {
  abilities: Ability[];
  icon: string;
  owned: string[];
  points: number;
  max_points: number;
  absorb_count: number;
  dna_count: number;
  can_readapt: number;
};

const CHAPTERS = ['combat', 'stealth', 'utility', 'stings'];

const capitalize = (text: string) =>
  text.charAt(0).toUpperCase() + text.slice(1);

export const CellularEmporium = () => {
  const { act, data } = useBackend<Data>();
  const {
    abilities = [],
    icon,
    owned = [],
    points = 0,
    max_points = 0,
    absorb_count = 0,
    dna_count = 0,
    can_readapt = 0,
  } = data;

  const [chapter, setChapter] = useState(CHAPTERS[0]);
  const [selectedPath, setSelectedPath] = useState<string | null>(null);
  const [confirmReadapt, setConfirmReadapt] = useState(false);

  const entries = abilities
    .filter((ability) => ability.category === chapter)
    .sort((a, b) => a.name.localeCompare(b.name));
  const selected =
    abilities.find((ability) => ability.path === selectedPath) || null;

  const getProblem = (ability: Ability): string | null => {
    if (owned.includes(ability.path)) return 'Already evolved';
    if (ability.absorbs_required > absorb_count) {
      return `Needs ${ability.absorbs_required} absorptions (we have ${absorb_count})`;
    }
    if (ability.dna_required > dna_count) {
      return `Needs ${ability.dna_required} genomes (we have ${dna_count})`;
    }
    if (ability.cost > points) return 'Not enough genetic points';
    return null;
  };
  const problem = selected ? getProblem(selected) : null;

  return (
    <Window width={860} height={580} title="Cellular Emporium" theme="grimoire">
      <Window.Content fitted>
        <div
          style={{ display: 'flex', flexDirection: 'column', height: '100%' }}
        >
          <div style={{ flex: 1, display: 'flex', minHeight: 0 }}>
            {/* Left page: the chapters */}
            <div
              className="AspectPicker__page"
              style={{ width: '310px', flexShrink: 0, padding: '8px' }}
            >
              <div className="AspectPicker__tab-bar" style={{ gap: '0' }}>
                {CHAPTERS.map((name) => (
                  <span
                    key={name}
                    className={cls(
                      'AspectPicker__tab',
                      chapter === name && 'AspectPicker__tab--active',
                    )}
                    style={{ padding: '6px 8px' }}
                    onClick={() => {
                      setChapter(name);
                      setSelectedPath(null);
                    }}
                  >
                    {capitalize(name)}
                  </span>
                ))}
              </div>
              <div className="AspectPicker__slot-display">
                {points} / {max_points} genetic points left
              </div>
              {entries.map((ability) => {
                const isOwned = owned.includes(ability.path);
                return (
                  <div
                    key={ability.path}
                    className={cls(
                      'AspectPicker__chapter-entry',
                      selectedPath === ability.path &&
                        'AspectPicker__chapter-entry--active',
                      isOwned && 'AspectPicker__chapter-entry--attuned',
                    )}
                    style={{
                      display: 'flex',
                      alignItems: 'center',
                      gap: '8px',
                      opacity: !isOwned && getProblem(ability) ? 0.5 : 1,
                    }}
                    onClick={() => setSelectedPath(ability.path)}
                  >
                    <DmIcon
                      icon={icon}
                      icon_state={ability.icon_state}
                      height="32px"
                      width="32px"
                    />
                    <span style={{ flex: 1 }}>{ability.name}</span>
                    <span className="AspectPicker__spell-desc">
                      {isOwned ? 'evolved' : ability.cost || 'free'}
                    </span>
                  </div>
                );
              })}
            </div>

            <div className="AspectPicker__spine" />

            {/* Right page: the chosen power */}
            <div
              className="AspectPicker__page"
              style={{
                flex: 1,
                padding: '12px 16px',
                display: 'flex',
                flexDirection: 'column',
              }}
            >
              {selected ? (
                <>
                  <div style={{ display: 'flex', gap: '12px' }}>
                    <DmIcon
                      icon={icon}
                      icon_state={selected.icon_state}
                      height="64px"
                      width="64px"
                    />
                    <div style={{ flex: 1 }}>
                      <div className="AspectPicker__heading">
                        {selected.name}
                      </div>
                      <div className="AspectPicker__attunement">
                        {selected.cost
                          ? `${selected.cost} genetic point${selected.cost > 1 ? 's' : ''}`
                          : 'Free'}
                        {selected.chemicals > 0 &&
                          `, ${selected.chemicals} chemicals per use`}
                        {selected.absorbs_required > 0 &&
                          `, ${selected.absorbs_required} absorptions required`}
                      </div>
                    </div>
                  </div>
                  <div className="AspectPicker__divider" />
                  <div className="AspectPicker__desc">{selected.desc}</div>
                  {selected.helptext && (
                    <div className="AspectPicker__fluff">
                      {selected.helptext}
                    </div>
                  )}
                  <div style={{ flex: 1 }} />
                  <div
                    className={cls(
                      'AspectPicker__action-btn',
                      problem
                        ? 'AspectPicker__action-btn--disabled'
                        : 'AspectPicker__action-btn--confirm',
                    )}
                    onClick={
                      problem
                        ? undefined
                        : () => act('evolve', { path: selected.path })
                    }
                  >
                    {problem || `Evolve ${selected.name}`}
                  </div>
                </>
              ) : (
                <div className="AspectPicker__empty">
                  Choose a power to read what it would make of us.
                </div>
              )}
            </div>
          </div>

          <div
            style={{
              padding: '4px 8px 4px 8px',
              display: 'flex',
              gap: '12px',
              alignItems: 'center',
            }}
          >
            <div className="AspectPicker__reset-budget">
              Genomes: {dna_count} | Absorptions: {absorb_count} | Readaptations:{' '}
              {can_readapt}
            </div>
            <div
              className={cls(
                'AspectPicker__action-btn',
                can_readapt > 0
                  ? 'AspectPicker__action-btn--caution'
                  : 'AspectPicker__action-btn--disabled',
              )}
              style={{ flex: 1 }}
              onClick={
                can_readapt > 0
                  ? () => {
                      if (!confirmReadapt) {
                        setConfirmReadapt(true);
                        return;
                      }
                      setConfirmReadapt(false);
                      act('readapt');
                    }
                  : undefined
              }
            >
              {can_readapt < 1
                ? 'Absorb someone to earn a readaptation'
                : confirmReadapt
                  ? 'Forget every power and refund the points - are you sure?'
                  : 'Readapt'}
            </div>
          </div>
        </div>
      </Window.Content>
    </Window>
  );
};
