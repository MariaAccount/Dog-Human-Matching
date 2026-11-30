-- Which breeds could suit a calm, less active owner? (low energy, highly adaptable)
SELECT breed, energy_level, adaptability_level, openness_to_strangers
FROM dogs
WHERE energy_level <= 3
  AND adaptability_level >= 4
ORDER BY energy_level, openness_to_strangers;
