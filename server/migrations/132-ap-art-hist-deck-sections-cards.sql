-- Migration 132: AP Art History full deck. Global traditions, visual analysis, materials, and the 250 required works in historical context.
-- Catalog class id hs-ap:ap_art_hist:ap26, slug ap-art-hist.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_art_hist:ap26',
  'high-school-ap',
  'AP Art History',
  'AP Art History',
  'ap26',
  'Art'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_art_hist:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_art_hist:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-art-hist',
  'AP Art History',
  'Global art traditions, visual analysis, and historical context',
  'hs-ap:ap_art_hist:ap26',
  'system',
  true,
  '🎨',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-art-hist');

DELETE FROM public.tidbits
WHERE category_id = 'ap-art-hist';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-art-hist');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-art-hist');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('visual', 'Visual Analysis', 'Form, content, and interpretation', 0),
  ('elements', 'Elements and Principles of Design', 'Line, space, color, and visual organization', 1),
  ('global-prehist', 'Global Prehistory and Ancient Mediterranean', 'Early art, Egypt, Greece, and Rome', 2),
  ('early-europe', 'Early Europe and Colonial Americas', 'Byzantine, medieval, and Indigenous American art', 3),
  ('ren-baroque', 'Renaissance and Baroque Europe', 'Humanism, perspective, and dramatic grandeur', 4),
  ('later-europe', 'Later Europe and Americas, 1750-1980', 'Neoclassicism through modernism', 5),
  ('indigenous-am', 'Indigenous Americas', 'North America, Mesoamerica, and the Andes', 6),
  ('africa-oceania', 'Africa and Oceania', 'Power objects, masquerade, and Pacific arts', 7),
  ('asia', 'West, Central, South, East, and Southeast Asia', 'Sacred architecture, calligraphy, and court arts', 8),
  ('global-contemp', 'Global Contemporary and Cross-Cultural Exchange', 'Modernity, identity, and the 250-work method', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-art-hist'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Visual Analysis
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'visual'
CROSS JOIN (VALUES
  (0, 'form', 'The visual elements and principles that make up a work, such as line, color, and composition.'),
  (1, 'content', 'The subject matter and meaning of a work.'),
  (2, 'function', 'The purpose a work served, such as ritual, commemoration, or devotion.'),
  (3, 'context', 'The historical, cultural, religious, or political setting of a work.'),
  (4, 'iconography', 'The identification and interpretation of symbols and subject matter.'),
  (5, 'style', 'A characteristic manner of representation associated with a time, place, or artist.'),
  (6, 'composition', 'The arrangement of elements within a work.'),
  (7, 'focal point', 'The area that draws the viewer''s attention first.'),
  (8, 'scale', 'The size of a work or of figures relative to one another or to the viewer.'),
  (9, 'proportion', 'The relationship of parts to a whole.'),
  (10, 'medium', 'The material used to make a work, such as marble, oil paint, or bronze.'),
  (11, 'technique', 'The method of working a medium, such as fresco or lost-wax casting.'),
  (12, 'patron', 'The person or institution that commissioned a work.'),
  (13, 'provenance', 'The history of ownership of a work.'),
  (14, 'attribution', 'Identifying the artist or workshop responsible for a work.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-art-hist';

-- =====================================================================
-- 2. Elements and Principles of Design
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'elements'
CROSS JOIN (VALUES
  (0, 'line', 'A mark that can define form, suggest movement, or divide space.'),
  (1, 'shape', 'A two-dimensional enclosed area.'),
  (2, 'form as volume', 'A three-dimensional mass, or the illusion of volume on a flat surface.'),
  (3, 'space', 'The area within, around, or between forms, including positive and negative space.'),
  (4, 'texture', 'The surface quality of a work, actual or implied.'),
  (5, 'color', 'Hue, value, and saturation used for description, emotion, or symbolism.'),
  (6, 'value', 'The lightness or darkness of a color or tone.'),
  (7, 'chiaroscuro', 'Strong contrast of light and dark to model form.'),
  (8, 'linear perspective', 'A system using vanishing points to create the illusion of depth.'),
  (9, 'atmospheric perspective', 'Creating depth by making distant forms paler and less detailed.'),
  (10, 'balance', 'The distribution of visual weight, symmetrical or asymmetrical.'),
  (11, 'rhythm', 'Repeated elements that create visual movement.'),
  (12, 'emphasis', 'Making one element stand out as most important.'),
  (13, 'unity', 'A sense that all parts belong together.'),
  (14, 'hierarchy of scale', 'Making more important figures larger, common in ancient and medieval art.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-art-hist';

-- =====================================================================
-- 3. Global Prehistory and Ancient Mediterranean
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'global-prehist'
CROSS JOIN (VALUES
  (0, 'Paleolithic cave painting', 'Images such as those at Lascaux, often of animals, made deep in caves.'),
  (1, 'Venus figurine', 'A small prehistoric female figure, often interpreted in relation to fertility.'),
  (2, 'Stonehenge', 'A Neolithic stone circle in England aligned with solar events.'),
  (3, 'ziggurat', 'A stepped temple platform in ancient Mesopotamia.'),
  (4, 'lamassu', 'A winged human-headed bull guardian from Assyrian palaces.'),
  (5, 'Egyptian canon', 'A proportional system and composite view used in Egyptian figure representation.'),
  (6, 'ka statue', 'An Egyptian statue intended as a dwelling for the spirit of the deceased.'),
  (7, 'Great Pyramids of Giza', 'Old Kingdom royal tombs that express pharaonic power and afterlife beliefs.'),
  (8, 'kouros', 'An Archaic Greek standing male nude.'),
  (9, 'contrapposto', 'A pose with weight shifted onto one leg, creating a naturalistic stance.'),
  (10, 'Parthenon', 'The Doric temple to Athena on the Athenian Acropolis.'),
  (11, 'idealism in Greek art', 'Representing the body according to perfected proportions rather than individual likeness.'),
  (12, 'Hellenistic drama', 'Emotional, dynamic sculpture such as the Nike of Samothrace or Laocoon.'),
  (13, 'Roman portraiture', 'Often veristic likenesses that emphasize age and individuality.'),
  (14, 'Pantheon', 'A Roman temple with a vast concrete dome and oculus.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-art-hist';

-- =====================================================================
-- 4. Early Europe and Colonial Americas
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'early-europe'
CROSS JOIN (VALUES
  (0, 'icon', 'A sacred image in Byzantine Christianity, often of Christ, Mary, or a saint.'),
  (1, 'iconoclasm', 'The rejection or destruction of religious images.'),
  (2, 'Hagia Sophia', 'A Byzantine church in Constantinople with a massive dome.'),
  (3, 'illuminated manuscript', 'A handwritten book decorated with gold, pigments, and images.'),
  (4, 'Romanesque church', 'A medieval church with thick walls, round arches, and small windows.'),
  (5, 'Gothic cathedral', 'A church with pointed arches, rib vaults, flying buttresses, and stained glass.'),
  (6, 'Chartres Cathedral', 'A major Gothic cathedral known for sculpture and stained glass.'),
  (7, 'reliquary', 'A container for sacred relics.'),
  (8, 'mosque architecture', 'Islamic worship space often including a mihrab, minbar, and minaret.'),
  (9, 'Great Mosque of Cordoba', 'A mosque famous for its hypostyle hall of striped arches.'),
  (10, 'Mesa Verde cliff dwellings', 'Ancestral Puebloan architecture built into canyon walls.'),
  (11, 'Chavin de Huantar', 'An Andean ceremonial center with stone sculpture and underground galleries.'),
  (12, 'Maya stela', 'A carved stone monument recording rulers, rituals, and dates.'),
  (13, 'Aztec Calendar Stone', 'A monumental Mexica sculpture of cosmic cycles and deities.'),
  (14, 'Inka masonry', 'Precisely fitted stone construction, as at Machu Picchu.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-art-hist';

-- =====================================================================
-- 5. Renaissance and Baroque Europe
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'ren-baroque'
CROSS JOIN (VALUES
  (0, 'Renaissance humanism in art', 'Renewed interest in classical antiquity, anatomy, and individual achievement.'),
  (1, 'linear perspective in painting', 'Masaccio and others using geometry to construct believable space.'),
  (2, 'Donatello David', 'An early Renaissance bronze nude reviving classical contrapposto.'),
  (3, 'Botticelli Birth of Venus', 'A mythological painting associated with Medici Florence and Neoplatonism.'),
  (4, 'Leonardo Last Supper', 'A mural using perspective and psychological reaction to the announcement of betrayal.'),
  (5, 'Michelangelo David', 'A monumental marble nude expressing civic ideals of Florence.'),
  (6, 'Sistine Chapel ceiling', 'Michelangelo''s fresco cycle of Creation, Fall, and ancestors of Christ.'),
  (7, 'Raphael School of Athens', 'A fresco gathering ancient philosophers in a perspectival hall.'),
  (8, 'Northern Renaissance oil', 'Detailed oil technique associated with artists such as Jan van Eyck.'),
  (9, 'Protestant Reformation and art', 'Religious change that reduced some church commissions and encouraged new subjects.'),
  (10, 'Mannerism', 'A later-16th-century style of elongated figures and artificial elegance.'),
  (11, 'Baroque', 'A 17th-century style of drama, movement, theatrical light, and grandeur.'),
  (12, 'Caravaggio', 'A painter known for tenebrism, realism, and dramatic religious scenes.'),
  (13, 'Bernini Ecstasy of Saint Teresa', 'A Baroque sculptural ensemble combining marble, light, and architecture.'),
  (14, 'Versailles', 'A palace and garden complex expressing Louis XIV''s absolutist power.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-art-hist';

-- =====================================================================
-- 6. Later Europe and Americas, 1750-1980
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'later-europe'
CROSS JOIN (VALUES
  (0, 'Rococo', 'An 18th-century style of lightness, pastel color, and aristocratic leisure.'),
  (1, 'Neoclassicism', 'A style reviving classical order, moral seriousness, and civic virtue.'),
  (2, 'David Oath of the Horatii', 'A Neoclassical painting of patriotic sacrifice.'),
  (3, 'Romanticism', 'A movement emphasizing emotion, nature, the sublime, and individual genius.'),
  (4, 'sublime', 'An aesthetic of awe mixed with terror, often in vast landscapes.'),
  (5, 'Realism', 'A mid-19th-century commitment to depicting ordinary contemporary life.'),
  (6, 'Courbet Stone Breakers', 'A Realist painting of rural laborers.'),
  (7, 'Impressionism', 'A movement capturing fleeting light, modern life, and visible brushwork.'),
  (8, 'Monet Impression, Sunrise', 'The painting that gave Impressionism its name.'),
  (9, 'Post-Impressionism', 'Artists such as Van Gogh, Cezanne, and Gauguin who pushed beyond Impressionism.'),
  (10, 'Cubism', 'A style that fragments form and shows multiple viewpoints, pioneered by Picasso and Braque.'),
  (11, 'Dada', 'An anti-art movement responding to World War I with chance and absurdity.'),
  (12, 'Surrealism', 'A movement exploring dreams, the unconscious, and unexpected juxtapositions.'),
  (13, 'Abstract Expressionism', 'Postwar American painting emphasizing gesture, scale, and the artist''s psyche.'),
  (14, 'Pop art', 'Art that uses imagery from advertising, comics, and mass culture.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-art-hist';

-- =====================================================================
-- 7. Indigenous Americas
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'indigenous-am'
CROSS JOIN (VALUES
  (0, 'Great Serpent Mound', 'An Adena-Hopewell earthwork in Ohio shaped like a serpent.'),
  (1, 'pueblo architecture', 'Multistory adobe or stone dwellings of the Southwest.'),
  (2, 'kiva', 'A subterranean ceremonial chamber in Pueblo culture.'),
  (3, 'totem pole', 'A carved cedar pole of Northwest Coast peoples recording clan identity and stories.'),
  (4, 'potlatch', 'A Northwest Coast ceremony of feasting and gift-giving that affirms status.'),
  (5, 'Olmec colossal head', 'A monumental basalt portrait head from the Gulf Coast of Mexico.'),
  (6, 'Teotihuacan', 'A Mesoamerican city with the Pyramid of the Sun and Avenue of the Dead.'),
  (7, 'Maya ball court', 'An architectural space for a ritual ballgame with cosmological meaning.'),
  (8, 'Yaxchilan lintels', 'Maya reliefs showing royal bloodletting and dynastic ritual.'),
  (9, 'Templo Mayor', 'The main Aztec temple precinct in Tenochtitlan.'),
  (10, 'Coyolxauhqui Stone', 'A circular relief of the dismembered moon goddess at the Templo Mayor.'),
  (11, 'Chavin Staff God', 'A carved deity image associated with the Chavin religious tradition.'),
  (12, 'Moche portrait vessel', 'A ceramic vessel modeled as a highly individualized human head.'),
  (13, 'Nasca lines', 'Giant geoglyphs on the Peruvian desert, including animals and plants.'),
  (14, 'qorikancha', 'The Inka Temple of the Sun in Cusco, later incorporated into a colonial church.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-art-hist';

-- =====================================================================
-- 8. Africa and Oceania
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'africa-oceania'
CROSS JOIN (VALUES
  (0, 'Nok sculpture', 'Early West African terracotta figures from Nigeria.'),
  (1, 'Benin brass plaques', 'Cast plaques from the royal palace of Benin depicting court life and history.'),
  (2, 'Benin altar to the hand', 'A royal altar honoring the king''s power and achievements.'),
  (3, 'nkisi nkonde', 'A Kongo power figure activated with nails and medicinal materials.'),
  (4, 'reliquary guardian figure', 'A Kota or Fang figure that protected ancestral relics.'),
  (5, 'Sande society mask', 'A Mende helmet mask embodying ideals of female beauty and initiation.'),
  (6, 'Dogon masquerade', 'Masks and performances connecting the living, ancestors, and cosmology.'),
  (7, 'Great Zimbabwe walls', 'Monumental dry-stone architecture of a southern African state.'),
  (8, 'Lukasa', 'A Luba memory board used to recall history and kingship.'),
  (9, 'Ethiopian illuminated gospel', 'Christian manuscript painting from the Ethiopian Orthodox tradition.'),
  (10, 'moai', 'Monumental ancestor figures on Rapa Nui, or Easter Island.'),
  (11, 'marae', 'A Polynesian ceremonial courtyard or temple platform.'),
  (12, 'Malagan', 'New Ireland carvings and ceremonies that honor the dead.'),
  (13, 'Asmat bisj pole', 'A memorial pole carved for funerary ritual in Papua.'),
  (14, 'tapa cloth', 'Bark cloth decorated and used in Pacific ritual and exchange.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-art-hist';

-- =====================================================================
-- 9. West, Central, South, East, and Southeast Asia
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'asia'
CROSS JOIN (VALUES
  (0, 'Persepolis', 'The Achaemenid ceremonial capital with reliefs of tribute processions.'),
  (1, 'Buddha image', 'A representation of the Buddha developed in Gandhara and Mathura traditions.'),
  (2, 'Sanchi Stupa', 'A Buddhist reliquary mound with carved gateways.'),
  (3, 'Borobudur', 'A massive Buddhist monument in Java organized as a cosmic mountain.'),
  (4, 'Angkor Wat', 'A Khmer temple complex dedicated to Vishnu, later used by Buddhists.'),
  (5, 'Taj Mahal', 'A Mughal marble mausoleum built by Shah Jahan for Mumtaz Mahal.'),
  (6, 'calligraphy in Islamic art', 'Sacred writing as a major visual art, especially of the Quran.'),
  (7, 'arabesque', 'Interlacing vegetal or geometric ornament common in Islamic art.'),
  (8, 'Forbidden City', 'The Ming and Qing imperial palace complex in Beijing.'),
  (9, 'Chinese landscape painting', 'Ink painting that expresses Daoist and literati ideals of nature.'),
  (10, 'terracotta army', 'Life-size clay soldiers buried with the First Emperor of Qin.'),
  (11, 'Longmen caves', 'Chinese Buddhist cave temples with monumental sculpture.'),
  (12, 'Todai-ji', 'A Japanese temple housing a colossal bronze Buddha.'),
  (13, 'ukiyo-e', 'Japanese woodblock prints of the floating world, including Hokusai and Hiroshige.'),
  (14, 'Japonisme', 'The influence of Japanese art on European artists in the 19th century.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-art-hist';

-- =====================================================================
-- 10. Global Contemporary and Cross-Cultural Exchange
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'global-contemp'
CROSS JOIN (VALUES
  (0, 'global contemporary art', 'Art since the late 20th century circulating in international networks.'),
  (1, 'installation art', 'A work designed for a specific space that the viewer enters or navigates.'),
  (2, 'performance art', 'Art in which the artist''s body and actions are the medium.'),
  (3, 'site-specific work', 'A work created for and inseparable from a particular location.'),
  (4, 'appropriation', 'Reusing existing images or objects to create new meaning.'),
  (5, 'identity in contemporary art', 'Works that address race, gender, nation, or diaspora.'),
  (6, 'postcolonial art', 'Art that responds to colonial histories and their aftermath.'),
  (7, 'repatriation', 'Returning cultural objects to their communities of origin.'),
  (8, 'museum context', 'How display, labels, and institutions shape interpretation.'),
  (9, 'cross-cultural comparison', 'Analyzing works from different traditions in relation to form, function, or theme.'),
  (10, 'continuity and change', 'Tracking how a tradition persists or transforms over time.'),
  (11, 'syncretism in art', 'Blending of visual traditions after cultural contact.'),
  (12, 'colonial encounter art', 'Works produced in or about contact between Indigenous and European cultures.'),
  (13, 'required-work identification', 'Recognizing a work by title, culture, date, and medium.'),
  (14, 'contextual analysis essay', 'Explaining how a work''s form and context together produce meaning.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-art-hist';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-art-hist';
