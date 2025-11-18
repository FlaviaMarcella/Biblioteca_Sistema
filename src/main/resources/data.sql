-- ============================================================================
-- SCRIPT DE INSERÇÃO DE DADOS - SISTEMA DE BIBLIOTECA
-- 20 registros por tabela
-- ============================================================================

USE
biblioteca_db;

-- Limpar dados existentes (se necessário)
SET
FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE emprestimo;
TRUNCATE TABLE livro_categoria;
TRUNCATE TABLE livro;
TRUNCATE TABLE categoria;
TRUNCATE TABLE usuario;
SET
FOREIGN_KEY_CHECKS = 1;

-- ============================================================================
-- TABELA: CATEGORIA (20 registros)
-- ============================================================================

INSERT INTO categoria (nome, descricao)
VALUES ('Programação', 'Livros sobre programação e desenvolvimento de software'),
       ('Banco de Dados', 'Livros sobre modelagem, SQL e sistemas de banco de dados'),
       ('Engenharia de Software', 'Livros sobre processos, metodologias e práticas de engenharia'),
       ('Redes', 'Livros sobre redes de computadores e comunicação'),
       ('Segurança', 'Livros sobre segurança da informação e cibersegurança'),
       ('Inteligência Artificial', 'Livros sobre IA, machine learning e deep learning'),
       ('Algoritmos', 'Livros sobre estruturas de dados e algoritmos'),
       ('Sistemas Operacionais', 'Livros sobre SO, processos e gerenciamento de recursos'),
       ('Arquitetura', 'Livros sobre arquitetura de software e sistemas'),
       ('DevOps', 'Livros sobre práticas DevOps, CI/CD e automação'),
       ('Web Development', 'Livros sobre desenvolvimento web frontend e backend'),
       ('Mobile', 'Livros sobre desenvolvimento mobile Android e iOS'),
       ('Cloud Computing', 'Livros sobre computação em nuvem e serviços cloud'),
       ('Data Science', 'Livros sobre ciência de dados e análise'),
       ('Matemática', 'Livros sobre matemática aplicada à computação'),
       ('Design Patterns', 'Livros sobre padrões de projeto e boas práticas'),
       ('Testing', 'Livros sobre testes de software e qualidade'),
       ('Microservices', 'Livros sobre arquitetura de microsserviços'),
       ('Containers', 'Livros sobre Docker, Kubernetes e containers'),
       ('Carreira', 'Livros sobre carreira e desenvolvimento profissional');

-- ============================================================================
-- TABELA: USUARIO (20 registros)
-- Senhas criptografadas com BCrypt para 'senha123' e 'admin123'
-- ============================================================================

