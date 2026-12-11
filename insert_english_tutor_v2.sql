-- English Tutor: telas novas (início + tutor). 11/12/2026.
-- EnglishTutor_01.png e EnglishTutorMobile.png foram substituídos com o mesmo nome (ids 33 e 36, sem mudança no banco).
-- Aqui entram as duas imagens novas, copiando os demais campos dos registros 33 (desktop) e 36 (mobile).
INSERT INTO portfolio (src, alt, category, title, description, technologies, features, "order", link)
SELECT 'https://cdn.jsdelivr.net/gh/AntonioEduardo-Dev/portfolio-imagens@main/EnglishTutor_02.png', alt, category, title, description, technologies, features, "order", link
FROM portfolio WHERE id = 33;

INSERT INTO portfolio (src, alt, category, title, description, technologies, features, "order", link)
SELECT 'https://cdn.jsdelivr.net/gh/AntonioEduardo-Dev/portfolio-imagens@main/EnglishTutorMobile_02.png', alt, category, title, description, technologies, features, "order", link
FROM portfolio WHERE id = 36;
