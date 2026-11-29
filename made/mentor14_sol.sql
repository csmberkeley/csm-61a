

SELECT * 
FROM mentors 
ORDER BY name;


SELECT food, color
  FROM mentors
  WHERE language != 'Python';

-- With aliasing (treating the table as a Python object) --
SELECT m.food, m.color
  FROM mentors as m
  WHERE m.language <> 'Python';






SELECT SUM(weight), species FROM animals
    GROUP BY species HAVING COUNT(*) > 1 and SUM(weight) < 2000;


SELECT a.name, b.name 
    FROM animals AS a, animals AS b 
    WHERE a.name < b.name AND a.weight + b.weight <= 300 AND a.height <= 5 AND b.height <= 5
    ORDER BY a.name, b.name;






SELECT species 
FROM fish 
ORDER BY pop DESC 
LIMIT 3;


SELECT COUNT(species), SUM(pop) 
FROM fish;


SELECT species, price, MAX(pieces) 
FROM fish 
GROUP BY price;


SELECT fish.species, (fish.price - competitor.price) * pieces
    FROM fish, competitor
    WHERE fish.species = competitor.species;


