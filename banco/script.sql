-- Database: 
CREATE DATABASE IF NOT EXISTS `chuleta_quente` DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;

USE `chuleta_quente`;

-- --------------------------------------------------------
-- Estrutura da tabela `produtos`
CREATE TABLE `produtos` (
  `id` int(11) NOT NULL,
  `tipo_id` int(11) NOT NULL,
  `descricao` varchar(100) NOT NULL,
  `resumo` varchar(1000) DEFAULT NULL,
  `valor` decimal(9, 2) DEFAULT NULL,
  `imagem` varchar(50) DEFAULT NULL,
  `destaque` enum('Sim', 'Não') NOT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8;

-- Extraindo dados da tabela `produtos`
INSERT INTO
  `produtos` (
    `id`,
    `tipo_id`,
    `descricao`,
    `resumo`,
    `valor`,
    `imagem`,
    `destaque`
  )
VALUES
  (
    1,
    1,
    'Picanha ao alho',
    ' Esta e a combinação do sabor inconfundível da picanha com o aroma acentuado do alho. Condimento que casa perfeitamente com este corte nobre',
    49.90,
    'picanha_alho.jpg',
    'Sim'
  ),
  (
    2,
    1,
    'Fraldinha',
    'Uma das carnes mais suculentas do cardápio. Requintada, com maciez particular e pouca gordura, e uma carne que chama atenção pela sua textura',
    29.90,
    'fraldinha.jpg',
    'Não'
  ),
  (
    3,
    1,
    'Costela',
    'A mais procurada! Feita na churrasqueira ou ao fogo de chão, e preparada por mais de 08 horas para atingir o ponto ideal e torna-la a referência de nossa churrascaria',
    39.90,
    'costelona.jpg',
    'Sim'
  ),
  (
    4,
    1,
    'Cupim',
    'Uma referência especial dos paulistas. Bastante gordurosa e macia, o cupim e uma carne fibrosa, que se desfia quando bem preparada ',
    47.90,
    'cupim.jpg',
    'Sim'
  ),
  (
    5,
    1,
    'Picanha ',
    'Considerada por muitos como a mais nobre e procurada carne de churrasco, a picanha pode ser servida ao ponto , mal passada ou bem passada. Suculenta e com sua característica capa de gordura',
    72.90,
    'picanha_sem.jpg',
    'Não'
  ),
  (
    6,
    1,
    'Apfelstrudel',
    'Sobremesa tradicional austro-germânica e um delicioso folhado de maça e canela com sorvete',
    12.60,
    'strudel.jpg',
    'Não'
  ),
  (
    7,
    1,
    'Alcatra',
    'Carne com muitas fibras, porém macia. Sua lateral apresenta uma boa parcela de gordura. Equilibrando de forma harmônica maciez e fibras.',
    36.28,
    'alcatra_pedra.jpg',
    'Não'
  ),
  (
    8,
    1,
    'Maminha',
    'Vem da parte inferior da Alcatra. E uma carne com fibras, porém macia e saborosa.',
    31.90,
    'maminha.jpg',
    'Não'
  ),
  (
    9,
    2,
    'Abacaxii',
    'Abacaxi assado com canela ao creme de leite condensado ',
    16.95,
    'abacaxi.jpg',
    'Não'
  );

-- Indexes for table `produtos`
ALTER TABLE
  `produtos`
ADD
  PRIMARY KEY (`id`);

-- AUTO_INCREMENT for table `produtos`
ALTER TABLE
  `produtos`
MODIFY
  `id` int(11) NOT NULL AUTO_INCREMENT,
  AUTO_INCREMENT = 10;

<<<<<<< HEAD
-- -- Estrutura para tabela `tipos`
=======
-- Estrutura para tabela `tipos`
>>>>>>> a754c10b7015580679f0efb35d71ab6cfaaf9ac3
CREATE TABLE `tipos` (
  `id` int(11) NOT NULL,
  `sigla` varchar(3) NOT NULL,
  `rotulo` varchar(15) NOT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8;

<<<<<<< HEAD
-- -- Despejando dados para a tabela `tipos`
=======
-- Despejando dados para a tabela `tipos`
>>>>>>> a754c10b7015580679f0efb35d71ab6cfaaf9ac3
INSERT INTO
  `tipos` (`id`, `sigla`, `rotulo`)
VALUES
  (1, 'chu', 'Churrasco'),
  (2, 'sob', 'Sobremesa');

<<<<<<< HEAD
-- -- Índices de tabela `tipos`
=======
-- Índices de tabela `tipos`
>>>>>>> a754c10b7015580679f0efb35d71ab6cfaaf9ac3
ALTER TABLE
  `tipos`
ADD
  PRIMARY KEY (`id`);

<<<<<<< HEAD
-- -- AUTO_INCREMENT de tabela `tipos`
=======
-- AUTO_INCREMENT de tabela `tipos`
>>>>>>> a754c10b7015580679f0efb35d71ab6cfaaf9ac3
ALTER TABLE
  `tipos`
MODIFY
  `id` int(11) NOT NULL AUTO_INCREMENT,
  AUTO_INCREMENT = 3;

<<<<<<< HEAD
-- -- Estrutura para tabela `tipos`
=======
-- Estrutura para tabela `tipos`
>>>>>>> a754c10b7015580679f0efb35d71ab6cfaaf9ac3
CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `login` varchar(30) NOT NULL,
  `senha` varchar(32) NOT NULL,
  `nivel` ENUM('sup', 'com') NOT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8;

-- Inserindo Dados na Tabela `usuarios'
INSERT INTO
  `usuarios` (`id`, `login`, `senha`, `nivel`)
VALUES
  (1, 'senac', md5('1234'), 'sup'),
  (2, 'joao', md5('456'), 'com'),
  (3, 'maria', md5('789'), 'com'),
  (4, 'well', md5('1234'), 'sup');

-- Índices de tabela `tipos`
ALTER TABLE
  `usuarios`
ADD
  PRIMARY KEY (`id`),
ADD
  UNIQUE KEY `login_uniq`(`login`);

-- AUTO_INCREMENT de tabela `tipos`
ALTER TABLE
  `usuarios`
MODIFY
  `id` int(11) NOT NULL AUTO_INCREMENT,
  AUTO_INCREMENT = 5;

-- Chave estrangeira
ALTER TABLE
  `produtos`
ADD
<<<<<<< HEAD
  CONSTRAINT `tipo_id_fk` FOREIGN KEY (`tipo_id`) REFERENCES `tipos`(`id`);
=======
  CONSTRAINT `tipo_id_fk` FOREIGN KEY (`tipo_id`) REFERENCES `tipos`(`id`) ON DELETE no action ON UPDATE no action;
>>>>>>> a754c10b7015580679f0efb35d71ab6cfaaf9ac3

-- Criando a view vw_produtos
CREATE VIEW vw_produtos AS
SELECT
  p.id,
  p.tipo_id,
  t.sigla,
  t.rotulo,
  p.descricao,
  p.resumo,
  p.valor,
  p.imagem,
  p.destaque
FROM
  produtos p
  JOIN tipos t
WHERE
  p.tipo_id = t.id;

COMMIT;

-- Cria a tabela de cliente
CREATE TABLE `cliente` (
  `id` INT(11) PRIMARY KEY NOT NULL AUTO_INCREMENT,
  `usuario_id` INT NOT NULL,
  `nome` VARCHAR(100) NOT NULL UNIQUE,
  `email` VARCHAR(100) NOT NULL UNIQUE,
  `cpf` CHAR(14) NOT NULL UNIQUE,
  `senha` VARCHAR(80) NOT NULL,
  -- Exemplo de FK se desejar ligar com a tabela usuarios
  -- FOREIGN KEY (`usuario_id`) REFERENCES `usuarios`(`id`)
  -- ON DELETE NO ACTION ON UPDATE NO ACTION
  -- mas isso só vai funcionar se existir a tabela usuarios
  -- Se não existir, pode remover a linha acima
  KEY (`email`),
  -- redundante, mas ajuda em performance
  KEY (`cpf`) -- redundante, mas ajuda em performance
) ENGINE = InnoDB DEFAULT CHARSET = utf8;

-- DELIMITER $$

-- CREATE TRIGGER before_insert_cliente BEFORE
-- INSERT
--   ON cliente FOR EACH ROW BEGIN
-- SET NEW.senha = MD5(NEW.senha);
-- END$$

-- DELIMITER ;


   -- CREATE TABLE IF NOT EXISTS cliente (
  --     id INT INT(11) PRIMARY KEY NOT NULL AUTO_INCREMENT,
  --     usuario_id INT NOT NULL,
  --     nome VARCHAR(100) NOT NULL UNIQUE,
  --     email VARCHAR(100) NOT NULL UNIQUE,
  --     cpf char(14) NOT NULL UNIQUE,
  --     senha VARCHAR(80) NOT NULL,
  --     FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
  -- );
  -- Cria a tabela reserva
  CREATE TABLE `reserva` (
    `id` INT(11) PRIMARY KEY AUTO_INCREMENT NOT NULL,
    `cliente_nome` VARCHAR(100) NOT NULL,
    `cliente_cpf` CHAR(14) NOT NULL,
    `cliente_email` VARCHAR(100) NOT NULL,
    `data` DATE NOT NULL,
    `horario` TIME NOT NULL,
    `num_pessoas` INT(2) NOT NULL,
    `num_mesa` INT(2) NULL,
    `motivo` VARCHAR(70) NOT NULL,
    `ativo` BIT NOT NULL DEFAULT 0
  ) ENGINE = InnoDB DEFAULT CHARSET = utf8;