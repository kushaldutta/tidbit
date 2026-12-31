-- Migration 093: CHEM 3B — Chemical Structure and Reactivity II, full deck. Catalog: conjugation, aromatic chemistry, carbonyls, carbohydrates, amines, carboxylic acids, amino acids, peptides, proteins, nucleic acids, UV and mass spectrometry.
-- Catalog class id uc-berkeley:chem3b:fa26, slug chem3b.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:chem3b:fa26',
  'uc-berkeley',
  'CHEM 3B',
  'Chemical Structure and Reactivity II',
  'fa26',
  'Chemistry'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:chem3b:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:chem3b:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'chem3b',
  'CHEM 3B',
  'Organic Chemistry — aromatics, carbonyls, carbohydrates, and biomolecules',
  'uc-berkeley:chem3b:fa26',
  'system',
  true,
  '🧪',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'chem3b');

DELETE FROM public.tidbits
WHERE category_id = 'chem3b';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'chem3b');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'chem3b');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('conjugation', 'Conjugation and Dienes', 'Allylic systems, conjugated dienes, and pericyclic cycloadditions', 0),
  ('aromaticity', 'Aromaticity and Benzene', 'Huckel criteria, aromatic ions, and benzene stability', 1),
  ('eas', 'Electrophilic Aromatic Substitution', 'Nitration, halogenation, Friedel-Crafts, and directing effects', 2),
  ('carbonyl-add', 'Aldehydes and Ketones', 'Nucleophilic addition, acetals, imines, and the Wittig reaction', 3),
  ('acids-deriv', 'Carboxylic Acids and Derivatives', 'Acidity, acyl substitution, esters, amides, and anhydrides', 4),
  ('enolates', 'Enols, Enolates, and Condensations', 'Alpha substitution, aldol chemistry, and Claisen condensations', 5),
  ('amines', 'Amines', 'Basicity, preparation, and reactions of nitrogen compounds', 6),
  ('carbohydrates', 'Carbohydrates', 'Monosaccharides, anomers, glycosides, and polysaccharides', 7),
  ('peptides', 'Amino Acids, Peptides, and Proteins', 'Amino acid properties, peptide bonds, and protein structure', 8),
  ('nucleic-spec', 'Nucleic Acids and Spectroscopy', 'Nucleotides, DNA/RNA structure, UV-vis, and mass spectrometry', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'chem3b'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Conjugation and Dienes
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'conjugation'
CROSS JOIN (VALUES
  (0, 'conjugated diene', 'A diene with alternating double and single bonds, so the pi electrons are delocalized over four carbons.'),
  (1, 'isolated diene', 'A diene whose double bonds are separated by two or more single bonds and react independently.'),
  (2, 'cumulated diene', 'A diene with two double bonds sharing one carbon, as in an allene.'),
  (3, '1,2-addition', 'Electrophilic addition that places the two new groups on adjacent carbons of a diene.'),
  (4, '1,4-addition', 'Electrophilic addition that places the two new groups on the ends of a conjugated diene, leaving a double bond in the middle.'),
  (5, 'kinetic product', 'The product formed fastest, often favored at low temperature when the reaction is irreversible.'),
  (6, 'thermodynamic product', 'The more stable product, favored when the reaction is reversible and given enough time or heat.'),
  (7, 'allylic cation', 'A carbocation next to a double bond, stabilized by resonance over three carbons.'),
  (8, 'Diels-Alder reaction', 'A [4+2] cycloaddition of a conjugated diene and a dienophile that forms a six-membered ring.'),
  (9, 'dienophile', 'The two-pi-electron partner in a Diels-Alder reaction, often an alkene activated by an electron-withdrawing group.'),
  (10, 's-cis conformation', 'The diene geometry required for Diels-Alder, with both double bonds on the same side of the central single bond.'),
  (11, 'endo rule', 'The preference for the dienophile substituent to sit under the developing pi system in the Diels-Alder transition state.'),
  (12, 'UV-vis absorption', 'Light absorption that promotes an electron from a bonding or nonbonding orbital to an antibonding orbital; conjugation shifts it to longer wavelength.'),
  (13, 'HOMO-LUMO gap', 'The energy difference between the highest occupied and lowest unoccupied molecular orbitals; conjugation narrows it.'),
  (14, 'pericyclic reaction', 'A concerted reaction that proceeds through a cyclic transition state, such as the Diels-Alder cycloaddition.')
) AS c(pos, front, back)
WHERE d.slug = 'chem3b';

-- =====================================================================
-- 2. Aromaticity and Benzene
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'aromaticity'
CROSS JOIN (VALUES
  (0, 'aromatic compound', 'A cyclic, planar, fully conjugated molecule with 4n+2 pi electrons that is unusually stable.'),
  (1, 'Huckel rule', 'The requirement of 4n+2 pi electrons for aromaticity in a planar monocyclic conjugated ring.'),
  (2, 'antiaromatic compound', 'A cyclic, planar, fully conjugated molecule with 4n pi electrons that is unusually unstable.'),
  (3, 'nonaromatic compound', 'A molecule that fails at least one aromaticity criterion, such as planarity or continuous conjugation.'),
  (4, 'benzene', 'A six-carbon aromatic ring with equal C-C bond lengths and a large resonance energy.'),
  (5, 'resonance energy', 'The extra stabilization of an aromatic molecule relative to a hypothetical localized structure.'),
  (6, 'annulene', 'A monocyclic hydrocarbon with alternating single and double bonds, named by ring size.'),
  (7, 'cyclopentadienyl anion', 'A five-membered aromatic ion with six pi electrons, formed by deprotonating cyclopentadiene.'),
  (8, 'tropylium ion', 'The aromatic cycloheptatrienyl cation with six pi electrons.'),
  (9, 'heteroaromatic compound', 'An aromatic ring containing at least one heteroatom, such as pyridine or furan.'),
  (10, 'pyridine', 'A six-membered aromatic ring with nitrogen whose lone pair lies in the plane and is not part of the aromatic sextet.'),
  (11, 'pyrrole', 'A five-membered aromatic ring whose nitrogen lone pair is part of the six-pi-electron system.'),
  (12, 'furan', 'A five-membered aromatic heterocycle containing oxygen.'),
  (13, 'polycyclic aromatic hydrocarbon', 'A fused aromatic system such as naphthalene or anthracene.'),
  (14, 'Frost circle', 'A mnemonic that places polygon vertices on a circle to estimate the relative energies of cyclic pi molecular orbitals.')
) AS c(pos, front, back)
WHERE d.slug = 'chem3b';

-- =====================================================================
-- 3. Electrophilic Aromatic Substitution
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'eas'
CROSS JOIN (VALUES
  (0, 'electrophilic aromatic substitution', 'A reaction in which an electrophile replaces a hydrogen on an aromatic ring.'),
  (1, 'sigma complex', 'The resonance-stabilized carbocation intermediate formed when an electrophile adds to an aromatic ring.'),
  (2, 'nitration', 'Substitution of a nitro group onto an aromatic ring using nitric acid and sulfuric acid.'),
  (3, 'sulfonation', 'Substitution of a sulfonic acid group onto an aromatic ring; the reaction is reversible.'),
  (4, 'halogenation of benzene', 'Substitution of chlorine or bromine onto benzene, requiring a Lewis acid catalyst.'),
  (5, 'Friedel-Crafts alkylation', 'Attachment of an alkyl group to an aromatic ring using an alkyl halide and a Lewis acid; rearrangements are common.'),
  (6, 'Friedel-Crafts acylation', 'Attachment of an acyl group to an aromatic ring using an acid chloride and a Lewis acid; rearrangements are avoided.'),
  (7, 'activating group', 'A substituent that donates electron density and speeds electrophilic aromatic substitution.'),
  (8, 'deactivating group', 'A substituent that withdraws electron density and slows electrophilic aromatic substitution.'),
  (9, 'ortho-para director', 'A substituent that directs an incoming electrophile to the ortho and para positions.'),
  (10, 'meta director', 'A substituent that directs an incoming electrophile to the meta position.'),
  (11, 'halogen substituent', 'A deactivating ortho-para director because induction withdraws electrons while resonance donates them.'),
  (12, 'nucleophilic aromatic substitution', 'Replacement of a leaving group on an electron-poor aromatic ring by a nucleophile.'),
  (13, 'Meisenheimer complex', 'The anionic intermediate in addition-elimination nucleophilic aromatic substitution.'),
  (14, 'benzyne', 'A highly reactive intermediate with a triple bond in a benzene ring, formed in elimination-addition substitution.')
) AS c(pos, front, back)
WHERE d.slug = 'chem3b';

-- =====================================================================
-- 4. Aldehydes and Ketones
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'carbonyl-add'
CROSS JOIN (VALUES
  (0, 'carbonyl group', 'A carbon double-bonded to oxygen, polarized so the carbon is electrophilic.'),
  (1, 'nucleophilic addition', 'Attack of a nucleophile on a carbonyl carbon, converting the C=O pi bond into a tetrahedral intermediate.'),
  (2, 'hydrate', 'The geminal diol formed when water adds to an aldehyde or ketone.'),
  (3, 'hemiacetal', 'The product of adding one equivalent of alcohol to an aldehyde or ketone.'),
  (4, 'acetal', 'A carbon bonded to two alkoxy groups, formed from a hemiacetal and a second alcohol under acid catalysis.'),
  (5, 'imine', 'A carbon-nitrogen double bond formed from a primary amine and an aldehyde or ketone.'),
  (6, 'enamine', 'A carbon-carbon double bond adjacent to nitrogen, formed from a secondary amine and a carbonyl compound.'),
  (7, 'cyanohydrin', 'The product of adding hydrogen cyanide to an aldehyde or ketone.'),
  (8, 'Wittig reaction', 'Conversion of an aldehyde or ketone into an alkene using a phosphorus ylide.'),
  (9, 'ylide', 'A neutral molecule with adjacent positive and negative charges, such as the phosphorus reagent in the Wittig reaction.'),
  (10, 'Grignard addition', 'Nucleophilic attack of an organomagnesium reagent on a carbonyl, forming an alcohol after protonation.'),
  (11, 'hydride reduction', 'Conversion of an aldehyde or ketone to an alcohol using reagents such as sodium borohydride or lithium aluminum hydride.'),
  (12, 'protecting acetal', 'An acetal used to mask a carbonyl so other functional groups can be transformed.'),
  (13, 'Baeyer-Villiger oxidation', 'Insertion of oxygen next to a ketone carbonyl, converting it into an ester.'),
  (14, 'aldehyde vs ketone reactivity', 'Aldehydes are generally more electrophilic than ketones because they are less hindered and less stabilized by alkyl groups.')
) AS c(pos, front, back)
WHERE d.slug = 'chem3b';

-- =====================================================================
-- 5. Carboxylic Acids and Derivatives
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'acids-deriv'
CROSS JOIN (VALUES
  (0, 'carboxylic acid', 'A carbonyl bonded to a hydroxyl group; the O-H is acidic because the conjugate base is resonance-stabilized.'),
  (1, 'carboxylate', 'The resonance-stabilized anion formed by deprotonating a carboxylic acid.'),
  (2, 'acyl substitution', 'Replacement of a leaving group on a carbonyl carbon through addition-elimination.'),
  (3, 'acid chloride', 'The most reactive common carboxylic acid derivative, with chloride as the leaving group.'),
  (4, 'acid anhydride', 'A carboxylic acid derivative formed from two acyl groups sharing an oxygen.'),
  (5, 'ester', 'A carboxylic acid derivative with an alkoxy leaving group, often formed by Fischer esterification.'),
  (6, 'amide', 'A carboxylic acid derivative with a nitrogen leaving group; amides are the least reactive common acyl compounds.'),
  (7, 'Fischer esterification', 'Acid-catalyzed condensation of a carboxylic acid and an alcohol to form an ester.'),
  (8, 'saponification', 'Base-promoted hydrolysis of an ester to a carboxylate and an alcohol.'),
  (9, 'nucleophilic acyl substitution order', 'Reactivity decreases from acid chlorides to anhydrides to esters to amides.'),
  (10, 'lactone', 'A cyclic ester.'),
  (11, 'lactam', 'A cyclic amide.'),
  (12, 'nitrile', 'A carbon-nitrogen triple bond that can be hydrolyzed to a carboxylic acid or reduced to an amine.'),
  (13, 'Hell-Volhard-Zelinsky reaction', 'Alpha-halogenation of a carboxylic acid via its acid bromide.'),
  (14, 'decarboxylation', 'Loss of carbon dioxide from a carboxylic acid, especially a beta-keto acid.')
) AS c(pos, front, back)
WHERE d.slug = 'chem3b';

-- =====================================================================
-- 6. Enols, Enolates, and Condensations
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'enolates'
CROSS JOIN (VALUES
  (0, 'enol', 'A tautomer with a hydroxyl group on a carbon-carbon double bond, in equilibrium with a carbonyl compound.'),
  (1, 'keto-enol tautomerism', 'The acid- or base-catalyzed interconversion of a carbonyl compound and its enol.'),
  (2, 'enolate', 'The resonance-stabilized anion formed by deprotonating the alpha carbon of a carbonyl compound.'),
  (3, 'alpha carbon', 'The carbon adjacent to a carbonyl group, whose hydrogens are unusually acidic.'),
  (4, 'aldol addition', 'Nucleophilic attack of an enolate on an aldehyde or ketone, forming a beta-hydroxy carbonyl compound.'),
  (5, 'aldol condensation', 'An aldol addition followed by dehydration to an alpha,beta-unsaturated carbonyl compound.'),
  (6, 'Claisen condensation', 'Condensation of two esters to form a beta-keto ester.'),
  (7, 'Michael addition', 'Conjugate addition of a nucleophile, often an enolate, to an alpha,beta-unsaturated carbonyl compound.'),
  (8, 'Robinson annulation', 'A Michael addition followed by an intramolecular aldol condensation that builds a six-membered ring.'),
  (9, 'kinetic enolate', 'The less substituted enolate, formed rapidly with a strong bulky base at low temperature.'),
  (10, 'thermodynamic enolate', 'The more substituted enolate, favored when equilibration is possible.'),
  (11, 'haloform reaction', 'Cleavage of a methyl ketone by excess halogen and base, producing a carboxylate and a haloform.'),
  (12, 'malonic ester synthesis', 'Alkylation and decarboxylation of diethyl malonate to prepare substituted acetic acids.'),
  (13, 'acetoacetic ester synthesis', 'Alkylation and decarboxylation of ethyl acetoacetate to prepare substituted methyl ketones.'),
  (14, 'crossed aldol', 'An aldol reaction between two different carbonyl partners, practical when one partner has no alpha hydrogen.')
) AS c(pos, front, back)
WHERE d.slug = 'chem3b';

-- =====================================================================
-- 7. Amines
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'amines'
CROSS JOIN (VALUES
  (0, 'amine', 'A nitrogen compound with one or more carbon substituents; amines are bases and nucleophiles.'),
  (1, 'primary amine', 'An amine with one carbon attached to nitrogen.'),
  (2, 'secondary amine', 'An amine with two carbons attached to nitrogen.'),
  (3, 'tertiary amine', 'An amine with three carbons attached to nitrogen.'),
  (4, 'quaternary ammonium ion', 'A positively charged nitrogen bonded to four carbon groups.'),
  (5, 'amine basicity', 'Alkylamines are stronger bases than ammonia; arylamines are weaker because the lone pair is conjugated with the ring.'),
  (6, 'reductive amination', 'Conversion of an aldehyde or ketone into an amine by imine formation and reduction.'),
  (7, 'Gabriel synthesis', 'Preparation of a primary amine from phthalimide, avoiding overalkylation.'),
  (8, 'Hofmann elimination', 'Elimination of a quaternary ammonium hydroxide that favors the less substituted alkene.'),
  (9, 'diazonium salt', 'An Ar-N2+ species formed from an arylamine and nitrous acid, useful for Sandmeyer substitutions.'),
  (10, 'Sandmeyer reaction', 'Replacement of an arenediazonium group by chloride, bromide, or cyanide using a copper(I) salt.'),
  (11, 'azo coupling', 'Electrophilic aromatic substitution of a diazonium ion onto an activated aromatic ring, forming a colored azo compound.'),
  (12, 'amide reduction', 'Conversion of an amide to an amine with lithium aluminum hydride.'),
  (13, 'nitrile reduction', 'Conversion of a nitrile to a primary amine.'),
  (14, 'Hofmann rearrangement', 'Conversion of a primary amide to a primary amine with one fewer carbon, using bromine and base.')
) AS c(pos, front, back)
WHERE d.slug = 'chem3b';

-- =====================================================================
-- 8. Carbohydrates
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'carbohydrates'
CROSS JOIN (VALUES
  (0, 'monosaccharide', 'A simple sugar that cannot be hydrolyzed into smaller carbohydrates.'),
  (1, 'aldose', 'A monosaccharide whose carbonyl is an aldehyde.'),
  (2, 'ketose', 'A monosaccharide whose carbonyl is a ketone.'),
  (3, 'Fischer projection', 'A two-dimensional drawing of a sugar with the carbon chain vertical and horizontal bonds coming forward.'),
  (4, 'D sugar', 'A sugar whose highest-numbered stereocenter has the same configuration as D-glyceraldehyde.'),
  (5, 'Haworth projection', 'A cyclic drawing of a sugar ring that shows anomeric configuration.'),
  (6, 'anomeric carbon', 'The former carbonyl carbon of a cyclic sugar, now a new stereocenter.'),
  (7, 'anomer', 'A stereoisomer that differs only at the anomeric carbon.'),
  (8, 'mutarotation', 'The change in optical rotation as alpha and beta anomers interconvert through the open-chain form.'),
  (9, 'glycoside', 'An acetal formed at the anomeric carbon of a sugar.'),
  (10, 'reducing sugar', 'A sugar that can open to an aldehyde or ketone and reduce Tollens or Benedict reagent.'),
  (11, 'disaccharide', 'Two monosaccharides joined by a glycosidic bond.'),
  (12, 'polysaccharide', 'A polymer of many monosaccharide units, such as starch, glycogen, or cellulose.'),
  (13, 'cellulose', 'A linear glucose polymer with beta-1,4 linkages, used as plant structural fiber.'),
  (14, 'starch', 'A plant glucose polymer with alpha linkages, used for energy storage.')
) AS c(pos, front, back)
WHERE d.slug = 'chem3b';

-- =====================================================================
-- 9. Amino Acids, Peptides, and Proteins
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'peptides'
CROSS JOIN (VALUES
  (0, 'amino acid', 'A molecule with both an amino group and a carboxylic acid group; proteins are built from alpha-amino acids.'),
  (1, 'zwitterion', 'A form of an amino acid with a protonated ammonium group and a deprotonated carboxylate.'),
  (2, 'isoelectric point', 'The pH at which an amino acid or protein has no net charge.'),
  (3, 'peptide bond', 'The amide linkage that joins amino acids in a peptide or protein.'),
  (4, 'primary structure', 'The amino acid sequence of a protein.'),
  (5, 'secondary structure', 'Local folding such as alpha helices and beta sheets, stabilized by backbone hydrogen bonds.'),
  (6, 'tertiary structure', 'The overall three-dimensional fold of a single polypeptide.'),
  (7, 'quaternary structure', 'The arrangement of multiple polypeptide subunits in a protein complex.'),
  (8, 'disulfide bond', 'A covalent S-S link between two cysteine residues that stabilizes protein structure.'),
  (9, 'Edman degradation', 'A method that sequentially removes and identifies the N-terminal residue of a peptide.'),
  (10, 'solid-phase peptide synthesis', 'Stepwise assembly of a peptide on a resin, commonly using Fmoc protecting groups.'),
  (11, 'denaturation', 'Loss of native protein structure without breaking the peptide backbone.'),
  (12, 'essential amino acid', 'An amino acid that humans cannot synthesize in adequate amounts and must obtain from diet.'),
  (13, 'hydrophobic effect', 'The tendency of nonpolar side chains to cluster away from water, a major driver of protein folding.'),
  (14, 'Ramachandran plot', 'A map of allowed backbone dihedral angles in a polypeptide.')
) AS c(pos, front, back)
WHERE d.slug = 'chem3b';

-- =====================================================================
-- 10. Nucleic Acids and Spectroscopy
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'nucleic-spec'
CROSS JOIN (VALUES
  (0, 'nucleotide', 'A unit of nucleic acid consisting of a sugar, a phosphate, and a nitrogenous base.'),
  (1, 'nucleoside', 'A sugar bonded to a nitrogenous base, without the phosphate.'),
  (2, 'purine', 'A two-ring nitrogenous base, adenine or guanine.'),
  (3, 'pyrimidine', 'A one-ring nitrogenous base, cytosine, thymine, or uracil.'),
  (4, 'DNA', 'A double-stranded nucleic acid with deoxyribose sugars and the bases A, T, G, and C.'),
  (5, 'RNA', 'A nucleic acid with ribose sugars and the bases A, U, G, and C.'),
  (6, 'base pairing', 'Hydrogen-bonded pairing of adenine with thymine or uracil, and guanine with cytosine.'),
  (7, 'phosphodiester bond', 'The linkage that joins nucleotides through phosphate groups in a nucleic acid strand.'),
  (8, 'chromophore', 'A conjugated part of a molecule that absorbs ultraviolet or visible light.'),
  (9, 'Beer-Lambert law', 'Absorbance equals molar absorptivity times path length times concentration.'),
  (10, 'bathochromic shift', 'A shift of an absorption band to longer wavelength, often caused by increased conjugation.'),
  (11, 'mass spectrometry', 'A technique that ionizes molecules and measures mass-to-charge ratios of the ions.'),
  (12, 'molecular ion', 'The ion formed by removing one electron from a molecule, whose m/z gives the molecular mass.'),
  (13, 'base peak', 'The most intense peak in a mass spectrum, assigned a relative abundance of 100.'),
  (14, 'fragmentation', 'Bond cleavage of a molecular ion that produces characteristic smaller ions in a mass spectrum.')
) AS c(pos, front, back)
WHERE d.slug = 'chem3b';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'chem3b';