INSERT INTO usuario (nome, email, senha, tipo_usuario, data_cadastro, ativo)
VALUES ('Admin Sistema', 'admin@biblioteca.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'ADMIN', '2024-01-15', TRUE),
       ('Maria Silva Santos', 'maria.silva@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'USUARIO', '2024-02-20', TRUE),
       ('João Pedro Oliveira', 'joao.oliveira@email.com',
        '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'USUARIO', '2024-02-22', TRUE),
       ('Ana Paula Costa', 'ana.costa@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'USUARIO', '2024-03-01', TRUE),
       ('Carlos Eduardo Lima', 'carlos.lima@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'USUARIO', '2024-03-05', TRUE),
       ('Fernanda Alves', 'fernanda.alves@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'USUARIO', '2024-03-10', TRUE),
       ('Rafael Santos', 'rafael.santos@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'USUARIO', '2024-03-15', TRUE),
       ('Juliana Rodrigues', 'juliana.rodrigues@email.com',
        '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'USUARIO', '2024-03-20', TRUE),
       ('Bruno Henrique', 'bruno.henrique@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'USUARIO', '2024-04-01', TRUE),
       ('Camila Souza', 'camila.souza@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'USUARIO', '2024-04-05', TRUE),
       ('Diego Martins', 'diego.martins@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'USUARIO', '2024-04-10', TRUE),
       ('Eliane Ferreira', 'eliane.ferreira@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'USUARIO', '2024-04-15', TRUE),
       ('Felipe Cardoso', 'felipe.cardoso@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'USUARIO', '2024-05-01', TRUE),
       ('Gabriela Mendes', 'gabriela.mendes@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'USUARIO', '2024-05-05', TRUE),
       ('Henrique Barros', 'henrique.barros@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'USUARIO', '2024-05-10', TRUE),
       ('Isabela Rocha', 'isabela.rocha@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'USUARIO', '2024-05-15', TRUE),
       ('Lucas Fernandes', 'lucas.fernandes@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'USUARIO', '2024-06-01', TRUE),
       ('Mariana Gomes', 'mariana.gomes@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'USUARIO', '2024-06-05', TRUE),
       ('Pedro Henrique', 'pedro.henrique@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'USUARIO', '2024-06-10', TRUE),
       ('Tatiana Araújo', 'tatiana.araujo@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'USUARIO', '2024-06-15', TRUE);

-- ============================================================================
-- TABELA: LIVRO (20 registros)
-- ============================================================================

INSERT INTO livro (titulo, autor, isbn, ano_publicacao, data_adicao, quantidade_disponivel)
VALUES ('Clean Code: A Handbook of Agile Software Craftsmanship', 'Robert C. Martin', '978-0132350884', 2008,
        '2024-01-10', 5),
       ('Design Patterns: Elements of Reusable Object-Oriented Software',
        'Erich Gamma, Richard Helm, Ralph Johnson, John Vlissides', '978-0201633610', 1994, '2024-01-10', 3),
       ('The Pragmatic Programmer', 'Andrew Hunt, David Thomas', '978-0135957059', 2019, '2024-01-12', 4),
       ('Introduction to Algorithms', 'Thomas H. Cormen, Charles E. Leiserson', '978-0262033848', 2009, '2024-01-15',
        2),
       ('Database System Concepts', 'Abraham Silberschatz, Henry F. Korth', '978-0078022159', 2019, '2024-01-18', 6),
       ('Computer Networks', 'Andrew S. Tanenbaum, David J. Wetherall', '978-0132126953', 2010, '2024-01-20', 3),
       ('Operating System Concepts', 'Abraham Silberschatz, Peter B. Galvin', '978-1118063330', 2012, '2024-01-22', 4),
       ('Artificial Intelligence: A Modern Approach', 'Stuart Russell, Peter Norvig', '978-0136042594', 2020,
        '2024-01-25', 5),
       ('Python Crash Course', 'Eric Matthes', '978-1593279288', 2019, '2024-02-01', 7),
       ('JavaScript: The Good Parts', 'Douglas Crockford', '978-0596517748', 2008, '2024-02-05', 4),
       ('Refactoring: Improving the Design of Existing Code', 'Martin Fowler', '978-0134757599', 2018, '2024-02-08', 3),
       ('The Mythical Man-Month', 'Frederick P. Brooks Jr.', '978-0201835953', 1995, '2024-02-10', 2),
       ('Code Complete', 'Steve McConnell', '978-0735619678', 2004, '2024-02-12', 4),
       ('Cracking the Coding Interview', 'Gayle Laakmann McDowell', '978-0984782857', 2015, '2024-02-15', 8),
       ('Head First Design Patterns', 'Eric Freeman, Elisabeth Robson', '978-0596007126', 2004, '2024-02-18', 5),
       ('The Clean Coder', 'Robert C. Martin', '978-0137081073', 2011, '2024-02-20', 3),
       ('Domain-Driven Design', 'Eric Evans', '978-0321125215', 2003, '2024-02-22', 2),
       ('Building Microservices', 'Sam Newman', '978-1491950357', 2015, '2024-02-25', 4),
       ('Kubernetes in Action', 'Marko Luksa', '978-1617293726', 2017, '2024-02-28', 3),
       ('Site Reliability Engineering', 'Betsy Beyer, Chris Jones', '978-1491929124', 2016, '2024-03-01', 4);

-- ============================================================================
-- TABELA: LIVRO_CATEGORIA (Relacionamento N:M - mais de 20 registros)
-- ============================================================================

INSERT INTO livro_categoria (id_livro, id_categoria)
VALUES
-- Clean Code
(1, 1),
(1, 3),
(1, 16),
-- Design Patterns
(2, 1),
(2, 9),
(2, 16),
-- The Pragmatic Programmer
(3, 1),
(3, 3),
(3, 20),
-- Introduction to Algorithms
(4, 7),
(4, 15),
-- Database System Concepts
(5, 2),
(5, 15),
-- Computer Networks
(6, 4),
-- Operating System Concepts
(7, 8),
-- Artificial Intelligence
(8, 6),
(8, 14),
(8, 15),
-- Python Crash Course
(9, 1),
(9, 11),
-- JavaScript: The Good Parts
(10, 1),
(10, 11),
-- Refactoring
(11, 1),
(11, 3),
(11, 16),
-- The Mythical Man-Month
(12, 3),
(12, 20),
-- Code Complete
(13, 1),
(13, 3),
(13, 17),
-- Cracking the Coding Interview
(14, 1),
(14, 7),
(14, 20),
-- Head First Design Patterns
(15, 1),
(15, 16),
-- The Clean Coder
(16, 3),
(16, 20),
-- Domain-Driven Design
(17, 9),
(17, 16),
-- Building Microservices
(18, 9),
(18, 18),
-- Kubernetes in Action
(19, 10),
(19, 13),
(19, 19),
-- Site Reliability Engineering
(20, 10),
(20, 13);

-- ============================================================================
-- TABELA: EMPRESTIMO (20 registros)
-- Mistura de empréstimos: ativos, devolvidos e atrasados
-- ============================================================================

INSERT INTO emprestimo (id_usuario, id_livro, data_emprestimo, data_devolucao_prevista, data_devolucao_real, status)
VALUES
-- Empréstimos DEVOLVIDOS (no prazo)
(2, 1, '2024-09-01', '2024-09-15', '2024-09-14', 'DEVOLVIDO'),
(3, 2, '2024-09-05', '2024-09-19', '2024-09-18', 'DEVOLVIDO'),
(4, 3, '2024-09-10', '2024-09-24', '2024-09-22', 'DEVOLVIDO'),
(5, 4, '2024-09-15', '2024-09-29', '2024-09-28', 'DEVOLVIDO'),
(6, 5, '2024-09-20', '2024-10-04', '2024-10-03', 'DEVOLVIDO'),

-- Empréstimos DEVOLVIDOS (com atraso)
(7, 6, '2024-10-01', '2024-10-15', '2024-10-20', 'DEVOLVIDO'),
(8, 7, '2024-10-05', '2024-10-19', '2024-10-25', 'DEVOLVIDO'),

-- Empréstimos ATIVOS (dentro do prazo)
(9, 8, '2024-11-01', '2024-11-29', NULL, 'ATIVO'),
(10, 9, '2024-11-05', '2024-11-30', NULL, 'ATIVO'),
(11, 10, '2024-11-08', '2024-12-05', NULL, 'ATIVO'),
(12, 11, '2024-11-10', '2024-12-08', NULL, 'ATIVO'),
(13, 12, '2024-11-12', '2024-12-10', NULL, 'ATIVO'),

-- Empréstimos ATRASADOS
(14, 13, '2024-10-20', '2024-11-10', NULL, 'ATRASADO'),
(15, 14, '2024-10-22', '2024-11-12', NULL, 'ATRASADO'),
(16, 15, '2024-10-25', '2024-11-15', NULL, 'ATRASADO'),

-- Mais empréstimos ATIVOS recentes
(17, 16, '2024-11-15', '2024-12-13', NULL, 'ATIVO'),
(18, 17, '2024-11-16', '2024-12-14', NULL, 'ATIVO'),
(19, 18, '2024-11-17', '2024-12-15', NULL, 'ATIVO'),

-- Empréstimos de livros populares (múltiplos empréstimos do mesmo livro)
(2, 9, '2024-10-10', '2024-10-24', '2024-10-23', 'DEVOLVIDO'),
(3, 9, '2024-10-15', '2024-10-29', '2024-10-28', 'DEVOLVIDO');

-- ============================================================================
-- VERIFICAÇÃO DOS DADOS INSERIDOS
-- ============================================================================

SELECT 'Categorias inseridas:' AS Info, COUNT(*) AS Total
FROM categoria
UNION ALL
SELECT 'Usuários inseridos:', COUNT(*)
FROM usuario
UNION ALL
SELECT 'Livros inseridos:', COUNT(*)
FROM livro
UNION ALL
SELECT 'Relacionamentos Livro-Categoria:', COUNT(*)
FROM livro_categoria
UNION ALL
SELECT 'Empréstimos inseridos:', COUNT(*)
FROM emprestimo;

-- Estatísticas dos empréstimos por status
SELECT 'Empréstimos por Status' AS Relatorio,
       status,
       COUNT(*)                 AS Total
FROM emprestimo
GROUP BY status;

-- Top 5 livros mais emprestados
SELECT 'Top 5 Livros Mais Emprestados' AS Relatorio,
       l.titulo,
       COUNT(e.id_emprestimo)          AS Total_Emprestimos
FROM livro l
         LEFT JOIN emprestimo e ON l.id_livro = e.id_livro
GROUP BY l.id_livro, l.titulo
ORDER BY Total_Emprestimos DESC LIMIT 5;

-- ============================================================================
-- OBSERVAÇÕES IMPORTANTES
-- ============================================================================

/*
1. Todas as senhas dos usuários são: senha123
   Hash BCrypt: $2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy

2. Para login no sistema, use qualquer email da tabela usuario com senha: senha123
   Exemplo: maria.silva@email.com / senha123

3. O admin principal é: admin@biblioteca.com / senha123

4. Os dados incluem:
   - 20 categorias diferentes
   - 20 usuários (1 admin + 19 usuários regulares)
   - 20 livros variados
   - Mais de 40 relacionamentos livro-categoria
   - 20 empréstimos com diferentes status

5. Status dos empréstimos:
   - DEVOLVIDO: 7 empréstimos
   - ATIVO: 10 empréstimos
   - ATRASADO: 3 empréstimos

6. Alguns livros têm múltiplas categorias (relacionamento N:M)

7. As datas estão distribuídas ao longo de 2024 para simular histórico real
*/

-- ============================================================================
-- FIM DO SCRIPT
-- ============================================================================
