insert into Cliente (nome,telefone,email) values
('Pedro Henrique','85999567823','pedro1512@gmail.com'),
('Ana Isabella','85980012521','isabella1648@gmail.com'),
('Joao Pedro','8599018828','joaopedro48@gmail.com'),
('Mariana Silva','859997856','marianasilva@gmail.com'),
('Daniel Ferreira','859463512','danielferreira26@gmail.com'),
('Carlos Henrique', 'carlos@gmail.com', '85999990001'),
('Fernanda Lima', 'fernanda@gmail.com', '85999990002'),
('Lucas Andrade', 'lucas@gmail.com', '85999990003'),
('Juliana Rocha', 'juliana@gmail.com', '85999990004'),
('Rafael Sousa', 'rafael@gmail.com', '85999990005')
;

insert into Produtos (id_categoria,nome,preco,estoque) values
(1,'Dell Inspiron I15-i120k-a35p',175.00,6),
(1,'Acer Nitro V ANV15-51-57WS',240.00,5),
(2,'Computador Gamer Lilith V',140.00,6),
(2,'PC Gamer Mancer',180.00,4),
(3,'Samsung Galaxy S21 FE',170.00,2),
(3,'iPhone 14 (128GB)',180.00,3)
;

INSERT INTO Categoria (nome_categoria) VALUES
('Notebook'),
('PC'),
('Celular')
;

INSERT INTO locacao(id_cliente, data_locacao, status) VALUES
(1, '2026-05-09', 'Ativa'),
(2, '2026-02-10', 'Finalizada'),
(3, '2026-03-11', 'Pendente'),
(2, '2026-02-12', 'Ativa'),
(4, '2026-04-13', 'Finalizada'),
(2, '2026-05-19', 'Ativa'),
(3, '2026-05-20', 'Pendente'),
(4, '2026-05-21', 'Finalizada'),
(5, '2026-05-22', 'Ativa'),
(1, '2026-05-23', 'Pendente');

INSERT INTO itens_locacao (id_locacao, id_produtos, quantidade) VALUES
(1, 1, 1),
(1, 5, 2),
(2, 3, 2),
(3, 2, 3),
(4, 6, 1),
(10, 6, 1),
(11, 2, 1),
(12, 4, 3),
(13, 1, 2),
(14, 5, 1);
