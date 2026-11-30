-- Which breeds are most demanding? (high mental stimulation needs, harder to train)
SELECT breed, mental_stimulation_needs, trainability_level
FROM dogs
WHERE mental_stimulation_needs >= 4
  AND trainability_level <= 3
ORDER BY mental_stimulation_needs DESC, trainability_level;