-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 06/11/2025 às 11:14
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `geretech`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `agenda`
--

CREATE TABLE `agenda` (
  `id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `data_inicio` datetime NOT NULL,
  `data_fim` datetime NOT NULL,
  `local` varchar(255) DEFAULT NULL,
  `tipo` enum('reuniao','ligacao','visita','evento','lembrete') DEFAULT 'reuniao',
  `status` enum('agendado','confirmado','cancelado','realizado') DEFAULT 'agendado',
  `usuario_id` int(11) DEFAULT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `agenda_participantes`
--

CREATE TABLE `agenda_participantes` (
  `id` int(11) NOT NULL,
  `agenda_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `confirmado` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `alertas_sistema`
--

CREATE TABLE `alertas_sistema` (
  `id` int(11) NOT NULL,
  `tipo` varchar(100) NOT NULL,
  `titulo` varchar(255) DEFAULT NULL,
  `mensagem` text DEFAULT NULL,
  `severidade` enum('info','warning','error','critical') DEFAULT 'info',
  `origem` varchar(100) DEFAULT NULL,
  `dados_contexto` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`dados_contexto`)),
  `resolvido` tinyint(1) DEFAULT 0,
  `resolvido_por` int(11) DEFAULT NULL,
  `data_resolucao` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `alert_notifications`
--

CREATE TABLE `alert_notifications` (
  `id` int(11) NOT NULL,
  `alert_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `message` text NOT NULL,
  `severity` enum('low','medium','high','critical') DEFAULT 'medium',
  `is_read` tinyint(1) DEFAULT 0,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `alert_thresholds`
--

CREATE TABLE `alert_thresholds` (
  `id` int(11) NOT NULL,
  `metric_type` varchar(50) NOT NULL,
  `metric_name` varchar(100) NOT NULL,
  `warning_threshold` decimal(10,2) NOT NULL,
  `critical_threshold` decimal(10,2) NOT NULL,
  `comparison_operator` enum('>','<','>=','<=','=','!=') DEFAULT '>',
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `alert_thresholds`
--

INSERT INTO `alert_thresholds` (`id`, `metric_type`, `metric_name`, `warning_threshold`, `critical_threshold`, `comparison_operator`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'system', 'cpu_usage', 80.00, 95.00, '>', 1, '2025-10-20 23:31:46', '2025-10-20 23:31:46'),
(2, 'system', 'memory_usage', 85.00, 95.00, '>', 1, '2025-10-20 23:31:46', '2025-10-20 23:31:46'),
(3, 'system', 'disk_usage', 80.00, 90.00, '>', 1, '2025-10-20 23:31:46', '2025-10-20 23:31:46'),
(4, 'performance', 'response_time', 2.00, 5.00, '>', 1, '2025-10-20 23:31:46', '2025-10-20 23:31:46'),
(5, 'users', 'concurrent_users', 80.00, 100.00, '>', 1, '2025-10-20 23:31:46', '2025-10-20 23:31:46'),
(6, 'database', 'connection_count', 50.00, 80.00, '>', 1, '2025-10-20 23:31:46', '2025-10-20 23:31:46'),
(7, 'errors', 'error_rate', 5.00, 10.00, '>', 1, '2025-10-20 23:31:46', '2025-10-20 23:31:46');

-- --------------------------------------------------------

--
-- Estrutura para tabela `analises_vendas`
--

CREATE TABLE `analises_vendas` (
  `id` int(11) NOT NULL,
  `periodo_inicio` date NOT NULL,
  `periodo_fim` date NOT NULL,
  `produto_id` int(11) DEFAULT NULL,
  `categoria_id` int(11) DEFAULT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `quantidade_vendida` decimal(10,3) DEFAULT 0.000,
  `valor_total` decimal(10,2) DEFAULT 0.00,
  `margem_lucro` decimal(5,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `api_rate_limits`
--

CREATE TABLE `api_rate_limits` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `endpoint` varchar(255) NOT NULL,
  `requests_count` int(11) DEFAULT 0,
  `window_start` timestamp NOT NULL DEFAULT current_timestamp(),
  `limit_exceeded` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `api_tokens`
--

CREATE TABLE `api_tokens` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `token` varchar(255) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `permissoes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`permissoes`)),
  `expires_at` datetime DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `ultimo_uso` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `arquivos_anexos`
--

CREATE TABLE `arquivos_anexos` (
  `id` int(11) NOT NULL,
  `nome_original` varchar(255) NOT NULL,
  `nome_arquivo` varchar(255) NOT NULL,
  `caminho` varchar(500) NOT NULL,
  `tamanho_bytes` int(11) DEFAULT NULL,
  `tipo_mime` varchar(100) DEFAULT NULL,
  `tabela_origem` varchar(50) DEFAULT NULL,
  `registro_id` int(11) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `atualizacoes_aplicadas`
--

CREATE TABLE `atualizacoes_aplicadas` (
  `id` int(11) NOT NULL,
  `versao_id` int(11) NOT NULL,
  `data_aplicacao` datetime NOT NULL,
  `aplicado_por` int(11) DEFAULT NULL,
  `status` enum('sucesso','erro','rollback') DEFAULT 'sucesso',
  `log_aplicacao` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `audit_alerts`
--

CREATE TABLE `audit_alerts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `alert_type` varchar(100) NOT NULL,
  `severity` enum('low','medium','high','critical') NOT NULL DEFAULT 'medium',
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `trigger_conditions` longtext DEFAULT NULL COMMENT 'JSON com condi????es que dispararam o alerta',
  `related_log_ids` longtext DEFAULT NULL COMMENT 'JSON com IDs dos logs relacionados',
  `is_acknowledged` tinyint(1) NOT NULL DEFAULT 0,
  `acknowledged_by` int(11) DEFAULT NULL,
  `acknowledged_at` timestamp NULL DEFAULT NULL,
  `acknowledgment_notes` text DEFAULT NULL,
  `is_resolved` tinyint(1) NOT NULL DEFAULT 0,
  `resolved_by` int(11) DEFAULT NULL,
  `resolved_at` timestamp NULL DEFAULT NULL,
  `resolution_notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Alertas gerados pelo sistema de auditoria';

-- --------------------------------------------------------

--
-- Estrutura para tabela `audit_config`
--

CREATE TABLE `audit_config` (
  `id` int(11) NOT NULL,
  `config_key` varchar(100) NOT NULL,
  `config_value` longtext DEFAULT NULL,
  `config_type` enum('string','integer','boolean','json','array') NOT NULL DEFAULT 'string',
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Configura????es do sistema de auditoria';

-- --------------------------------------------------------

--
-- Estrutura para tabela `audit_data_changes`
--

CREATE TABLE `audit_data_changes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `audit_log_id` bigint(20) UNSIGNED NOT NULL,
  `table_name` varchar(100) NOT NULL,
  `record_id` varchar(100) NOT NULL,
  `operation` enum('create','read','update','delete') NOT NULL,
  `field_name` varchar(100) DEFAULT NULL,
  `old_value` longtext DEFAULT NULL,
  `new_value` longtext DEFAULT NULL,
  `data_type` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Registro detalhado de altera????es de dados';

-- --------------------------------------------------------

--
-- Estrutura para tabela `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `table_name` varchar(64) NOT NULL,
  `record_id` varchar(255) NOT NULL,
  `action` enum('CREATE','UPDATE','DELETE','LOGIN','LOGOUT','ACCESS') NOT NULL,
  `old_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`old_values`)),
  `new_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`new_values`)),
  `changes_summary` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `session_id` varchar(128) DEFAULT NULL,
  `request_id` varchar(64) DEFAULT NULL,
  `severity` enum('LOW','MEDIUM','HIGH','CRITICAL') DEFAULT 'LOW',
  `category` varchar(50) DEFAULT 'GENERAL',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `audit_security_events`
--

CREATE TABLE `audit_security_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `audit_log_id` bigint(20) UNSIGNED NOT NULL,
  `event_category` varchar(100) NOT NULL COMMENT 'Categoria do evento de seguran??a',
  `severity` enum('low','medium','high','critical') NOT NULL DEFAULT 'medium',
  `threat_type` varchar(100) DEFAULT NULL,
  `source_ip` varchar(45) DEFAULT NULL,
  `target_resource` varchar(255) DEFAULT NULL,
  `attack_vector` varchar(255) DEFAULT NULL,
  `mitigation_action` text DEFAULT NULL,
  `is_blocked` tinyint(1) NOT NULL DEFAULT 0,
  `risk_score` decimal(5,2) DEFAULT NULL COMMENT 'Pontua????o de risco (0-100)',
  `additional_data` longtext DEFAULT NULL COMMENT 'JSON com dados adicionais',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Eventos espec??ficos de seguran??a';

-- --------------------------------------------------------

--
-- Estrutura para tabela `audit_sessions`
--

CREATE TABLE `audit_sessions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `session_id` varchar(255) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `login_time` timestamp NULL DEFAULT NULL,
  `logout_time` timestamp NULL DEFAULT NULL,
  `last_activity` timestamp NULL DEFAULT NULL,
  `total_actions` int(11) NOT NULL DEFAULT 0,
  `is_suspicious` tinyint(1) NOT NULL DEFAULT 0,
  `session_data` longtext DEFAULT NULL COMMENT 'JSON com dados da sess??o',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Sess??es de usu??rios para auditoria';

-- --------------------------------------------------------

--
-- Estrutura para tabela `audit_statistics`
--

CREATE TABLE `audit_statistics` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `stat_date` date NOT NULL,
  `stat_hour` tinyint(4) DEFAULT NULL COMMENT 'Hora (0-23) para estat??sticas hor??rias',
  `module` varchar(100) DEFAULT NULL,
  `event_type` varchar(100) DEFAULT NULL,
  `event_level` enum('info','warning','error','critical','security') DEFAULT NULL,
  `total_events` int(11) NOT NULL DEFAULT 0,
  `unique_users` int(11) NOT NULL DEFAULT 0,
  `unique_ips` int(11) NOT NULL DEFAULT 0,
  `avg_execution_time` decimal(10,4) DEFAULT NULL,
  `max_execution_time` decimal(10,4) DEFAULT NULL,
  `total_memory_usage` bigint(20) DEFAULT NULL,
  `error_count` int(11) NOT NULL DEFAULT 0,
  `security_events` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Estat??sticas agregadas de auditoria';

-- --------------------------------------------------------

--
-- Estrutura para tabela `automacoes_marketing`
--

CREATE TABLE `automacoes_marketing` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `trigger_evento` varchar(100) DEFAULT NULL,
  `condicoes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`condicoes`)),
  `acoes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`acoes`)),
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `avaliacoes_desempenho`
--

CREATE TABLE `avaliacoes_desempenho` (
  `id` int(11) NOT NULL,
  `funcionario_id` int(11) NOT NULL,
  `avaliador_id` int(11) NOT NULL,
  `periodo_inicio` date NOT NULL,
  `periodo_fim` date NOT NULL,
  `nota_final` decimal(4,2) DEFAULT NULL,
  `comentarios` text DEFAULT NULL,
  `metas_atingidas` text DEFAULT NULL,
  `pontos_melhoria` text DEFAULT NULL,
  `plano_desenvolvimento` text DEFAULT NULL,
  `data_avaliacao` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `backups`
--

CREATE TABLE `backups` (
  `id` int(11) NOT NULL,
  `filename` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_size` bigint(20) NOT NULL DEFAULT 0,
  `backup_type` enum('full','incremental','differential','manual') NOT NULL DEFAULT 'manual',
  `compression_type` varchar(20) DEFAULT 'gzip',
  `status` enum('pending','running','completed','failed','corrupted') NOT NULL DEFAULT 'pending',
  `progress` tinyint(3) UNSIGNED DEFAULT 0,
  `tables_included` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`tables_included`)),
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `completed_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `checksum` varchar(64) DEFAULT NULL,
  `error_message` text DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `backups_sistema`
--

CREATE TABLE `backups_sistema` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `tipo` enum('completo','incremental','diferencial') DEFAULT 'completo',
  `tamanho_bytes` bigint(20) DEFAULT NULL,
  `caminho_arquivo` varchar(500) DEFAULT NULL,
  `data_backup` datetime NOT NULL,
  `data_expiracao` datetime DEFAULT NULL,
  `status` enum('em_progresso','concluido','erro') DEFAULT 'em_progresso',
  `erro_mensagem` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `backup_configuracoes`
--

CREATE TABLE `backup_configuracoes` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `tipo` enum('automatico','manual') DEFAULT 'manual',
  `frequencia` enum('diario','semanal','mensal') DEFAULT 'diario',
  `caminho` varchar(500) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `ultimo_backup` datetime DEFAULT NULL,
  `proximo_backup` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `badges`
--

CREATE TABLE `badges` (
  `id` int(11) NOT NULL,
  `badge_name` varchar(100) NOT NULL,
  `badge_slug` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `icon` varchar(100) DEFAULT NULL,
  `category` enum('activity','achievement','milestone','special') DEFAULT 'achievement',
  `points_reward` int(11) DEFAULT 0,
  `rarity` enum('common','uncommon','rare','epic','legendary') DEFAULT 'common',
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `badges`
--

INSERT INTO `badges` (`id`, `badge_name`, `badge_slug`, `description`, `icon`, `category`, `points_reward`, `rarity`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Primeiro Login', 'first_login', 'Fez o primeiro login no sistema', 'fas fa-sign-in-alt', 'milestone', 10, 'common', 1, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(2, 'Perfil Completo', 'complete_profile', 'Completou 100% do perfil', 'fas fa-user-check', 'achievement', 25, 'common', 1, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(3, 'Primeira Tarefa', 'first_task', 'Completou a primeira tarefa', 'fas fa-check-circle', 'milestone', 15, 'common', 1, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(4, 'Produtivo', 'productive', 'Completou 10 tarefas', 'fas fa-fire', 'achievement', 50, 'uncommon', 1, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(5, 'Workaholic', 'workaholic', 'Completou 50 tarefas', 'fas fa-briefcase', 'achievement', 150, 'rare', 1, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(6, 'Colaborador', 'collaborator', 'Participou de 5 projetos', 'fas fa-handshake', 'achievement', 75, 'uncommon', 1, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(7, 'L??der', 'leader', 'Liderou um projeto', 'fas fa-chess-king', 'achievement', 100, 'rare', 1, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(8, 'Pontual', 'punctual', 'Entregou 5 tarefas no prazo', 'fas fa-clock', 'achievement', 60, 'uncommon', 1, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(9, 'Inovador', 'innovator', 'Sugeriu uma melhoria implementada', 'fas fa-lightbulb', 'special', 200, 'epic', 1, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(10, 'Veterano', 'veteran', 'Ativo por 1 ano', 'fas fa-medal', 'milestone', 300, 'legendary', 1, '2025-10-20 23:32:05', '2025-10-20 23:32:05');

-- --------------------------------------------------------

--
-- Estrutura para tabela `bancos`
--

CREATE TABLE `bancos` (
  `id` int(11) NOT NULL,
  `codigo` varchar(10) DEFAULT NULL,
  `nome` varchar(255) NOT NULL,
  `site` varchar(255) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `banners_promocionais`
--

CREATE TABLE `banners_promocionais` (
  `id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `imagem` varchar(500) DEFAULT NULL,
  `link` varchar(500) DEFAULT NULL,
  `posicao` enum('topo','meio','rodape','lateral') DEFAULT 'topo',
  `data_inicio` date NOT NULL,
  `data_fim` date NOT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `ordem` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `base_conhecimento`
--

CREATE TABLE `base_conhecimento` (
  `id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `conteudo` text DEFAULT NULL,
  `categoria` varchar(100) DEFAULT NULL,
  `tags` varchar(500) DEFAULT NULL,
  `autor_id` int(11) DEFAULT NULL,
  `visualizacoes` int(11) DEFAULT 0,
  `util_sim` int(11) DEFAULT 0,
  `util_nao` int(11) DEFAULT 0,
  `status` enum('rascunho','publicado','arquivado') DEFAULT 'rascunho',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `beneficios`
--

CREATE TABLE `beneficios` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `tipo` enum('desconto','adicional') DEFAULT 'adicional',
  `valor_fixo` decimal(10,2) DEFAULT NULL,
  `percentual` decimal(5,2) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `blockchain_transactions`
--

CREATE TABLE `blockchain_transactions` (
  `id` bigint(20) NOT NULL,
  `transaction_hash` varchar(255) NOT NULL,
  `block_number` bigint(20) DEFAULT NULL,
  `transaction_type` varchar(50) DEFAULT NULL,
  `from_address` varchar(255) DEFAULT NULL,
  `to_address` varchar(255) DEFAULT NULL,
  `amount` decimal(20,8) DEFAULT NULL,
  `gas_used` bigint(20) DEFAULT NULL,
  `transaction_fee` decimal(20,8) DEFAULT NULL,
  `status` enum('pending','confirmed','failed') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `blocked_ips`
--

CREATE TABLE `blocked_ips` (
  `id` int(11) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `block_reason` text NOT NULL,
  `blocked_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `blocked_until` timestamp NULL DEFAULT NULL,
  `blocked_by` int(11) DEFAULT NULL,
  `is_permanent` tinyint(1) DEFAULT 0,
  `attempt_count` int(11) DEFAULT 1,
  `last_attempt` timestamp NOT NULL DEFAULT current_timestamp(),
  `whitelist_requested` tinyint(1) DEFAULT 0,
  `whitelist_approved` tinyint(1) DEFAULT 0,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IPs bloqueados por atividade suspeita';

--
-- Acionadores `blocked_ips`
--
DELIMITER $$
CREATE TRIGGER `ip_blocked_audit` AFTER INSERT ON `blocked_ips` FOR EACH ROW BEGIN
    INSERT INTO security_logs (
        log_type, user_id, ip_address, action_performed, severity, additional_data
    ) VALUES (
        'security_incident',
        NEW.blocked_by,
        NEW.ip_address,
        'IP bloqueado por atividade suspeita',
        'warning',
        JSON_OBJECT(
            'block_reason', NEW.block_reason,
            'is_permanent', NEW.is_permanent,
            'attempt_count', NEW.attempt_count
        )
    );
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `cache_entries`
--

CREATE TABLE `cache_entries` (
  `cache_key` varchar(255) NOT NULL,
  `cache_value` longtext DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `caixa`
--

CREATE TABLE `caixa` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `data_abertura` datetime NOT NULL,
  `data_fechamento` datetime DEFAULT NULL,
  `saldo_inicial` decimal(10,2) DEFAULT 0.00,
  `saldo_final` decimal(10,2) DEFAULT NULL,
  `total_entradas` decimal(10,2) DEFAULT 0.00,
  `total_saidas` decimal(10,2) DEFAULT 0.00,
  `status` enum('aberto','fechado') DEFAULT 'aberto',
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `caixa_movimentacoes`
--

CREATE TABLE `caixa_movimentacoes` (
  `id` int(11) NOT NULL,
  `caixa_id` int(11) NOT NULL,
  `tipo` enum('entrada','saida','sangria','suprimento') NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `descricao` text DEFAULT NULL,
  `forma_pagamento_id` int(11) DEFAULT NULL,
  `venda_id` int(11) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `calculos_impostos`
--

CREATE TABLE `calculos_impostos` (
  `id` int(11) NOT NULL,
  `venda_id` int(11) DEFAULT NULL,
  `compra_id` int(11) DEFAULT NULL,
  `imposto_id` int(11) NOT NULL,
  `base_calculo` decimal(15,2) DEFAULT NULL,
  `aliquota` decimal(5,2) DEFAULT NULL,
  `valor_imposto` decimal(15,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `campanhas_destinatarios`
--

CREATE TABLE `campanhas_destinatarios` (
  `id` int(11) NOT NULL,
  `campanha_id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `enviado` tinyint(1) DEFAULT 0,
  `data_envio` datetime DEFAULT NULL,
  `aberto` tinyint(1) DEFAULT 0,
  `data_abertura` datetime DEFAULT NULL,
  `clicou` tinyint(1) DEFAULT 0,
  `data_clique` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `campanhas_marketing`
--

CREATE TABLE `campanhas_marketing` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `tipo` enum('email','sms','whatsapp','push','banner') NOT NULL,
  `assunto` varchar(255) DEFAULT NULL,
  `conteudo` text DEFAULT NULL,
  `data_inicio` datetime NOT NULL,
  `data_fim` datetime DEFAULT NULL,
  `status` enum('rascunho','agendada','enviando','enviada','pausada','cancelada') DEFAULT 'rascunho',
  `total_destinatarios` int(11) DEFAULT 0,
  `total_enviados` int(11) DEFAULT 0,
  `total_abertos` int(11) DEFAULT 0,
  `total_cliques` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `canais_venda`
--

CREATE TABLE `canais_venda` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `tipo` enum('loja_fisica','ecommerce','marketplace','whatsapp','instagram') NOT NULL,
  `url` varchar(500) DEFAULT NULL,
  `configuracao` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`configuracao`)),
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `cargos`
--

CREATE TABLE `cargos` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `salario_base` decimal(10,2) DEFAULT NULL,
  `nivel` varchar(50) DEFAULT NULL,
  `departamento_id` int(11) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `carrinho_compras`
--

CREATE TABLE `carrinho_compras` (
  `id` int(11) NOT NULL,
  `sessao_id` varchar(255) DEFAULT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `canal_id` int(11) DEFAULT NULL,
  `data_criacao` datetime DEFAULT current_timestamp(),
  `data_atualizacao` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `ativo` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `carrinho_itens`
--

CREATE TABLE `carrinho_itens` (
  `id` int(11) NOT NULL,
  `carrinho_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `cartoes_credito`
--

CREATE TABLE `cartoes_credito` (
  `id` int(11) NOT NULL,
  `banco_id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `numero_final` varchar(4) DEFAULT NULL,
  `limite` decimal(10,2) DEFAULT NULL,
  `dia_vencimento` int(11) DEFAULT NULL,
  `dia_fechamento` int(11) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `categorias`
--

CREATE TABLE `categorias` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `data_criacao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `categorias_financeiras`
--

CREATE TABLE `categorias_financeiras` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `tipo` enum('receita','despesa') NOT NULL,
  `descricao` text DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `categorias_produtos`
--

CREATE TABLE `categorias_produtos` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `categoria_pai_id` int(11) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `categorias_servicos`
--

CREATE TABLE `categorias_servicos` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `centros_custo`
--

CREATE TABLE `centros_custo` (
  `id` int(11) NOT NULL,
  `codigo` varchar(20) DEFAULT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `centro_pai_id` int(11) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `certificados_digitais`
--

CREATE TABLE `certificados_digitais` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `arquivo_certificado` varchar(500) DEFAULT NULL,
  `senha` varchar(255) DEFAULT NULL,
  `data_validade` date DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `cest`
--

CREATE TABLE `cest` (
  `id` int(11) NOT NULL,
  `codigo` varchar(20) DEFAULT NULL,
  `descricao` text NOT NULL,
  `ncm_id` int(11) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `cfop`
--

CREATE TABLE `cfop` (
  `id` int(11) NOT NULL,
  `codigo` varchar(10) DEFAULT NULL,
  `descricao` text NOT NULL,
  `aplicacao` enum('entrada','saida','ambos') DEFAULT 'ambos',
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chamados_suporte`
--

CREATE TABLE `chamados_suporte` (
  `id` int(11) NOT NULL,
  `numero` varchar(20) DEFAULT NULL,
  `titulo` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `usuario_solicitante_id` int(11) DEFAULT NULL,
  `categoria` enum('tecnico','comercial','financeiro','outros') DEFAULT 'tecnico',
  `prioridade` enum('baixa','media','alta','urgente') DEFAULT 'media',
  `status` enum('aberto','em_andamento','aguardando_cliente','resolvido','fechado') DEFAULT 'aberto',
  `responsavel_id` int(11) DEFAULT NULL,
  `data_abertura` datetime DEFAULT current_timestamp(),
  `data_primeira_resposta` datetime DEFAULT NULL,
  `data_resolucao` datetime DEFAULT NULL,
  `data_fechamento` datetime DEFAULT NULL,
  `tempo_resposta` int(11) DEFAULT NULL,
  `tempo_resolucao` int(11) DEFAULT NULL,
  `satisfacao_cliente` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `cheques`
--

CREATE TABLE `cheques` (
  `id` int(11) NOT NULL,
  `conta_bancaria_id` int(11) NOT NULL,
  `numero_cheque` varchar(20) DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL,
  `beneficiario` varchar(255) DEFAULT NULL,
  `data_emissao` date DEFAULT NULL,
  `data_vencimento` date DEFAULT NULL,
  `status` enum('emitido','compensado','devolvido','cancelado') DEFAULT 'emitido',
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `clientes`
--

CREATE TABLE `clientes` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `endereco` text DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `clientes`
--

INSERT INTO `clientes` (`id`, `nome`, `email`, `telefone`, `endereco`, `ativo`, `created_at`, `updated_at`) VALUES
(2, 'pedro', 'pedrinhodomal@gmail.com', '119860612744', 'rua saturnino pereira 918', 1, '2025-10-23 00:25:47', '2025-10-23 00:25:47'),
(3, 'Miguel Figueredo', 'gswzas@gmail.com', '11975650083', 'Rua Flor Do Cachimbo 184', 1, '2025-10-24 22:38:22', '2025-10-24 22:38:22');

-- --------------------------------------------------------

--
-- Estrutura para tabela `clientes_segmentos`
--

CREATE TABLE `clientes_segmentos` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `segmento_id` int(11) NOT NULL,
  `data_inclusao` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `clientes_territorios`
--

CREATE TABLE `clientes_territorios` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `territorio_id` int(11) NOT NULL,
  `data_atribuicao` date DEFAULT curdate(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `comentarios`
--

CREATE TABLE `comentarios` (
  `id` int(11) NOT NULL,
  `conteudo` text NOT NULL,
  `tabela_origem` varchar(50) NOT NULL,
  `registro_id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `comentario_pai_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `comissoes_vendas`
--

CREATE TABLE `comissoes_vendas` (
  `id` int(11) NOT NULL,
  `venda_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `tipo` enum('percentual','valor_fixo') DEFAULT 'percentual',
  `valor_comissao` decimal(10,2) NOT NULL,
  `percentual` decimal(5,2) DEFAULT NULL,
  `valor_base` decimal(10,2) DEFAULT NULL,
  `status` enum('pendente','paga','cancelada') DEFAULT 'pendente',
  `data_pagamento` date DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `compliance_rules`
--

CREATE TABLE `compliance_rules` (
  `id` int(11) NOT NULL,
  `rule_name` varchar(100) NOT NULL,
  `rule_type` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `rule_logic` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`rule_logic`)),
  `severity` enum('low','medium','high','critical') DEFAULT 'medium',
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `compliance_violations`
--

CREATE TABLE `compliance_violations` (
  `id` int(11) NOT NULL,
  `rule_id` int(11) DEFAULT NULL,
  `entity_type` varchar(50) DEFAULT NULL,
  `entity_id` int(11) DEFAULT NULL,
  `violation_details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`violation_details`)),
  `risk_score` int(11) DEFAULT NULL,
  `status` enum('open','investigating','resolved','false_positive') DEFAULT 'open',
  `assigned_to` int(11) DEFAULT NULL,
  `resolved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `compras`
--

CREATE TABLE `compras` (
  `id` int(11) NOT NULL,
  `numero_compra` varchar(50) NOT NULL,
  `fornecedor_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `desconto` decimal(10,2) DEFAULT 0.00,
  `impostos` decimal(10,2) DEFAULT 0.00,
  `frete` decimal(10,2) DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('rascunho','pendente','aprovada','pedida','recebida','cancelada') DEFAULT 'rascunho',
  `data_compra` date NOT NULL,
  `data_prevista` date DEFAULT NULL,
  `data_recebimento` date DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `observacoes_internas` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `compras_recebimentos`
--

CREATE TABLE `compras_recebimentos` (
  `id` int(11) NOT NULL,
  `pedido_id` int(11) NOT NULL,
  `numero` varchar(20) DEFAULT NULL,
  `data_recebimento` date NOT NULL,
  `valor_total` decimal(10,2) NOT NULL,
  `observacoes` text DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `compras_recebimentos_itens`
--

CREATE TABLE `compras_recebimentos_itens` (
  `id` int(11) NOT NULL,
  `recebimento_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `preco_total` decimal(10,2) NOT NULL,
  `lote` varchar(50) DEFAULT NULL,
  `data_vencimento` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `configuracoes`
--

CREATE TABLE `configuracoes` (
  `id` int(11) NOT NULL,
  `chave` varchar(100) NOT NULL,
  `valor` text DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `tipo` enum('string','number','boolean','json') DEFAULT 'string',
  `categoria` varchar(50) DEFAULT 'geral',
  `editavel` tinyint(1) DEFAULT 1,
  `data_atualizacao` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `configuracoes`
--

INSERT INTO `configuracoes` (`id`, `chave`, `valor`, `descricao`, `tipo`, `categoria`, `editavel`, `data_atualizacao`) VALUES
(1, 'sistema_nome', 'GERE TECH', 'Nome do sistema', 'string', 'geral', 1, '2025-10-20 23:31:26'),
(2, 'sistema_versao', '2.0', 'Vers??o do sistema', 'string', 'geral', 1, '2025-10-20 23:31:26'),
(3, 'empresa_nome', 'Sua Empresa', 'Nome da empresa', 'string', 'empresa', 1, '2025-10-20 23:31:26'),
(4, 'empresa_cnpj', '', 'CNPJ da empresa', 'string', 'empresa', 1, '2025-10-20 23:31:26'),
(5, 'moeda_padrao', 'BRL', 'Moeda padr??o do sistema', 'string', 'financeiro', 1, '2025-10-20 23:31:26'),
(6, 'timezone', 'America/Sao_Paulo', 'Timezone do sistema', 'string', 'geral', 1, '2025-10-20 23:31:26'),
(7, 'backup_automatico', 'true', 'Ativar backup autom??tico', 'boolean', 'sistema', 1, '2025-10-20 23:31:26'),
(8, 'manutencao_modo', 'false', 'Modo de manuten????o', 'boolean', 'sistema', 1, '2025-10-20 23:31:26'),
(9, 'debug_modo', 'false', 'Modo debug', 'boolean', 'sistema', 1, '2025-10-20 23:31:26'),
(10, 'email_smtp_host', '', 'Servidor SMTP', 'string', 'email', 1, '2025-10-20 23:31:26'),
(11, 'email_smtp_port', '587', 'Porta SMTP', 'number', 'email', 1, '2025-10-20 23:31:26'),
(12, 'email_smtp_user', '', 'Usu??rio SMTP', 'string', 'email', 1, '2025-10-20 23:31:26'),
(13, 'email_smtp_pass', '', 'Senha SMTP', 'string', 'email', 1, '2025-10-20 23:31:26');

-- --------------------------------------------------------

--
-- Estrutura para tabela `configuracoes_seguranca`
--

CREATE TABLE `configuracoes_seguranca` (
  `id` int(11) NOT NULL,
  `chave` varchar(100) DEFAULT NULL,
  `valor` text DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `tipo` enum('string','integer','boolean','json') DEFAULT 'string',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `configuracoes_sistema`
--

CREATE TABLE `configuracoes_sistema` (
  `id` int(11) NOT NULL,
  `chave` varchar(100) NOT NULL,
  `valor` text DEFAULT NULL,
  `tipo` enum('string','integer','decimal','boolean','json') DEFAULT 'string',
  `descricao` text DEFAULT NULL,
  `categoria` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `configuracoes_usuario`
--

CREATE TABLE `configuracoes_usuario` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `chave` varchar(100) NOT NULL,
  `valor` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `contas_bancarias`
--

CREATE TABLE `contas_bancarias` (
  `id` int(11) NOT NULL,
  `banco_id` int(11) NOT NULL,
  `agencia` varchar(10) DEFAULT NULL,
  `conta` varchar(20) DEFAULT NULL,
  `digito` varchar(2) DEFAULT NULL,
  `tipo` enum('corrente','poupanca','investimento') DEFAULT 'corrente',
  `saldo_inicial` decimal(15,2) DEFAULT 0.00,
  `saldo_atual` decimal(15,2) DEFAULT 0.00,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `contas_pagar`
--

CREATE TABLE `contas_pagar` (
  `id` int(11) NOT NULL,
  `fornecedor_id` int(11) DEFAULT NULL,
  `pedido_id` int(11) DEFAULT NULL,
  `numero_documento` varchar(50) DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL,
  `data_vencimento` date NOT NULL,
  `data_pagamento` date DEFAULT NULL,
  `valor_pago` decimal(10,2) DEFAULT NULL,
  `juros` decimal(10,2) DEFAULT 0.00,
  `multa` decimal(10,2) DEFAULT 0.00,
  `desconto` decimal(10,2) DEFAULT 0.00,
  `status` enum('pendente','pago','vencido','cancelado') DEFAULT 'pendente',
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `contas_receber`
--

CREATE TABLE `contas_receber` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `venda_id` int(11) DEFAULT NULL,
  `numero_documento` varchar(50) DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL,
  `data_vencimento` date NOT NULL,
  `data_pagamento` date DEFAULT NULL,
  `valor_pago` decimal(10,2) DEFAULT NULL,
  `juros` decimal(10,2) DEFAULT 0.00,
  `multa` decimal(10,2) DEFAULT 0.00,
  `desconto` decimal(10,2) DEFAULT 0.00,
  `status` enum('pendente','pago','vencido','cancelado') DEFAULT 'pendente',
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `contratos_aditivos`
--

CREATE TABLE `contratos_aditivos` (
  `id` int(11) NOT NULL,
  `contrato_id` int(11) NOT NULL,
  `numero_aditivo` varchar(50) DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `valor_alteracao` decimal(15,2) DEFAULT 0.00,
  `nova_data_fim` date DEFAULT NULL,
  `arquivo_aditivo` varchar(500) DEFAULT NULL,
  `data_aditivo` date NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `contratos_clientes`
--

CREATE TABLE `contratos_clientes` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `numero_contrato` varchar(50) DEFAULT NULL,
  `titulo` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `valor_total` decimal(15,2) DEFAULT NULL,
  `data_inicio` date NOT NULL,
  `data_fim` date DEFAULT NULL,
  `status` enum('rascunho','ativo','suspenso','cancelado','finalizado') DEFAULT 'rascunho',
  `arquivo_contrato` varchar(500) DEFAULT NULL,
  `responsavel_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `cupons_desconto`
--

CREATE TABLE `cupons_desconto` (
  `id` int(11) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `tipo` enum('percentual','valor_fixo','frete_gratis') DEFAULT 'percentual',
  `valor` decimal(10,2) NOT NULL,
  `valor_minimo` decimal(10,2) DEFAULT NULL,
  `data_inicio` date NOT NULL,
  `data_fim` date NOT NULL,
  `limite_uso` int(11) DEFAULT NULL,
  `usado` int(11) DEFAULT 0,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `cupons_uso`
--

CREATE TABLE `cupons_uso` (
  `id` int(11) NOT NULL,
  `cupom_id` int(11) NOT NULL,
  `venda_id` int(11) NOT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `valor_desconto` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `custom_alerts`
--

CREATE TABLE `custom_alerts` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `alert_type` enum('stock','sales','financial','system','custom') NOT NULL,
  `conditions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`conditions`)),
  `threshold_value` decimal(15,2) DEFAULT NULL,
  `comparison_operator` enum('>','<','>=','<=','=','!=') DEFAULT '>',
  `is_active` tinyint(1) DEFAULT 1,
  `frequency` enum('realtime','hourly','daily','weekly') DEFAULT 'realtime',
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `custom_report_builder`
--

CREATE TABLE `custom_report_builder` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `report_name` varchar(100) NOT NULL,
  `query_config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`query_config`)),
  `chart_config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`chart_config`)),
  `filters` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`filters`)),
  `is_public` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `darf`
--

CREATE TABLE `darf` (
  `id` int(11) NOT NULL,
  `codigo_receita` varchar(10) NOT NULL,
  `periodo_apuracao` date NOT NULL,
  `valor_principal` decimal(10,2) DEFAULT NULL,
  `valor_multa` decimal(10,2) DEFAULT NULL,
  `valor_juros` decimal(10,2) DEFAULT NULL,
  `valor_total` decimal(10,2) DEFAULT NULL,
  `data_vencimento` date DEFAULT NULL,
  `data_pagamento` date DEFAULT NULL,
  `status` enum('pendente','pago','vencido') DEFAULT 'pendente',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `dashboards`
--

CREATE TABLE `dashboards` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `configuracao` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`configuracao`)),
  `usuario_id` int(11) DEFAULT NULL,
  `publico` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `departamentos`
--

CREATE TABLE `departamentos` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `responsavel_id` int(11) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `despesas_viagem`
--

CREATE TABLE `despesas_viagem` (
  `id` int(11) NOT NULL,
  `viagem_id` int(11) NOT NULL,
  `tipo` enum('combustivel','pedagio','alimentacao','hospedagem','manutencao','outros') DEFAULT 'outros',
  `descricao` varchar(255) DEFAULT NULL,
  `valor` decimal(8,2) NOT NULL,
  `data_despesa` date DEFAULT NULL,
  `comprovante` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `documentos_fiscais`
--

CREATE TABLE `documentos_fiscais` (
  `id` int(11) NOT NULL,
  `tipo_documento_id` int(11) NOT NULL,
  `numero` varchar(20) DEFAULT NULL,
  `serie` varchar(10) DEFAULT NULL,
  `data_emissao` date NOT NULL,
  `data_vencimento` date DEFAULT NULL,
  `valor_total` decimal(15,2) DEFAULT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `fornecedor_id` int(11) DEFAULT NULL,
  `transportadora_id` int(11) DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `xml_path` varchar(500) DEFAULT NULL,
  `pdf_path` varchar(500) DEFAULT NULL,
  `status` enum('rascunho','emitida','cancelada','inutilizada') DEFAULT 'rascunho',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `documentos_projeto`
--

CREATE TABLE `documentos_projeto` (
  `id` int(11) NOT NULL,
  `projeto_id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `tipo` enum('especificacao','contrato','ata','relatorio','manual','outros') DEFAULT 'outros',
  `arquivo` varchar(500) DEFAULT NULL,
  `versao` varchar(10) DEFAULT '1.0',
  `data_criacao` date DEFAULT NULL,
  `criado_por` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `emails_enviados`
--

CREATE TABLE `emails_enviados` (
  `id` int(11) NOT NULL,
  `destinatario` varchar(255) NOT NULL,
  `assunto` varchar(255) DEFAULT NULL,
  `conteudo` text DEFAULT NULL,
  `template_id` int(11) DEFAULT NULL,
  `status` enum('pendente','enviado','erro') DEFAULT 'pendente',
  `erro_mensagem` text DEFAULT NULL,
  `data_envio` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `email_templates_advanced`
--

CREATE TABLE `email_templates_advanced` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `html_content` longtext DEFAULT NULL,
  `text_content` text DEFAULT NULL,
  `variables` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`variables`)),
  `category` varchar(50) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `empresa`
--

CREATE TABLE `empresa` (
  `id` int(11) NOT NULL,
  `razao_social` varchar(255) NOT NULL,
  `nome_fantasia` varchar(255) DEFAULT NULL,
  `cnpj` varchar(18) DEFAULT NULL,
  `inscricao_estadual` varchar(20) DEFAULT NULL,
  `inscricao_municipal` varchar(20) DEFAULT NULL,
  `endereco` text DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `site` varchar(255) DEFAULT NULL,
  `logo` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `equipamentos`
--

CREATE TABLE `equipamentos` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `modelo` varchar(100) DEFAULT NULL,
  `numero_serie` varchar(100) DEFAULT NULL,
  `fabricante` varchar(100) DEFAULT NULL,
  `data_aquisicao` date DEFAULT NULL,
  `valor_aquisicao` decimal(10,2) DEFAULT NULL,
  `status` enum('ativo','manutencao','inativo') DEFAULT 'ativo',
  `localizacao` varchar(255) DEFAULT NULL,
  `responsavel_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `estoque_alertas`
--

CREATE TABLE `estoque_alertas` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `tipo` enum('estoque_baixo','estoque_zerado','vencimento_proximo','produto_vencido') NOT NULL,
  `mensagem` text DEFAULT NULL,
  `lido` tinyint(1) DEFAULT 0,
  `data_alerta` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `estoque_localizacoes`
--

CREATE TABLE `estoque_localizacoes` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `tipo` enum('deposito','loja','setor','prateleira') DEFAULT 'deposito',
  `localizacao_pai_id` int(11) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `estoque_movimentacoes`
--

CREATE TABLE `estoque_movimentacoes` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `tipo` enum('entrada','saida','transferencia','ajuste','inventario') NOT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `quantidade_anterior` decimal(10,3) DEFAULT NULL,
  `quantidade_atual` decimal(10,3) DEFAULT NULL,
  `motivo` varchar(255) DEFAULT NULL,
  `documento` varchar(100) DEFAULT NULL,
  `localizacao_origem_id` int(11) DEFAULT NULL,
  `localizacao_destino_id` int(11) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `estoque_por_localizacao`
--

CREATE TABLE `estoque_por_localizacao` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `localizacao_id` int(11) NOT NULL,
  `quantidade` decimal(10,3) NOT NULL DEFAULT 0.000,
  `quantidade_reservada` decimal(10,3) DEFAULT 0.000,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `estoque_reservas`
--

CREATE TABLE `estoque_reservas` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `motivo` varchar(255) DEFAULT NULL,
  `documento` varchar(100) DEFAULT NULL,
  `data_expiracao` datetime DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `usuario_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `eventos_analytics`
--

CREATE TABLE `eventos_analytics` (
  `id` int(11) NOT NULL,
  `sessao_id` varchar(100) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `evento` varchar(100) NOT NULL,
  `categoria` varchar(100) DEFAULT NULL,
  `acao` varchar(100) DEFAULT NULL,
  `label` varchar(255) DEFAULT NULL,
  `valor` decimal(10,2) DEFAULT NULL,
  `url` varchar(500) DEFAULT NULL,
  `referrer` varchar(500) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `dados_extras` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`dados_extras`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `execucoes_automacao`
--

CREATE TABLE `execucoes_automacao` (
  `id` int(11) NOT NULL,
  `automacao_id` int(11) NOT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `dados_contexto` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`dados_contexto`)),
  `status` enum('pendente','executando','concluida','erro') DEFAULT 'pendente',
  `erro_mensagem` text DEFAULT NULL,
  `data_execucao` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `external_api_logs`
--

CREATE TABLE `external_api_logs` (
  `id` int(11) NOT NULL,
  `api_name` varchar(100) NOT NULL,
  `endpoint` varchar(255) DEFAULT NULL,
  `method` varchar(10) DEFAULT NULL,
  `request_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`request_data`)),
  `response_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`response_data`)),
  `response_code` int(11) DEFAULT NULL,
  `execution_time` decimal(8,3) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `failed_queue_jobs`
--

CREATE TABLE `failed_queue_jobs` (
  `id` bigint(20) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `faq`
--

CREATE TABLE `faq` (
  `id` int(11) NOT NULL,
  `pergunta` text NOT NULL,
  `resposta` text NOT NULL,
  `categoria` varchar(100) DEFAULT NULL,
  `ordem` int(11) DEFAULT 0,
  `ativo` tinyint(1) DEFAULT 1,
  `visualizacoes` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `fases_projeto`
--

CREATE TABLE `fases_projeto` (
  `id` int(11) NOT NULL,
  `projeto_id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `data_inicio` date DEFAULT NULL,
  `data_fim_prevista` date DEFAULT NULL,
  `data_fim_real` date DEFAULT NULL,
  `percentual_conclusao` decimal(5,2) DEFAULT 0.00,
  `status` enum('nao_iniciada','em_andamento','concluida','cancelada') DEFAULT 'nao_iniciada',
  `ordem` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `faturas_cartao`
--

CREATE TABLE `faturas_cartao` (
  `id` int(11) NOT NULL,
  `cartao_id` int(11) NOT NULL,
  `mes_referencia` int(11) NOT NULL,
  `ano_referencia` int(11) NOT NULL,
  `valor_fatura` decimal(10,2) DEFAULT NULL,
  `data_vencimento` date DEFAULT NULL,
  `data_pagamento` date DEFAULT NULL,
  `valor_pago` decimal(10,2) DEFAULT NULL,
  `status` enum('aberta','paga','vencida') DEFAULT 'aberta',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `favoritos_usuario`
--

CREATE TABLE `favoritos_usuario` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `tabela_origem` varchar(50) NOT NULL,
  `registro_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `ferias_funcionarios`
--

CREATE TABLE `ferias_funcionarios` (
  `id` int(11) NOT NULL,
  `funcionario_id` int(11) NOT NULL,
  `periodo_aquisitivo_inicio` date NOT NULL,
  `periodo_aquisitivo_fim` date NOT NULL,
  `data_inicio_ferias` date DEFAULT NULL,
  `data_fim_ferias` date DEFAULT NULL,
  `dias_ferias` int(11) DEFAULT NULL,
  `valor_ferias` decimal(10,2) DEFAULT NULL,
  `terco_constitucional` decimal(10,2) DEFAULT NULL,
  `status` enum('programadas','em_andamento','concluidas','canceladas') DEFAULT 'programadas',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `fluxo_caixa`
--

CREATE TABLE `fluxo_caixa` (
  `id` int(11) NOT NULL,
  `tipo` enum('entrada','saida') NOT NULL,
  `categoria` varchar(100) NOT NULL,
  `descricao` varchar(255) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `data_movimento` date NOT NULL,
  `conta_receber_id` int(11) DEFAULT NULL,
  `conta_pagar_id` int(11) DEFAULT NULL,
  `usuario_id` int(11) NOT NULL,
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `folha_pagamento`
--

CREATE TABLE `folha_pagamento` (
  `id` int(11) NOT NULL,
  `funcionario_id` int(11) NOT NULL,
  `mes_referencia` int(11) NOT NULL,
  `ano_referencia` int(11) NOT NULL,
  `salario_base` decimal(10,2) DEFAULT NULL,
  `horas_extras` decimal(10,2) DEFAULT NULL,
  `adicional_noturno` decimal(10,2) DEFAULT NULL,
  `comissoes` decimal(10,2) DEFAULT NULL,
  `bonus` decimal(10,2) DEFAULT NULL,
  `vale_transporte` decimal(10,2) DEFAULT NULL,
  `vale_refeicao` decimal(10,2) DEFAULT NULL,
  `plano_saude` decimal(10,2) DEFAULT NULL,
  `inss` decimal(10,2) DEFAULT NULL,
  `irrf` decimal(10,2) DEFAULT NULL,
  `fgts` decimal(10,2) DEFAULT NULL,
  `outros_descontos` decimal(10,2) DEFAULT NULL,
  `salario_liquido` decimal(10,2) DEFAULT NULL,
  `data_pagamento` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `formas_pagamento`
--

CREATE TABLE `formas_pagamento` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `tipo` enum('dinheiro','cartao_credito','cartao_debito','pix','boleto','transferencia') NOT NULL,
  `taxa_percentual` decimal(5,2) DEFAULT 0.00,
  `taxa_fixa` decimal(10,2) DEFAULT 0.00,
  `prazo_recebimento` int(11) DEFAULT 0,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `formularios_contato`
--

CREATE TABLE `formularios_contato` (
  `id` int(11) NOT NULL,
  `landing_page_id` int(11) DEFAULT NULL,
  `nome` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `empresa` varchar(255) DEFAULT NULL,
  `mensagem` text DEFAULT NULL,
  `origem` varchar(100) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `convertido` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `fornecedores`
--

CREATE TABLE `fornecedores` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `razao_social` varchar(255) DEFAULT NULL,
  `cnpj` varchar(18) DEFAULT NULL,
  `cpf` varchar(14) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `endereco` text DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `fraud_detection_config`
--

CREATE TABLE `fraud_detection_config` (
  `id` int(11) NOT NULL,
  `rule_name` varchar(100) NOT NULL,
  `rule_type` enum('login_attempts','transaction_pattern','ip_analysis','behavior_analysis','data_access','time_pattern') NOT NULL,
  `rule_description` text DEFAULT NULL,
  `threshold_value` decimal(10,2) DEFAULT NULL,
  `time_window` int(11) DEFAULT NULL COMMENT 'Janela de tempo em minutos',
  `severity` enum('low','medium','high','critical') DEFAULT 'medium',
  `action_type` enum('log','alert','block','require_verification') DEFAULT 'alert',
  `active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Configura????es das regras de detec????o de fraudes';

--
-- Despejando dados para a tabela `fraud_detection_config`
--

INSERT INTO `fraud_detection_config` (`id`, `rule_name`, `rule_type`, `rule_description`, `threshold_value`, `time_window`, `severity`, `action_type`, `active`, `created_at`, `updated_at`, `created_by`) VALUES
(1, 'M??ltiplas tentativas de login falhadas', 'login_attempts', 'Detecta m??ltiplas tentativas de login falhadas do mesmo IP', 5.00, 15, 'medium', 'block', 1, '2025-10-20 23:32:33', '2025-10-20 23:32:33', NULL),
(2, 'Login de localiza????o suspeita', 'ip_analysis', 'Detecta logins de pa??ses ou regi??es n??o usuais', 1.00, 60, 'high', 'require_verification', 1, '2025-10-20 23:32:33', '2025-10-20 23:32:33', NULL),
(3, 'Acesso a dados sens??veis fora do hor??rio', 'time_pattern', 'Detecta acesso a dados sens??veis fora do hor??rio comercial', 1.00, 1440, 'medium', 'alert', 1, '2025-10-20 23:32:33', '2025-10-20 23:32:33', NULL),
(4, 'Padr??o de navega????o an??malo', 'behavior_analysis', 'Detecta comportamento de navega????o muito diferente do padr??o', 0.80, 30, 'medium', 'log', 1, '2025-10-20 23:32:33', '2025-10-20 23:32:33', NULL),
(5, 'M??ltiplas sess??es simult??neas', 'login_attempts', 'Detecta m??ltiplas sess??es ativas do mesmo usu??rio', 3.00, 60, 'medium', 'alert', 1, '2025-10-20 23:32:33', '2025-10-20 23:32:33', NULL),
(6, 'Velocidade de cliques suspeita', 'behavior_analysis', 'Detecta velocidade de cliques muito alta (poss??vel bot)', 10.00, 1, 'high', 'require_verification', 1, '2025-10-20 23:32:33', '2025-10-20 23:32:33', NULL),
(7, 'Acesso a muitos registros rapidamente', 'data_access', 'Detecta acesso a grande quantidade de dados em pouco tempo', 100.00, 5, 'high', 'block', 1, '2025-10-20 23:32:33', '2025-10-20 23:32:33', NULL),
(8, 'Tentativa de SQL Injection', 'data_access', 'Detecta padr??es de tentativa de SQL Injection', 1.00, 1, 'critical', 'block', 1, '2025-10-20 23:32:33', '2025-10-20 23:32:33', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `fraud_events`
--

CREATE TABLE `fraud_events` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `session_id` varchar(128) DEFAULT NULL,
  `event_type` varchar(50) NOT NULL,
  `event_description` text DEFAULT NULL,
  `risk_score` decimal(5,2) DEFAULT 0.00,
  `severity` enum('low','medium','high','critical') DEFAULT 'medium',
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `request_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`request_data`)),
  `detection_rules` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'Regras que dispararam o alerta' CHECK (json_valid(`detection_rules`)),
  `status` enum('pending','investigating','false_positive','confirmed','resolved') DEFAULT 'pending',
  `investigated_by` int(11) DEFAULT NULL,
  `investigated_at` timestamp NULL DEFAULT NULL,
  `resolution_notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Eventos suspeitos detectados pelo sistema';

--
-- Acionadores `fraud_events`
--
DELIMITER $$
CREATE TRIGGER `fraud_event_audit` AFTER INSERT ON `fraud_events` FOR EACH ROW BEGIN
    INSERT INTO security_logs (
        log_type, user_id, action_performed, severity, additional_data
    ) VALUES (
        'fraud_detection',
        NEW.user_id,
        CONCAT('Evento de fraude detectado: ', NEW.event_type),
        NEW.severity,
        JSON_OBJECT(
            'fraud_event_id', NEW.id,
            'risk_score', NEW.risk_score,
            'ip_address', NEW.ip_address
        )
    );
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `funcionarios`
--

CREATE TABLE `funcionarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `cpf` varchar(14) DEFAULT NULL,
  `rg` varchar(20) DEFAULT NULL,
  `data_nascimento` date DEFAULT NULL,
  `sexo` enum('M','F') DEFAULT NULL,
  `estado_civil` enum('solteiro','casado','divorciado','viuvo') DEFAULT NULL,
  `endereco` varchar(255) DEFAULT NULL,
  `numero` varchar(10) DEFAULT NULL,
  `complemento` varchar(100) DEFAULT NULL,
  `bairro` varchar(100) DEFAULT NULL,
  `cidade` varchar(100) DEFAULT NULL,
  `estado` varchar(2) DEFAULT NULL,
  `cep` varchar(10) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `data_admissao` date NOT NULL,
  `data_demissao` date DEFAULT NULL,
  `cargo` varchar(100) DEFAULT NULL,
  `salario` decimal(10,2) DEFAULT NULL,
  `departamento_id` int(11) DEFAULT NULL,
  `status` enum('ativo','inativo','ferias','licenca') DEFAULT 'ativo',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `funcionario_beneficios`
--

CREATE TABLE `funcionario_beneficios` (
  `id` int(11) NOT NULL,
  `funcionario_id` int(11) NOT NULL,
  `beneficio_id` int(11) NOT NULL,
  `valor` decimal(10,2) DEFAULT NULL,
  `data_inicio` date NOT NULL,
  `data_fim` date DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `funcionario_treinamentos`
--

CREATE TABLE `funcionario_treinamentos` (
  `id` int(11) NOT NULL,
  `funcionario_id` int(11) NOT NULL,
  `treinamento_id` int(11) NOT NULL,
  `data_inscricao` date DEFAULT NULL,
  `data_conclusao` date DEFAULT NULL,
  `nota` decimal(4,2) DEFAULT NULL,
  `certificado` varchar(500) DEFAULT NULL,
  `status` enum('inscrito','em_andamento','concluido','reprovado','desistente') DEFAULT 'inscrito',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `funil_vendas`
--

CREATE TABLE `funil_vendas` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `etapas` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`etapas`)),
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `gamification_user_profiles`
--

CREATE TABLE `gamification_user_profiles` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `total_points` int(11) NOT NULL DEFAULT 0,
  `current_level` int(11) NOT NULL DEFAULT 1,
  `current_xp` int(11) NOT NULL DEFAULT 0,
  `xp_to_next_level` int(11) NOT NULL DEFAULT 100,
  `current_coins` int(11) NOT NULL DEFAULT 0,
  `total_coins_earned` int(11) NOT NULL DEFAULT 0,
  `total_coins_spent` int(11) NOT NULL DEFAULT 0,
  `current_streak` int(11) NOT NULL DEFAULT 0,
  `longest_streak` int(11) NOT NULL DEFAULT 0,
  `achievements_count` int(11) NOT NULL DEFAULT 0,
  `missions_completed` int(11) NOT NULL DEFAULT 0,
  `rank_position` int(11) DEFAULT NULL,
  `last_activity_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `gps`
--

CREATE TABLE `gps` (
  `id` int(11) NOT NULL,
  `codigo_pagamento` varchar(10) NOT NULL,
  `competencia` date NOT NULL,
  `valor_inss` decimal(10,2) DEFAULT NULL,
  `valor_outras_entidades` decimal(10,2) DEFAULT NULL,
  `valor_total` decimal(10,2) DEFAULT NULL,
  `data_vencimento` date DEFAULT NULL,
  `data_pagamento` date DEFAULT NULL,
  `status` enum('pendente','pago','vencido') DEFAULT 'pendente',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `grupos_usuarios`
--

CREATE TABLE `grupos_usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `historico_alteracoes`
--

CREATE TABLE `historico_alteracoes` (
  `id` int(11) NOT NULL,
  `tabela_origem` varchar(50) NOT NULL,
  `registro_id` int(11) NOT NULL,
  `campo` varchar(100) DEFAULT NULL,
  `valor_anterior` text DEFAULT NULL,
  `valor_novo` text DEFAULT NULL,
  `acao` enum('insert','update','delete') NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `historico_senhas`
--

CREATE TABLE `historico_senhas` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `senha_hash` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `impostos`
--

CREATE TABLE `impostos` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `sigla` varchar(10) DEFAULT NULL,
  `aliquota` decimal(5,2) DEFAULT NULL,
  `tipo` enum('federal','estadual','municipal') NOT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `integracoes_externas`
--

CREATE TABLE `integracoes_externas` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `url` varchar(500) DEFAULT NULL,
  `token` text DEFAULT NULL,
  `configuracao` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`configuracao`)),
  `ativo` tinyint(1) DEFAULT 1,
  `ultima_sincronizacao` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `interacoes_chamado`
--

CREATE TABLE `interacoes_chamado` (
  `id` int(11) NOT NULL,
  `chamado_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `tipo` enum('comentario','solucao','encaminhamento','fechamento') DEFAULT 'comentario',
  `conteudo` text DEFAULT NULL,
  `arquivo_anexo` varchar(500) DEFAULT NULL,
  `tempo_gasto` int(11) DEFAULT NULL,
  `visivel_cliente` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `inventarios`
--

CREATE TABLE `inventarios` (
  `id` int(11) NOT NULL,
  `numero` varchar(20) DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `data_inicio` date NOT NULL,
  `data_fim` date DEFAULT NULL,
  `status` enum('planejado','em_andamento','concluido','cancelado') DEFAULT 'planejado',
  `responsavel_id` int(11) DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `inventarios_itens`
--

CREATE TABLE `inventarios_itens` (
  `id` int(11) NOT NULL,
  `inventario_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade_sistema` decimal(10,3) NOT NULL,
  `quantidade_contada` decimal(10,3) DEFAULT NULL,
  `diferenca` decimal(10,3) DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `contado_por` int(11) DEFAULT NULL,
  `data_contagem` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `inventory_categories`
--

CREATE TABLE `inventory_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `iot_devices`
--

CREATE TABLE `iot_devices` (
  `id` int(11) NOT NULL,
  `device_id` varchar(100) NOT NULL,
  `device_name` varchar(100) NOT NULL,
  `device_type` varchar(50) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `status` enum('online','offline','maintenance') DEFAULT 'offline',
  `last_seen` timestamp NULL DEFAULT NULL,
  `configuration` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`configuration`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `ip_blacklist`
--

CREATE TABLE `ip_blacklist` (
  `id` int(11) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `blocked_until` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `ip_whitelist`
--

CREATE TABLE `ip_whitelist` (
  `id` int(11) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens_compra`
--

CREATE TABLE `itens_compra` (
  `id` int(11) NOT NULL,
  `compra_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `desconto_percentual` decimal(5,2) DEFAULT 0.00,
  `preco_total` decimal(10,2) NOT NULL,
  `quantidade_recebida` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens_documento_fiscal`
--

CREATE TABLE `itens_documento_fiscal` (
  `id` int(11) NOT NULL,
  `documento_fiscal_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `valor_unitario` decimal(10,2) NOT NULL,
  `valor_total` decimal(15,2) NOT NULL,
  `cfop_id` int(11) DEFAULT NULL,
  `ncm_id` int(11) DEFAULT NULL,
  `cest_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens_inventario`
--

CREATE TABLE `itens_inventario` (
  `id` int(11) NOT NULL,
  `inventario_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `estoque_sistema` int(11) NOT NULL,
  `estoque_fisico` int(11) DEFAULT NULL,
  `diferenca` int(11) DEFAULT NULL,
  `ajustado` tinyint(1) DEFAULT 0,
  `observacoes` text DEFAULT NULL,
  `usuario_contagem_id` int(11) DEFAULT NULL,
  `data_contagem` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens_orcamento`
--

CREATE TABLE `itens_orcamento` (
  `id` int(11) NOT NULL,
  `orcamento_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `desconto_percentual` decimal(5,2) DEFAULT 0.00,
  `preco_total` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens_transferencia`
--

CREATE TABLE `itens_transferencia` (
  `id` int(11) NOT NULL,
  `transferencia_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade_enviada` int(11) NOT NULL,
  `quantidade_recebida` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens_venda`
--

CREATE TABLE `itens_venda` (
  `id` int(11) NOT NULL,
  `venda_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `lancamentos_cartao`
--

CREATE TABLE `lancamentos_cartao` (
  `id` int(11) NOT NULL,
  `cartao_id` int(11) NOT NULL,
  `data_compra` date NOT NULL,
  `estabelecimento` varchar(255) DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL,
  `parcelas` int(11) DEFAULT 1,
  `parcela_atual` int(11) DEFAULT 1,
  `descricao` text DEFAULT NULL,
  `categoria` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `lancamentos_contabeis`
--

CREATE TABLE `lancamentos_contabeis` (
  `id` int(11) NOT NULL,
  `data_lancamento` date NOT NULL,
  `historico` text DEFAULT NULL,
  `valor_debito` decimal(15,2) DEFAULT 0.00,
  `valor_credito` decimal(15,2) DEFAULT 0.00,
  `conta_debito_id` int(11) DEFAULT NULL,
  `conta_credito_id` int(11) DEFAULT NULL,
  `centro_custo_id` int(11) DEFAULT NULL,
  `documento` varchar(50) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `landing_pages`
--

CREATE TABLE `landing_pages` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `titulo` varchar(255) DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `conteudo_html` text DEFAULT NULL,
  `css_customizado` text DEFAULT NULL,
  `javascript_customizado` text DEFAULT NULL,
  `url_slug` varchar(255) DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `visualizacoes` int(11) DEFAULT 0,
  `conversoes` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `leaderboards`
--

CREATE TABLE `leaderboards` (
  `id` int(11) NOT NULL,
  `leaderboard_name` varchar(100) NOT NULL,
  `leaderboard_type` enum('points','badges','missions','custom') NOT NULL,
  `period_type` enum('all_time','monthly','weekly','daily') NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `leaderboards`
--

INSERT INTO `leaderboards` (`id`, `leaderboard_name`, `leaderboard_type`, `period_type`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Top Pontuadores - Geral', 'points', 'all_time', 1, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(2, 'Top Pontuadores - Mensal', 'points', 'monthly', 1, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(3, 'Top Pontuadores - Semanal', 'points', 'weekly', 1, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(4, 'Colecionadores de Badges', 'badges', 'all_time', 1, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(5, 'Miss??es Completadas - Mensal', 'missions', 'monthly', 1, '2025-10-20 23:32:05', '2025-10-20 23:32:05');

-- --------------------------------------------------------

--
-- Estrutura para tabela `leaderboard_entries`
--

CREATE TABLE `leaderboard_entries` (
  `id` int(11) NOT NULL,
  `leaderboard_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `score` int(11) NOT NULL,
  `position` int(11) NOT NULL,
  `period_start` date NOT NULL,
  `period_end` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `leads`
--

CREATE TABLE `leads` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `origem` varchar(100) DEFAULT NULL,
  `status` enum('novo','contatado','qualificado','convertido','perdido') DEFAULT 'novo',
  `pontuacao` int(11) DEFAULT 0,
  `observacoes` text DEFAULT NULL,
  `responsavel_id` int(11) DEFAULT NULL,
  `data_conversao` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `leads_interacoes`
--

CREATE TABLE `leads_interacoes` (
  `id` int(11) NOT NULL,
  `lead_id` int(11) NOT NULL,
  `tipo` enum('email','telefone','whatsapp','reuniao','visita') NOT NULL,
  `descricao` text DEFAULT NULL,
  `data_interacao` datetime NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `lembretes`
--

CREATE TABLE `lembretes` (
  `id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `data_lembrete` datetime NOT NULL,
  `repetir` enum('nao','diario','semanal','mensal','anual') DEFAULT 'nao',
  `ativo` tinyint(1) DEFAULT 1,
  `executado` tinyint(1) DEFAULT 0,
  `usuario_id` int(11) DEFAULT NULL,
  `tabela_origem` varchar(50) DEFAULT NULL,
  `registro_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `licencas_software`
--

CREATE TABLE `licencas_software` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `fornecedor` varchar(255) DEFAULT NULL,
  `tipo` enum('perpetua','assinatura','trial') DEFAULT 'assinatura',
  `chave_licenca` text DEFAULT NULL,
  `data_aquisicao` date DEFAULT NULL,
  `data_vencimento` date DEFAULT NULL,
  `valor` decimal(10,2) DEFAULT NULL,
  `usuarios_permitidos` int(11) DEFAULT NULL,
  `status` enum('ativa','vencida','cancelada') DEFAULT 'ativa',
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `lista_desejos`
--

CREATE TABLE `lista_desejos` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `logs_acesso`
--

CREATE TABLE `logs_acesso` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `acao` varchar(100) NOT NULL,
  `tabela_afetada` varchar(50) DEFAULT NULL,
  `registro_id` int(11) DEFAULT NULL,
  `dados_anteriores` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`dados_anteriores`)),
  `dados_novos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`dados_novos`)),
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `logs_integracao`
--

CREATE TABLE `logs_integracao` (
  `id` int(11) NOT NULL,
  `integracao_id` int(11) NOT NULL,
  `acao` varchar(100) NOT NULL,
  `status` enum('sucesso','erro','pendente') DEFAULT 'pendente',
  `request_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`request_data`)),
  `response_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`response_data`)),
  `erro_mensagem` text DEFAULT NULL,
  `tempo_execucao` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `logs_sistema`
--

CREATE TABLE `logs_sistema` (
  `id` int(11) NOT NULL,
  `nivel` enum('debug','info','warning','error','critical') DEFAULT 'info',
  `mensagem` text NOT NULL,
  `contexto` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`contexto`)),
  `usuario_id` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `manutencoes_equipamentos`
--

CREATE TABLE `manutencoes_equipamentos` (
  `id` int(11) NOT NULL,
  `equipamento_id` int(11) NOT NULL,
  `tipo` enum('preventiva','corretiva','preditiva') DEFAULT 'preventiva',
  `descricao` text DEFAULT NULL,
  `data_manutencao` date NOT NULL,
  `custo` decimal(10,2) DEFAULT NULL,
  `responsavel_id` int(11) DEFAULT NULL,
  `status` enum('agendada','em_andamento','concluida','cancelada') DEFAULT 'agendada',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `manutencoes_sistema`
--

CREATE TABLE `manutencoes_sistema` (
  `id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `data_inicio` datetime NOT NULL,
  `data_fim` datetime DEFAULT NULL,
  `tipo` enum('preventiva','corretiva','atualizacao') DEFAULT 'preventiva',
  `status` enum('agendada','em_andamento','concluida','cancelada') DEFAULT 'agendada',
  `responsavel_id` int(11) DEFAULT NULL,
  `impacto` enum('baixo','medio','alto') DEFAULT 'medio',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `marcas`
--

CREATE TABLE `marcas` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `marcos_projeto`
--

CREATE TABLE `marcos_projeto` (
  `id` int(11) NOT NULL,
  `projeto_id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `data_prevista` date NOT NULL,
  `data_real` date DEFAULT NULL,
  `status` enum('pendente','concluido','atrasado') DEFAULT 'pendente',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `metas_analytics`
--

CREATE TABLE `metas_analytics` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `tipo_meta` enum('pageview','evento','conversao','receita') DEFAULT 'pageview',
  `condicoes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`condicoes`)),
  `valor_meta` decimal(15,2) DEFAULT NULL,
  `periodo` enum('diario','semanal','mensal','anual') DEFAULT 'mensal',
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `metas_vendas`
--

CREATE TABLE `metas_vendas` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `tipo` enum('valor','quantidade','margem') DEFAULT 'valor',
  `valor_meta` decimal(15,2) NOT NULL,
  `periodo` enum('diario','semanal','mensal','trimestral','anual') DEFAULT 'mensal',
  `data_inicio` date NOT NULL,
  `data_fim` date NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `produto_id` int(11) DEFAULT NULL,
  `categoria_id` int(11) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `metricas_performance`
--

CREATE TABLE `metricas_performance` (
  `id` int(11) NOT NULL,
  `data_referencia` date NOT NULL,
  `total_vendas` decimal(10,2) DEFAULT 0.00,
  `total_compras` decimal(10,2) DEFAULT 0.00,
  `lucro_bruto` decimal(10,2) DEFAULT 0.00,
  `margem_lucro` decimal(5,2) DEFAULT 0.00,
  `produtos_vendidos` int(11) DEFAULT 0,
  `clientes_atendidos` int(11) DEFAULT 0,
  `ticket_medio` decimal(10,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `missions`
--

CREATE TABLE `missions` (
  `id` int(11) NOT NULL,
  `mission_name` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `mission_type` enum('daily','weekly','monthly','special','achievement') NOT NULL,
  `target_value` int(11) NOT NULL DEFAULT 1,
  `points_reward` int(11) NOT NULL,
  `badge_reward_id` int(11) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `missions`
--

INSERT INTO `missions` (`id`, `mission_name`, `description`, `mission_type`, `target_value`, `points_reward`, `badge_reward_id`, `is_active`, `start_date`, `end_date`, `created_at`, `updated_at`) VALUES
(1, 'Login Di??rio', 'Fa??a login no sistema', 'daily', 1, 5, NULL, 1, '2025-10-20', '2026-10-20', '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(2, 'Tarefas da Semana', 'Complete 5 tarefas esta semana', 'weekly', 5, 50, NULL, 1, '2025-10-20', '2026-10-20', '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(3, 'Metas Mensais', 'Complete 20 tarefas este m??s', 'monthly', 20, 200, NULL, 1, '2025-10-20', '2026-10-20', '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(4, 'Colabora????o', 'Comente em 3 projetos diferentes', 'weekly', 3, 30, NULL, 1, '2025-10-20', '2026-10-20', '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(5, 'Organiza????o', 'Organize 2 projetos', 'monthly', 2, 100, NULL, 1, '2025-10-20', '2026-10-20', '2025-10-20 23:32:05', '2025-10-20 23:32:05');

-- --------------------------------------------------------

--
-- Estrutura para tabela `ml_models`
--

CREATE TABLE `ml_models` (
  `id` int(11) NOT NULL,
  `model_name` varchar(100) NOT NULL,
  `model_type` varchar(50) NOT NULL,
  `training_data_source` varchar(255) DEFAULT NULL,
  `model_parameters` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`model_parameters`)),
  `accuracy_score` decimal(5,4) DEFAULT NULL,
  `status` enum('training','ready','deprecated') DEFAULT 'training',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `ml_predictions`
--

CREATE TABLE `ml_predictions` (
  `id` int(11) NOT NULL,
  `model_id` int(11) DEFAULT NULL,
  `input_features` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`input_features`)),
  `prediction_output` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`prediction_output`)),
  `confidence_level` decimal(5,4) DEFAULT NULL,
  `actual_outcome` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`actual_outcome`)),
  `feedback_score` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `monitoramento_sistema`
--

CREATE TABLE `monitoramento_sistema` (
  `id` int(11) NOT NULL,
  `metrica` varchar(100) NOT NULL,
  `valor` decimal(15,4) DEFAULT NULL,
  `unidade` varchar(20) DEFAULT NULL,
  `timestamp_coleta` timestamp NOT NULL DEFAULT current_timestamp(),
  `servidor` varchar(100) DEFAULT NULL,
  `componente` varchar(100) DEFAULT NULL,
  `status` enum('normal','alerta','critico') DEFAULT 'normal',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `monitoring_config`
--

CREATE TABLE `monitoring_config` (
  `id` int(11) NOT NULL,
  `config_key` varchar(100) NOT NULL,
  `config_value` text NOT NULL,
  `config_type` enum('string','integer','float','boolean','json') DEFAULT 'string',
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `monitoring_config`
--

INSERT INTO `monitoring_config` (`id`, `config_key`, `config_value`, `config_type`, `description`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'metrics_retention_days', '30', 'integer', 'Dias para manter m??tricas hist??ricas', 1, '2025-10-20 23:31:46', '2025-10-20 23:31:46'),
(2, 'alert_retention_days', '90', 'integer', 'Dias para manter alertas resolvidos', 1, '2025-10-20 23:31:46', '2025-10-20 23:31:46'),
(3, 'monitoring_interval', '60', 'integer', 'Intervalo de coleta de m??tricas em segundos', 1, '2025-10-20 23:31:46', '2025-10-20 23:31:46'),
(4, 'enable_email_alerts', 'true', 'boolean', 'Habilitar alertas por email', 1, '2025-10-20 23:31:46', '2025-10-20 23:31:46'),
(5, 'enable_system_monitoring', 'true', 'boolean', 'Habilitar monitoramento do sistema', 1, '2025-10-20 23:31:46', '2025-10-20 23:31:46'),
(6, 'max_concurrent_users', '100', 'integer', 'M??ximo de usu??rios simult??neos', 1, '2025-10-20 23:31:46', '2025-10-20 23:31:46'),
(7, 'disk_space_warning', '80', 'float', 'Limite de aviso para espa??o em disco (%)', 1, '2025-10-20 23:31:46', '2025-10-20 23:31:46'),
(8, 'memory_usage_warning', '85', 'float', 'Limite de aviso para uso de mem??ria (%)', 1, '2025-10-20 23:31:46', '2025-10-20 23:31:46');

-- --------------------------------------------------------

--
-- Estrutura para tabela `movimentacao_estoque`
--

CREATE TABLE `movimentacao_estoque` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `tipo` enum('entrada','saida','ajuste') NOT NULL,
  `quantidade` int(11) NOT NULL,
  `motivo` varchar(200) DEFAULT NULL,
  `usuario_id` int(11) NOT NULL,
  `data_movimentacao` timestamp NOT NULL DEFAULT current_timestamp(),
  `referencia_id` int(11) DEFAULT NULL,
  `referencia_tipo` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `movimentacoes_bancarias`
--

CREATE TABLE `movimentacoes_bancarias` (
  `id` int(11) NOT NULL,
  `conta_bancaria_id` int(11) NOT NULL,
  `data_movimentacao` date NOT NULL,
  `tipo` enum('debito','credito') NOT NULL,
  `valor` decimal(15,2) NOT NULL,
  `historico` text DEFAULT NULL,
  `documento` varchar(50) DEFAULT NULL,
  `saldo_anterior` decimal(15,2) DEFAULT NULL,
  `saldo_posterior` decimal(15,2) DEFAULT NULL,
  `conciliado` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `movimentacoes_financeiras`
--

CREATE TABLE `movimentacoes_financeiras` (
  `id` int(11) NOT NULL,
  `tipo` enum('entrada','saida') NOT NULL,
  `categoria` varchar(100) DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL,
  `data_movimentacao` date NOT NULL,
  `forma_pagamento_id` int(11) DEFAULT NULL,
  `conta_receber_id` int(11) DEFAULT NULL,
  `conta_pagar_id` int(11) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `ncm`
--

CREATE TABLE `ncm` (
  `id` int(11) NOT NULL,
  `codigo` varchar(20) DEFAULT NULL,
  `descricao` text NOT NULL,
  `aliquota_ipi` decimal(5,2) DEFAULT 0.00,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `newsletters`
--

CREATE TABLE `newsletters` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `assunto` varchar(255) DEFAULT NULL,
  `conteudo` text DEFAULT NULL,
  `template_id` int(11) DEFAULT NULL,
  `data_envio` datetime DEFAULT NULL,
  `enviada` tinyint(1) DEFAULT 0,
  `total_destinatarios` int(11) DEFAULT 0,
  `total_aberturas` int(11) DEFAULT 0,
  `total_cliques` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `newsletter_destinatarios`
--

CREATE TABLE `newsletter_destinatarios` (
  `id` int(11) NOT NULL,
  `newsletter_id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `enviado` tinyint(1) DEFAULT 0,
  `data_envio` datetime DEFAULT NULL,
  `aberto` tinyint(1) DEFAULT 0,
  `data_abertura` datetime DEFAULT NULL,
  `clicou` tinyint(1) DEFAULT 0,
  `data_clique` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `notificacoes`
--

CREATE TABLE `notificacoes` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `titulo` varchar(255) NOT NULL,
  `mensagem` text DEFAULT NULL,
  `tipo` enum('info','warning','error','success') DEFAULT 'info',
  `lida` tinyint(1) DEFAULT 0,
  `data_leitura` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `ocorrencias_funcionarios`
--

CREATE TABLE `ocorrencias_funcionarios` (
  `id` int(11) NOT NULL,
  `funcionario_id` int(11) NOT NULL,
  `tipo` enum('advertencia','suspensao','elogio','promocao','transferencia') NOT NULL,
  `descricao` text DEFAULT NULL,
  `data_ocorrencia` date NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `arquivo_anexo` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `oportunidades_historico`
--

CREATE TABLE `oportunidades_historico` (
  `id` int(11) NOT NULL,
  `oportunidade_id` int(11) NOT NULL,
  `etapa_anterior` varchar(100) DEFAULT NULL,
  `etapa_nova` varchar(100) DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `oportunidades_venda`
--

CREATE TABLE `oportunidades_venda` (
  `id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `lead_id` int(11) DEFAULT NULL,
  `funil_id` int(11) DEFAULT NULL,
  `etapa_atual` varchar(100) DEFAULT NULL,
  `valor_estimado` decimal(10,2) DEFAULT NULL,
  `probabilidade` int(11) DEFAULT 0,
  `data_fechamento_prevista` date DEFAULT NULL,
  `status` enum('aberta','ganha','perdida','cancelada') DEFAULT 'aberta',
  `motivo_perda` text DEFAULT NULL,
  `responsavel_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `orcamentos`
--

CREATE TABLE `orcamentos` (
  `id` int(11) NOT NULL,
  `numero` varchar(20) DEFAULT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `data_orcamento` date NOT NULL,
  `data_validade` date DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT 0.00,
  `desconto` decimal(10,2) DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL,
  `status` enum('pendente','aprovado','rejeitado','expirado') DEFAULT 'pendente',
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `orcamentos_itens`
--

CREATE TABLE `orcamentos_itens` (
  `id` int(11) NOT NULL,
  `orcamento_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `preco_total` decimal(10,2) NOT NULL,
  `desconto_percentual` decimal(5,2) DEFAULT 0.00,
  `desconto_valor` decimal(10,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `ordens_servico`
--

CREATE TABLE `ordens_servico` (
  `id` int(11) NOT NULL,
  `numero` varchar(20) DEFAULT NULL,
  `cliente_id` int(11) NOT NULL,
  `servico_id` int(11) NOT NULL,
  `descricao_problema` text DEFAULT NULL,
  `descricao_solucao` text DEFAULT NULL,
  `data_abertura` date NOT NULL,
  `data_prevista` date DEFAULT NULL,
  `data_conclusao` date DEFAULT NULL,
  `prioridade` enum('baixa','media','alta','urgente') DEFAULT 'media',
  `status` enum('aberta','em_andamento','pausada','concluida','cancelada') DEFAULT 'aberta',
  `valor_servico` decimal(10,2) DEFAULT NULL,
  `responsavel_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `parametros_fiscais`
--

CREATE TABLE `parametros_fiscais` (
  `id` int(11) NOT NULL,
  `regime_tributario` enum('simples','lucro_presumido','lucro_real') DEFAULT 'simples',
  `aliquota_icms` decimal(5,2) DEFAULT 0.00,
  `aliquota_ipi` decimal(5,2) DEFAULT 0.00,
  `aliquota_pis` decimal(5,2) DEFAULT 0.00,
  `aliquota_cofins` decimal(5,2) DEFAULT 0.00,
  `certificado_digital` text DEFAULT NULL,
  `ambiente_nfe` enum('producao','homologacao') DEFAULT 'homologacao',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `participantes_teste_ab`
--

CREATE TABLE `participantes_teste_ab` (
  `id` int(11) NOT NULL,
  `teste_id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `versao` enum('a','b') NOT NULL,
  `converteu` tinyint(1) DEFAULT 0,
  `data_participacao` datetime DEFAULT current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `payment_gateways`
--

CREATE TABLE `payment_gateways` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `provider` varchar(50) NOT NULL,
  `api_key` varchar(255) DEFAULT NULL,
  `secret_key` varchar(255) DEFAULT NULL,
  `webhook_url` varchar(255) DEFAULT NULL,
  `is_sandbox` tinyint(1) DEFAULT 1,
  `is_active` tinyint(1) DEFAULT 1,
  `supported_methods` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`supported_methods`)),
  `configuration` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`configuration`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `payment_transactions`
--

CREATE TABLE `payment_transactions` (
  `id` int(11) NOT NULL,
  `transaction_id` varchar(100) NOT NULL,
  `gateway_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(3) DEFAULT 'BRL',
  `payment_method` varchar(50) DEFAULT NULL,
  `status` enum('pending','processing','completed','failed','cancelled','refunded') DEFAULT 'pending',
  `gateway_transaction_id` varchar(255) DEFAULT NULL,
  `gateway_response` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`gateway_response`)),
  `failure_reason` text DEFAULT NULL,
  `processed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedidos_compra`
--

CREATE TABLE `pedidos_compra` (
  `id` int(11) NOT NULL,
  `numero` varchar(20) DEFAULT NULL,
  `fornecedor_id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `data_pedido` date NOT NULL,
  `data_entrega_prevista` date DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT 0.00,
  `desconto` decimal(10,2) DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL,
  `status` enum('pendente','enviado','parcial','recebido','cancelado') DEFAULT 'pendente',
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedidos_compra_itens`
--

CREATE TABLE `pedidos_compra_itens` (
  `id` int(11) NOT NULL,
  `pedido_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `preco_total` decimal(10,2) NOT NULL,
  `quantidade_recebida` decimal(10,3) DEFAULT 0.000,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `perfil_permissoes`
--

CREATE TABLE `perfil_permissoes` (
  `id` int(11) NOT NULL,
  `perfil_id` int(11) NOT NULL,
  `permissao_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `perfis_usuario`
--

CREATE TABLE `perfis_usuario` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `nivel_acesso` int(11) DEFAULT 1,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `perguntas_pesquisa`
--

CREATE TABLE `perguntas_pesquisa` (
  `id` int(11) NOT NULL,
  `pesquisa_id` int(11) NOT NULL,
  `pergunta` text NOT NULL,
  `tipo` enum('multipla_escolha','texto','escala','sim_nao') DEFAULT 'multipla_escolha',
  `opcoes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`opcoes`)),
  `obrigatoria` tinyint(1) DEFAULT 0,
  `ordem` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `permissions`
--

CREATE TABLE `permissions` (
  `id` int(11) NOT NULL,
  `permission_name` varchar(100) NOT NULL,
  `module` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `permissions`
--

INSERT INTO `permissions` (`id`, `permission_name`, `module`, `description`, `created_at`) VALUES
(1, 'users.view', 'users', 'Visualizar usu??rios', '2025-10-20 23:31:26'),
(2, 'users.create', 'users', 'Criar usu??rios', '2025-10-20 23:31:26'),
(3, 'users.edit', 'users', 'Editar usu??rios', '2025-10-20 23:31:26'),
(4, 'users.delete', 'users', 'Excluir usu??rios', '2025-10-20 23:31:26'),
(5, 'products.view', 'products', 'Visualizar produtos', '2025-10-20 23:31:26'),
(6, 'products.create', 'products', 'Criar produtos', '2025-10-20 23:31:26'),
(7, 'products.edit', 'products', 'Editar produtos', '2025-10-20 23:31:26'),
(8, 'products.delete', 'products', 'Excluir produtos', '2025-10-20 23:31:26'),
(9, 'sales.view', 'sales', 'Visualizar vendas', '2025-10-20 23:31:26'),
(10, 'sales.create', 'sales', 'Criar vendas', '2025-10-20 23:31:26'),
(11, 'sales.edit', 'sales', 'Editar vendas', '2025-10-20 23:31:26'),
(12, 'sales.delete', 'sales', 'Excluir vendas', '2025-10-20 23:31:26'),
(13, 'customers.view', 'customers', 'Visualizar clientes', '2025-10-20 23:31:26'),
(14, 'customers.create', 'customers', 'Criar clientes', '2025-10-20 23:31:26'),
(15, 'customers.edit', 'customers', 'Editar clientes', '2025-10-20 23:31:26'),
(16, 'customers.delete', 'customers', 'Excluir clientes', '2025-10-20 23:31:26'),
(17, 'reports.view', 'reports', 'Visualizar relat??rios', '2025-10-20 23:31:26'),
(18, 'reports.export', 'reports', 'Exportar relat??rios', '2025-10-20 23:31:26'),
(19, 'settings.view', 'settings', 'Visualizar configura????es', '2025-10-20 23:31:26'),
(20, 'settings.edit', 'settings', 'Editar configura????es', '2025-10-20 23:31:26'),
(21, 'system.backup', 'system', 'Realizar backups', '2025-10-20 23:31:26'),
(22, 'system.logs', 'system', 'Visualizar logs', '2025-10-20 23:31:26'),
(23, 'system.maintenance', 'system', 'Modo manuten????o', '2025-10-20 23:31:26');

-- --------------------------------------------------------

--
-- Estrutura para tabela `permissoes`
--

CREATE TABLE `permissoes` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `modulo` varchar(50) DEFAULT NULL,
  `acao` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `pesquisas_satisfacao`
--

CREATE TABLE `pesquisas_satisfacao` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `data_inicio` date DEFAULT NULL,
  `data_fim` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `plano_contas`
--

CREATE TABLE `plano_contas` (
  `id` int(11) NOT NULL,
  `codigo` varchar(20) DEFAULT NULL,
  `nome` varchar(255) NOT NULL,
  `tipo` enum('receita','despesa','ativo','passivo','patrimonio') NOT NULL,
  `conta_pai_id` int(11) DEFAULT NULL,
  `nivel` int(11) DEFAULT 1,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `points_history`
--

CREATE TABLE `points_history` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `points_change` int(11) NOT NULL,
  `action_type` enum('earned','spent','bonus','penalty','refund') NOT NULL,
  `action_description` varchar(255) NOT NULL,
  `reference_type` enum('task','project','badge','reward','manual','system') NOT NULL,
  `reference_id` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Acionadores `points_history`
--
DELIMITER $$
CREATE TRIGGER `update_mission_progress` AFTER INSERT ON `points_history` FOR EACH ROW BEGIN
    
    UPDATE user_mission_progress ump
    JOIN missions m ON ump.mission_id = m.id
    SET ump.current_progress = ump.current_progress + 1,
        ump.is_completed = CASE WHEN ump.current_progress + 1 >= m.target_value THEN TRUE ELSE FALSE END,
        ump.completed_at = CASE WHEN ump.current_progress + 1 >= m.target_value THEN CURRENT_TIMESTAMP ELSE NULL END
    WHERE ump.user_id = NEW.user_id 
    AND m.mission_type IN ('daily', 'weekly', 'monthly')
    AND m.is_active = TRUE
    AND ump.is_completed = FALSE;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `update_user_points_after_history` AFTER INSERT ON `points_history` FOR EACH ROW BEGIN
    DECLARE current_total INT DEFAULT 0;
    DECLARE current_spent INT DEFAULT 0;
    DECLARE new_level_id INT DEFAULT NULL;
    
    
    SELECT 
        COALESCE(SUM(CASE WHEN points_change > 0 THEN points_change ELSE 0 END), 0),
        COALESCE(SUM(CASE WHEN points_change < 0 THEN ABS(points_change) ELSE 0 END), 0)
    INTO current_total, current_spent
    FROM points_history 
    WHERE user_id = NEW.user_id;
    
    
    SELECT id INTO new_level_id
    FROM user_levels 
    WHERE points_required <= (current_total - current_spent)
    ORDER BY points_required DESC 
    LIMIT 1;
    
    
    INSERT INTO user_points (user_id, total_points, available_points, spent_points, current_level_id)
    VALUES (NEW.user_id, current_total, current_total - current_spent, current_spent, new_level_id)
    ON DUPLICATE KEY UPDATE
        total_points = current_total,
        available_points = current_total - current_spent,
        spent_points = current_spent,
        current_level_id = new_level_id,
        updated_at = CURRENT_TIMESTAMP;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `ponto_eletronico`
--

CREATE TABLE `ponto_eletronico` (
  `id` int(11) NOT NULL,
  `funcionario_id` int(11) NOT NULL,
  `data_ponto` date NOT NULL,
  `entrada_manha` time DEFAULT NULL,
  `saida_almoco` time DEFAULT NULL,
  `retorno_almoco` time DEFAULT NULL,
  `saida_tarde` time DEFAULT NULL,
  `horas_trabalhadas` time DEFAULT NULL,
  `horas_extras` time DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `predictive_analytics`
--

CREATE TABLE `predictive_analytics` (
  `id` int(11) NOT NULL,
  `model_name` varchar(100) NOT NULL,
  `input_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`input_data`)),
  `prediction_result` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`prediction_result`)),
  `confidence_score` decimal(5,4) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `preferencias_usuario`
--

CREATE TABLE `preferencias_usuario` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `tema` varchar(20) DEFAULT 'light',
  `idioma` varchar(5) DEFAULT 'pt_BR',
  `timezone` varchar(50) DEFAULT 'America/Sao_Paulo',
  `notificacoes_email` tinyint(1) DEFAULT 1,
  `notificacoes_sistema` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos`
--

CREATE TABLE `produtos` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `categoria_id` int(11) DEFAULT NULL,
  `marca_id` int(11) DEFAULT NULL,
  `unidade_id` int(11) DEFAULT NULL,
  `codigo_barras` varchar(50) DEFAULT NULL,
  `codigo_interno` varchar(50) DEFAULT NULL,
  `preco` decimal(10,2) NOT NULL DEFAULT 0.00,
  `preco_custo` decimal(10,2) DEFAULT 0.00,
  `estoque` int(11) DEFAULT 0,
  `estoque_minimo` int(11) DEFAULT 0,
  `peso` decimal(8,3) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `produtos`
--

INSERT INTO `produtos` (`id`, `nome`, `descricao`, `categoria_id`, `marca_id`, `unidade_id`, `codigo_barras`, `codigo_interno`, `preco`, `preco_custo`, `estoque`, `estoque_minimo`, `peso`, `ativo`, `created_at`, `updated_at`) VALUES
(1, 'Cadeira Husky Tempest 7000', 'Cadeira Gamer confortavel', NULL, NULL, NULL, NULL, NULL, 879.90, 0.00, 0, 10, NULL, 1, '2025-10-23 00:26:39', '2025-10-23 00:26:39'),
(2, 'Cadeira Husky Tempest 7000', 'confortavel', NULL, NULL, NULL, NULL, NULL, 879.90, 0.00, 13, 10, NULL, 1, '2025-10-23 00:27:32', '2025-10-25 00:34:19'),
(3, 'Produto Teste', 'Descrição do produto teste', NULL, NULL, NULL, NULL, NULL, 99.99, 0.00, 50, 10, NULL, 1, '2025-10-24 01:26:34', '2025-10-24 01:26:34'),
(4, 'placa mae', 'rapida', NULL, NULL, NULL, NULL, NULL, 500.00, 0.00, 3, 10, NULL, 1, '2025-10-24 12:40:58', '2025-10-25 00:55:36'),
(5, 'Cadeira Husky Tempest 7000', 'cadeira monstra', NULL, NULL, NULL, NULL, NULL, 1.60, 0.00, 45, 10, NULL, 0, '2025-10-24 22:40:04', '2025-10-24 22:43:59'),
(6, 'Cadeira Husky Tempest 7000', 'cadeira monstra', NULL, NULL, NULL, NULL, NULL, 1.60, 0.00, 45, 10, NULL, 0, '2025-10-24 22:43:53', '2025-10-24 23:05:38');

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos_atributos`
--

CREATE TABLE `produtos_atributos` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `tipo` enum('texto','numero','data','booleano','lista') DEFAULT 'texto',
  `obrigatorio` tinyint(1) DEFAULT 0,
  `opcoes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`opcoes`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos_atributos_valores`
--

CREATE TABLE `produtos_atributos_valores` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `atributo_id` int(11) NOT NULL,
  `valor` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos_avaliacoes`
--

CREATE TABLE `produtos_avaliacoes` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `venda_id` int(11) DEFAULT NULL,
  `nota` int(11) NOT NULL CHECK (`nota` >= 1 and `nota` <= 5),
  `titulo` varchar(255) DEFAULT NULL,
  `comentario` text DEFAULT NULL,
  `aprovado` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos_canais`
--

CREATE TABLE `produtos_canais` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `canal_id` int(11) NOT NULL,
  `preco_canal` decimal(10,2) DEFAULT NULL,
  `estoque_canal` int(11) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos_codigos_barras`
--

CREATE TABLE `produtos_codigos_barras` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `tipo` enum('EAN13','EAN8','UPC','CODE128','CODE39') DEFAULT 'EAN13',
  `principal` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos_comparacao`
--

CREATE TABLE `produtos_comparacao` (
  `id` int(11) NOT NULL,
  `sessao_id` varchar(255) DEFAULT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `produto_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos_detalhes`
--

CREATE TABLE `produtos_detalhes` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `marca_id` int(11) DEFAULT NULL,
  `modelo` varchar(100) DEFAULT NULL,
  `cor` varchar(50) DEFAULT NULL,
  `tamanho` varchar(50) DEFAULT NULL,
  `material` varchar(100) DEFAULT NULL,
  `garantia_meses` int(11) DEFAULT 0,
  `origem` varchar(50) DEFAULT NULL,
  `ncm` varchar(10) DEFAULT NULL,
  `cest` varchar(10) DEFAULT NULL,
  `cfop` varchar(4) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos_historico_precos`
--

CREATE TABLE `produtos_historico_precos` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `preco_anterior` decimal(10,2) DEFAULT NULL,
  `preco_novo` decimal(10,2) NOT NULL,
  `motivo` varchar(255) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos_imagens`
--

CREATE TABLE `produtos_imagens` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `nome_arquivo` varchar(255) NOT NULL,
  `caminho` varchar(500) NOT NULL,
  `tamanho_bytes` int(11) DEFAULT NULL,
  `tipo_mime` varchar(100) DEFAULT NULL,
  `principal` tinyint(1) DEFAULT 0,
  `ordem` int(11) DEFAULT 0,
  `alt_text` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos_kits`
--

CREATE TABLE `produtos_kits` (
  `id` int(11) NOT NULL,
  `produto_kit_id` int(11) NOT NULL,
  `produto_item_id` int(11) NOT NULL,
  `quantidade` decimal(10,3) NOT NULL DEFAULT 1.000,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos_lotes`
--

CREATE TABLE `produtos_lotes` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `numero_lote` varchar(50) NOT NULL,
  `data_fabricacao` date DEFAULT NULL,
  `data_vencimento` date DEFAULT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `quantidade_disponivel` decimal(10,3) NOT NULL,
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos_precos_tabelas`
--

CREATE TABLE `produtos_precos_tabelas` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `tabela_id` int(11) NOT NULL,
  `preco` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos_promocoes`
--

CREATE TABLE `produtos_promocoes` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `tipo` enum('percentual','valor_fixo','preco_fixo') DEFAULT 'percentual',
  `valor` decimal(10,2) NOT NULL,
  `data_inicio` date NOT NULL,
  `data_fim` date NOT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos_promocoes_itens`
--

CREATE TABLE `produtos_promocoes_itens` (
  `id` int(11) NOT NULL,
  `promocao_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos_relacionados`
--

CREATE TABLE `produtos_relacionados` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `produto_relacionado_id` int(11) NOT NULL,
  `tipo` enum('similar','complementar','acessorio','substituto') DEFAULT 'similar',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos_variacoes`
--

CREATE TABLE `produtos_variacoes` (
  `id` int(11) NOT NULL,
  `produto_pai_id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `codigo_interno` varchar(50) DEFAULT NULL,
  `codigo_barras` varchar(50) DEFAULT NULL,
  `preco` decimal(10,2) DEFAULT NULL,
  `preco_custo` decimal(10,2) DEFAULT NULL,
  `estoque` int(11) DEFAULT 0,
  `peso` decimal(8,3) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `projetos`
--

CREATE TABLE `projetos` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `data_inicio` date NOT NULL,
  `data_fim_prevista` date DEFAULT NULL,
  `data_fim_real` date DEFAULT NULL,
  `orcamento` decimal(15,2) DEFAULT NULL,
  `custo_real` decimal(15,2) DEFAULT NULL,
  `status` enum('planejamento','em_andamento','pausado','concluido','cancelado') DEFAULT 'planejamento',
  `prioridade` enum('baixa','media','alta','urgente') DEFAULT 'media',
  `responsavel_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `queue_jobs`
--

CREATE TABLE `queue_jobs` (
  `id` bigint(20) NOT NULL,
  `queue` varchar(255) NOT NULL DEFAULT 'default',
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `reserved_at` timestamp NULL DEFAULT NULL,
  `available_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `recent_activities`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `recent_activities` (
`id` int(11)
,`user_name` varchar(100)
,`points_change` int(11)
,`action_type` enum('earned','spent','bonus','penalty','refund')
,`action_description` varchar(255)
,`created_at` timestamp
);

-- --------------------------------------------------------

--
-- Estrutura para tabela `recursos_projeto`
--

CREATE TABLE `recursos_projeto` (
  `id` int(11) NOT NULL,
  `projeto_id` int(11) NOT NULL,
  `tipo` enum('humano','material','financeiro','equipamento') NOT NULL,
  `nome` varchar(255) NOT NULL,
  `quantidade` decimal(10,2) DEFAULT NULL,
  `valor_unitario` decimal(10,2) DEFAULT NULL,
  `valor_total` decimal(15,2) DEFAULT NULL,
  `data_alocacao` date DEFAULT NULL,
  `data_liberacao` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `regimes_tributarios`
--

CREATE TABLE `regimes_tributarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `relatorios_analytics`
--

CREATE TABLE `relatorios_analytics` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `tipo` enum('vendas','trafego','conversao','comportamento') DEFAULT 'vendas',
  `parametros` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`parametros`)),
  `data_inicio` date DEFAULT NULL,
  `data_fim` date DEFAULT NULL,
  `dados_relatorio` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`dados_relatorio`)),
  `gerado_por` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `relatorios_salvos`
--

CREATE TABLE `relatorios_salvos` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `tipo` varchar(100) NOT NULL,
  `parametros` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`parametros`)),
  `usuario_id` int(11) DEFAULT NULL,
  `publico` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `report_schedules`
--

CREATE TABLE `report_schedules` (
  `id` int(11) NOT NULL,
  `report_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `frequency` enum('daily','weekly','monthly','quarterly') NOT NULL,
  `recipients` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`recipients`)),
  `next_run` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `last_run` timestamp NULL DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `request_logs`
--

CREATE TABLE `request_logs` (
  `id` int(11) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `user_agent` text DEFAULT NULL,
  `request_method` varchar(10) NOT NULL,
  `request_uri` varchar(500) NOT NULL,
  `response_code` int(11) NOT NULL,
  `response_time` decimal(8,3) NOT NULL,
  `memory_usage` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `respostas_pesquisa`
--

CREATE TABLE `respostas_pesquisa` (
  `id` int(11) NOT NULL,
  `pesquisa_id` int(11) NOT NULL,
  `pergunta_id` int(11) NOT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `resposta` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `rewards`
--

CREATE TABLE `rewards` (
  `id` int(11) NOT NULL,
  `reward_name` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `reward_type` enum('discount','feature','badge','physical','digital') NOT NULL,
  `points_cost` int(11) NOT NULL,
  `stock_quantity` int(11) DEFAULT -1,
  `max_per_user` int(11) DEFAULT 1,
  `is_active` tinyint(1) DEFAULT 1,
  `valid_from` date DEFAULT NULL,
  `valid_until` date DEFAULT NULL,
  `terms_conditions` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `rewards`
--

INSERT INTO `rewards` (`id`, `reward_name`, `description`, `reward_type`, `points_cost`, `stock_quantity`, `max_per_user`, `is_active`, `valid_from`, `valid_until`, `terms_conditions`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Desconto 5%', 'Desconto de 5% em servi??os', 'discount', 100, -1, 3, 1, NULL, NULL, NULL, NULL, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(2, 'Desconto 10%', 'Desconto de 10% em servi??os', 'discount', 200, -1, 2, 1, NULL, NULL, NULL, NULL, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(3, 'Desconto 15%', 'Desconto de 15% em servi??os', 'discount', 350, -1, 1, 1, NULL, NULL, NULL, NULL, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(4, 'Tema Premium', 'Acesso a temas premium do sistema', 'feature', 150, -1, 1, 1, NULL, NULL, NULL, NULL, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(5, 'Relat??rios Avan??ados', 'Acesso a relat??rios avan??ados por 30 dias', 'feature', 250, -1, 2, 1, NULL, NULL, NULL, NULL, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(6, 'Badge Personalizado', 'Crie seu pr??prio badge personalizado', 'badge', 500, 10, 1, 1, NULL, NULL, NULL, NULL, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(7, 'Consultoria 1h', 'Uma hora de consultoria gratuita', 'digital', 800, 5, 1, 1, NULL, NULL, NULL, NULL, '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(8, 'Camiseta GERETECH', 'Camiseta oficial do GERETECH', 'physical', 300, 20, 2, 1, NULL, NULL, NULL, NULL, '2025-10-20 23:32:05', '2025-10-20 23:32:05');

-- --------------------------------------------------------

--
-- Estrutura para tabela `reward_redemptions`
--

CREATE TABLE `reward_redemptions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `reward_id` int(11) NOT NULL,
  `points_spent` int(11) NOT NULL,
  `status` enum('pending','approved','delivered','cancelled','expired') DEFAULT 'pending',
  `redemption_code` varchar(50) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `redeemed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `processed_at` timestamp NULL DEFAULT NULL,
  `processed_by` int(11) DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `riscos_projeto`
--

CREATE TABLE `riscos_projeto` (
  `id` int(11) NOT NULL,
  `projeto_id` int(11) NOT NULL,
  `descricao` text NOT NULL,
  `probabilidade` enum('muito_baixa','baixa','media','alta','muito_alta') DEFAULT 'media',
  `impacto` enum('muito_baixo','baixo','medio','alto','muito_alto') DEFAULT 'medio',
  `estrategia_mitigacao` text DEFAULT NULL,
  `responsavel_id` int(11) DEFAULT NULL,
  `status` enum('identificado','em_monitoramento','mitigado','ocorrido') DEFAULT 'identificado',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `role_name` varchar(50) NOT NULL,
  `display_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `is_system_role` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `roles`
--

INSERT INTO `roles` (`id`, `role_name`, `display_name`, `description`, `is_system_role`, `created_at`, `updated_at`) VALUES
(1, 'super_admin', 'Super Administrador', 'Acesso total ao sistema', 1, '2025-10-20 23:31:26', '2025-10-20 23:31:26'),
(2, 'admin', 'Administrador', 'Administrador do sistema', 1, '2025-10-20 23:31:26', '2025-10-20 23:31:26'),
(3, 'manager', 'Gerente', 'Gerente com acesso a relat??rios e configura????es', 1, '2025-10-20 23:31:26', '2025-10-20 23:31:26'),
(4, 'seller', 'Vendedor', 'Vendedor com acesso a vendas e clientes', 1, '2025-10-20 23:31:26', '2025-10-20 23:31:26'),
(5, 'user', 'Usu??rio', 'Usu??rio b??sico do sistema', 1, '2025-10-20 23:31:26', '2025-10-20 23:31:26');

-- --------------------------------------------------------

--
-- Estrutura para tabela `role_permissions`
--

CREATE TABLE `role_permissions` (
  `id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  `granted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `granted_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `security_alerts`
--

CREATE TABLE `security_alerts` (
  `id` int(11) NOT NULL,
  `alert_type` varchar(50) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `severity` enum('low','medium','high','critical') DEFAULT 'medium',
  `user_id` int(11) DEFAULT NULL,
  `fraud_event_id` int(11) DEFAULT NULL,
  `status` enum('new','acknowledged','investigating','resolved','false_positive') DEFAULT 'new',
  `assigned_to` int(11) DEFAULT NULL,
  `assigned_at` timestamp NULL DEFAULT NULL,
  `resolved_at` timestamp NULL DEFAULT NULL,
  `resolution_notes` text DEFAULT NULL,
  `notification_sent` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Alertas de seguran??a gerados pelo sistema';

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `security_dashboard`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `security_dashboard` (
`metric_type` varchar(15)
,`total_count` bigint(21)
,`critical_count` bigint(21)
,`high_count` bigint(21)
,`pending_count` bigint(21)
,`metric_date` date
);

-- --------------------------------------------------------

--
-- Estrutura para tabela `security_incidents`
--

CREATE TABLE `security_incidents` (
  `id` int(11) NOT NULL,
  `incident_type` varchar(100) NOT NULL,
  `severity` enum('low','medium','high','critical') NOT NULL,
  `description` text DEFAULT NULL,
  `affected_user_id` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `resolved` tinyint(1) DEFAULT 0,
  `resolved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `security_logs`
--

CREATE TABLE `security_logs` (
  `id` int(11) NOT NULL,
  `log_type` enum('authentication','authorization','data_access','system_change','fraud_detection','security_incident') NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `session_id` varchar(128) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `action_performed` varchar(255) NOT NULL,
  `resource_accessed` varchar(255) DEFAULT NULL,
  `request_method` varchar(10) DEFAULT NULL,
  `request_url` text DEFAULT NULL,
  `request_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`request_data`)),
  `response_status` int(11) DEFAULT NULL,
  `severity` enum('info','warning','error','critical') DEFAULT 'info',
  `additional_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`additional_data`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Logs detalhados de eventos de seguran??a';

-- --------------------------------------------------------

--
-- Estrutura para tabela `security_settings`
--

CREATE TABLE `security_settings` (
  `id` int(11) NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` enum('string','integer','boolean','json') DEFAULT 'string',
  `description` text DEFAULT NULL,
  `category` varchar(50) DEFAULT 'general',
  `is_sensitive` tinyint(1) DEFAULT 0,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Configura????es gerais de seguran??a do sistema';

--
-- Despejando dados para a tabela `security_settings`
--

INSERT INTO `security_settings` (`id`, `setting_key`, `setting_value`, `setting_type`, `description`, `category`, `is_sensitive`, `updated_by`, `updated_at`) VALUES
(1, 'max_login_attempts', '5', 'integer', 'M??ximo de tentativas de login antes do bloqueio', 'authentication', 0, NULL, '2025-10-20 23:32:33'),
(2, 'login_block_duration', '15', 'integer', 'Dura????o do bloqueio em minutos ap??s exceder tentativas', 'authentication', 0, NULL, '2025-10-20 23:32:33'),
(3, 'session_timeout', '30', 'integer', 'Timeout da sess??o em minutos', 'session', 0, NULL, '2025-10-20 23:32:33'),
(4, 'require_2fa_for_admin', 'true', 'boolean', 'Exigir autentica????o de dois fatores para administradores', 'authentication', 0, NULL, '2025-10-20 23:32:33'),
(5, 'enable_geolocation_check', 'true', 'boolean', 'Habilitar verifica????o de geolocaliza????o', 'security', 0, NULL, '2025-10-20 23:32:33'),
(6, 'fraud_detection_enabled', 'true', 'boolean', 'Habilitar sistema de detec????o de fraudes', 'fraud_detection', 0, NULL, '2025-10-20 23:32:33'),
(7, 'auto_block_suspicious_ips', 'true', 'boolean', 'Bloquear automaticamente IPs suspeitos', 'security', 0, NULL, '2025-10-20 23:32:33'),
(8, 'alert_email_recipients', '[\"admin@geretech.com\"]', 'json', 'Lista de emails para receber alertas de seguran??a', 'notifications', 0, NULL, '2025-10-20 23:32:33'),
(9, 'min_password_strength', '3', 'integer', 'For??a m??nima da senha (1-5)', 'authentication', 0, NULL, '2025-10-20 23:32:33'),
(10, 'enable_captcha_after_failures', 'true', 'boolean', 'Habilitar CAPTCHA ap??s falhas de login', 'authentication', 0, NULL, '2025-10-20 23:32:33');

-- --------------------------------------------------------

--
-- Estrutura para tabela `segmentos_clientes`
--

CREATE TABLE `segmentos_clientes` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `criterios` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`criterios`)),
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `seguranca_logs`
--

CREATE TABLE `seguranca_logs` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `acao` varchar(100) DEFAULT NULL,
  `recurso` varchar(255) DEFAULT NULL,
  `sucesso` tinyint(1) DEFAULT 1,
  `detalhes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`detalhes`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `sensor_readings`
--

CREATE TABLE `sensor_readings` (
  `id` bigint(20) NOT NULL,
  `device_id` varchar(100) DEFAULT NULL,
  `sensor_type` varchar(50) DEFAULT NULL,
  `reading_value` decimal(15,6) DEFAULT NULL,
  `unit` varchar(20) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `servicos`
--

CREATE TABLE `servicos` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `categoria_servico_id` int(11) DEFAULT NULL,
  `preco_padrao` decimal(10,2) DEFAULT NULL,
  `unidade_cobranca` enum('hora','dia','mes','projeto','km') DEFAULT 'hora',
  `tempo_estimado` int(11) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `sessoes_ativas`
--

CREATE TABLE `sessoes_ativas` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `token` varchar(255) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `ultima_atividade` timestamp NOT NULL DEFAULT current_timestamp(),
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `sessoes_usuario`
--

CREATE TABLE `sessoes_usuario` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `token` varchar(255) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `expires_at` datetime NOT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `sms_campaigns`
--

CREATE TABLE `sms_campaigns` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `message` text NOT NULL,
  `target_audience` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`target_audience`)),
  `scheduled_at` timestamp NULL DEFAULT NULL,
  `sent_at` timestamp NULL DEFAULT NULL,
  `status` enum('draft','scheduled','sending','sent','failed') DEFAULT 'draft',
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `sped_contabil`
--

CREATE TABLE `sped_contabil` (
  `id` int(11) NOT NULL,
  `periodo_inicial` date NOT NULL,
  `periodo_final` date NOT NULL,
  `arquivo_gerado` varchar(500) DEFAULT NULL,
  `data_geracao` datetime DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `status` enum('processando','concluido','erro') DEFAULT 'processando',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `sped_fiscal`
--

CREATE TABLE `sped_fiscal` (
  `id` int(11) NOT NULL,
  `periodo_inicial` date NOT NULL,
  `periodo_final` date NOT NULL,
  `arquivo_gerado` varchar(500) DEFAULT NULL,
  `data_geracao` datetime DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `status` enum('processando','concluido','erro') DEFAULT 'processando',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `suppliers`
--

CREATE TABLE `suppliers` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `company_name` varchar(200) DEFAULT NULL,
  `cnpj` varchar(18) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `state` varchar(2) DEFAULT NULL,
  `zip_code` varchar(10) DEFAULT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `payment_terms` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `suspicious_login_attempts`
--

CREATE TABLE `suspicious_login_attempts` (
  `id` int(11) NOT NULL,
  `username` varchar(100) DEFAULT NULL,
  `ip_address` varchar(45) NOT NULL,
  `user_agent` text DEFAULT NULL,
  `attempt_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `failure_reason` enum('invalid_password','invalid_username','account_locked','suspicious_location','rate_limit') NOT NULL,
  `geolocation` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'Dados de geolocaliza????o do IP' CHECK (json_valid(`geolocation`)),
  `is_blocked` tinyint(1) DEFAULT 0,
  `block_duration` int(11) DEFAULT NULL COMMENT 'Dura????o do bloqueio em minutos',
  `fraud_event_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Tentativas de login consideradas suspeitas';

-- --------------------------------------------------------

--
-- Estrutura para tabela `suspicious_sessions`
--

CREATE TABLE `suspicious_sessions` (
  `id` int(11) NOT NULL,
  `session_id` varchar(128) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `start_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_activity` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `suspicious_activities` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`suspicious_activities`)),
  `risk_score` decimal(5,2) DEFAULT 0.00,
  `status` enum('active','terminated','expired','blocked') DEFAULT 'active',
  `termination_reason` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Sess??es marcadas como suspeitas';

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `suspicious_users`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `suspicious_users` (
`id` int(11)
,`nome` varchar(100)
,`email` varchar(100)
,`fraud_events_count` bigint(21)
,`last_fraud_event` timestamp
,`avg_deviation_score` decimal(9,6)
,`anomaly_count` bigint(21)
);

-- --------------------------------------------------------

--
-- Estrutura para tabela `system_alerts`
--

CREATE TABLE `system_alerts` (
  `id` int(11) NOT NULL,
  `alert_type` varchar(50) NOT NULL,
  `alert_level` enum('info','warning','error','critical') DEFAULT 'info',
  `title` varchar(200) NOT NULL,
  `message` text NOT NULL,
  `metric_value` decimal(10,2) DEFAULT NULL,
  `threshold_value` decimal(10,2) DEFAULT NULL,
  `is_resolved` tinyint(1) DEFAULT 0,
  `resolved_at` timestamp NULL DEFAULT NULL,
  `resolved_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `system_health`
--

CREATE TABLE `system_health` (
  `id` int(11) NOT NULL,
  `metric_name` varchar(100) NOT NULL,
  `metric_value` decimal(10,2) DEFAULT NULL,
  `status` enum('healthy','warning','critical') DEFAULT 'healthy',
  `checked_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `system_metrics`
--

CREATE TABLE `system_metrics` (
  `id` int(11) NOT NULL,
  `metric_type` varchar(50) NOT NULL,
  `metric_name` varchar(100) NOT NULL,
  `metric_value` decimal(10,2) NOT NULL,
  `unit` varchar(20) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `server_name` varchar(50) DEFAULT 'localhost'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tabelas_precos`
--

CREATE TABLE `tabelas_precos` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `tipo` enum('varejo','atacado','promocional','especial') DEFAULT 'varejo',
  `ativo` tinyint(1) DEFAULT 1,
  `data_inicio` date DEFAULT NULL,
  `data_fim` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tags`
--

CREATE TABLE `tags` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `cor` varchar(7) DEFAULT '#007bff',
  `descricao` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tags_registros`
--

CREATE TABLE `tags_registros` (
  `id` int(11) NOT NULL,
  `tag_id` int(11) NOT NULL,
  `tabela_origem` varchar(50) NOT NULL,
  `registro_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tarefas`
--

CREATE TABLE `tarefas` (
  `id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `tipo` enum('ligacao','email','reuniao','visita','proposta','follow_up') NOT NULL,
  `prioridade` enum('baixa','media','alta','urgente') DEFAULT 'media',
  `data_vencimento` datetime NOT NULL,
  `concluida` tinyint(1) DEFAULT 0,
  `data_conclusao` datetime DEFAULT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `lead_id` int(11) DEFAULT NULL,
  `oportunidade_id` int(11) DEFAULT NULL,
  `responsavel_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tarefas_projeto`
--

CREATE TABLE `tarefas_projeto` (
  `id` int(11) NOT NULL,
  `projeto_id` int(11) NOT NULL,
  `fase_id` int(11) DEFAULT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `data_inicio` date DEFAULT NULL,
  `data_fim_prevista` date DEFAULT NULL,
  `data_fim_real` date DEFAULT NULL,
  `horas_estimadas` decimal(8,2) DEFAULT NULL,
  `horas_trabalhadas` decimal(8,2) DEFAULT NULL,
  `prioridade` enum('baixa','media','alta','urgente') DEFAULT 'media',
  `status` enum('pendente','em_andamento','concluida','cancelada') DEFAULT 'pendente',
  `responsavel_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `templates_email`
--

CREATE TABLE `templates_email` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `assunto` varchar(255) DEFAULT NULL,
  `conteudo` text DEFAULT NULL,
  `variaveis` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`variaveis`)),
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tentativas_acesso`
--

CREATE TABLE `tentativas_acesso` (
  `id` int(11) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `sucesso` tinyint(1) DEFAULT 0,
  `motivo_falha` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tentativas_login`
--

CREATE TABLE `tentativas_login` (
  `id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `sucesso` tinyint(1) DEFAULT 0,
  `motivo_falha` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `territorios_vendas`
--

CREATE TABLE `territorios_vendas` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `cidades` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`cidades`)),
  `estados` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`estados`)),
  `ceps` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`ceps`)),
  `responsavel_id` int(11) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `testes_ab`
--

CREATE TABLE `testes_ab` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `tipo` enum('email','landing_page','banner','outros') DEFAULT 'email',
  `versao_a` text DEFAULT NULL,
  `versao_b` text DEFAULT NULL,
  `metrica_sucesso` varchar(100) DEFAULT NULL,
  `data_inicio` date DEFAULT NULL,
  `data_fim` date DEFAULT NULL,
  `participantes_a` int(11) DEFAULT 0,
  `participantes_b` int(11) DEFAULT 0,
  `conversoes_a` int(11) DEFAULT 0,
  `conversoes_b` int(11) DEFAULT 0,
  `vencedor` enum('a','b','empate') DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `timesheet`
--

CREATE TABLE `timesheet` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `projeto_id` int(11) DEFAULT NULL,
  `tarefa_id` int(11) DEFAULT NULL,
  `data_trabalho` date NOT NULL,
  `horas_trabalhadas` decimal(8,2) NOT NULL,
  `descricao_atividade` text DEFAULT NULL,
  `aprovado` tinyint(1) DEFAULT 0,
  `aprovado_por` int(11) DEFAULT NULL,
  `data_aprovacao` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tipos_documento`
--

CREATE TABLE `tipos_documento` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `sigla` varchar(10) DEFAULT NULL,
  `modelo` varchar(10) DEFAULT NULL,
  `serie` varchar(10) DEFAULT NULL,
  `numeracao_automatica` tinyint(1) DEFAULT 1,
  `proximo_numero` int(11) DEFAULT 1,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tokens_recuperacao`
--

CREATE TABLE `tokens_recuperacao` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `token` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL,
  `usado` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `top_suspicious_ips`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `top_suspicious_ips` (
`ip_address` varchar(45)
,`total_attempts` bigint(21)
,`unique_usernames` bigint(21)
,`last_attempt` timestamp
,`attempts_24h` bigint(21)
,`failure_reasons` mediumtext
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `top_users_by_points`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `top_users_by_points` (
`id` int(11)
,`nome` varchar(100)
,`email` varchar(100)
,`total_points` int(11)
,`level_name` varchar(50)
,`level_number` int(11)
,`ranking` bigint(21)
);

-- --------------------------------------------------------

--
-- Estrutura para tabela `transferencias_estoque`
--

CREATE TABLE `transferencias_estoque` (
  `id` int(11) NOT NULL,
  `numero_transferencia` varchar(50) NOT NULL,
  `origem` varchar(100) NOT NULL,
  `destino` varchar(100) NOT NULL,
  `status` enum('pendente','em_transito','concluida','cancelada') DEFAULT 'pendente',
  `data_transferencia` date NOT NULL,
  `data_recebimento` date DEFAULT NULL,
  `usuario_origem_id` int(11) NOT NULL,
  `usuario_destino_id` int(11) DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `transportadoras`
--

CREATE TABLE `transportadoras` (
  `id` int(11) NOT NULL,
  `razao_social` varchar(255) NOT NULL,
  `nome_fantasia` varchar(255) DEFAULT NULL,
  `cnpj` varchar(18) DEFAULT NULL,
  `inscricao_estadual` varchar(20) DEFAULT NULL,
  `endereco` varchar(255) DEFAULT NULL,
  `numero` varchar(10) DEFAULT NULL,
  `complemento` varchar(100) DEFAULT NULL,
  `bairro` varchar(100) DEFAULT NULL,
  `cidade` varchar(100) DEFAULT NULL,
  `estado` varchar(2) DEFAULT NULL,
  `cep` varchar(10) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `contato` varchar(255) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `treinamentos`
--

CREATE TABLE `treinamentos` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `instrutor` varchar(255) DEFAULT NULL,
  `carga_horaria` int(11) DEFAULT NULL,
  `data_inicio` date DEFAULT NULL,
  `data_fim` date DEFAULT NULL,
  `local` varchar(255) DEFAULT NULL,
  `custo` decimal(10,2) DEFAULT NULL,
  `status` enum('planejado','em_andamento','concluido','cancelado') DEFAULT 'planejado',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `trusted_ips`
--

CREATE TABLE `trusted_ips` (
  `id` int(11) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `added_by` int(11) NOT NULL,
  `added_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `expires_at` timestamp NULL DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Lista de IPs confi??veis (whitelist)';

-- --------------------------------------------------------

--
-- Estrutura para tabela `unidades_medida`
--

CREATE TABLE `unidades_medida` (
  `id` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `sigla` varchar(10) NOT NULL,
  `tipo` enum('peso','volume','comprimento','area','unidade') DEFAULT 'unidade',
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `unidades_medida`
--

INSERT INTO `unidades_medida` (`id`, `nome`, `sigla`, `tipo`, `ativo`, `created_at`) VALUES
(1, 'Unidade', 'UN', '', 1, '2025-10-20 23:25:13'),
(2, 'Quilograma', 'KG', 'peso', 1, '2025-10-20 23:25:13'),
(3, 'Metro', 'M', 'comprimento', 1, '2025-10-20 23:25:13'),
(4, 'Litro', 'L', 'volume', 1, '2025-10-20 23:25:13');

-- --------------------------------------------------------

--
-- Estrutura para tabela `user_badges`
--

CREATE TABLE `user_badges` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `badge_id` int(11) NOT NULL,
  `earned_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `progress` decimal(5,2) DEFAULT 100.00,
  `is_visible` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `user_behavior_analysis`
--

CREATE TABLE `user_behavior_analysis` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `session_id` varchar(128) DEFAULT NULL,
  `behavior_type` enum('login_pattern','navigation_pattern','transaction_pattern','data_access_pattern') NOT NULL,
  `behavior_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`behavior_data`)),
  `normal_pattern` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'Padr??o normal do usu??rio' CHECK (json_valid(`normal_pattern`)),
  `deviation_score` decimal(5,2) DEFAULT 0.00,
  `is_anomaly` tinyint(1) DEFAULT 0,
  `analysis_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='An??lise de comportamento dos usu??rios';

-- --------------------------------------------------------

--
-- Estrutura para tabela `user_behavior_analytics`
--

CREATE TABLE `user_behavior_analytics` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `session_id` varchar(255) DEFAULT NULL,
  `page_url` varchar(500) DEFAULT NULL,
  `action_type` varchar(100) DEFAULT NULL,
  `action_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`action_data`)),
  `user_agent` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `user_gamification_stats`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `user_gamification_stats` (
`user_id` int(11)
,`user_name` varchar(100)
,`email` varchar(100)
,`total_points` int(11)
,`available_points` int(11)
,`spent_points` int(11)
,`level_name` varchar(50)
,`level_number` int(11)
,`level_color` varchar(7)
,`level_icon` varchar(100)
,`total_badges` bigint(21)
,`completed_missions` bigint(21)
,`total_redemptions` bigint(21)
);

-- --------------------------------------------------------

--
-- Estrutura para tabela `user_levels`
--

CREATE TABLE `user_levels` (
  `id` int(11) NOT NULL,
  `level_name` varchar(50) NOT NULL,
  `level_number` int(11) NOT NULL,
  `points_required` int(11) NOT NULL,
  `description` text DEFAULT NULL,
  `benefits` text DEFAULT NULL,
  `icon` varchar(100) DEFAULT NULL,
  `color` varchar(7) DEFAULT '#007bff',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `user_levels`
--

INSERT INTO `user_levels` (`id`, `level_name`, `level_number`, `points_required`, `description`, `benefits`, `icon`, `color`, `created_at`, `updated_at`) VALUES
(1, 'Iniciante', 1, 0, 'Bem-vindo ao sistema!', 'Acesso b??sico ao sistema', 'fas fa-seedling', '#28a745', '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(2, 'Aprendiz', 2, 100, 'Voc?? est?? aprendendo!', 'Acesso a recursos b??sicos', 'fas fa-graduation-cap', '#17a2b8', '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(3, 'Praticante', 3, 300, 'Ganhando experi??ncia', 'Acesso a recursos intermedi??rios', 'fas fa-tools', '#ffc107', '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(4, 'Especialista', 4, 600, 'Conhecimento avan??ado', 'Acesso a recursos avan??ados', 'fas fa-star', '#fd7e14', '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(5, 'Mestre', 5, 1000, 'Dom??nio completo', 'Acesso total + benef??cios especiais', 'fas fa-crown', '#6f42c1', '2025-10-20 23:32:05', '2025-10-20 23:32:05'),
(6, 'Lenda', 6, 1500, 'Status lend??rio', 'Todos os benef??cios + reconhecimento especial', 'fas fa-trophy', '#dc3545', '2025-10-20 23:32:05', '2025-10-20 23:32:05');

-- --------------------------------------------------------

--
-- Estrutura para tabela `user_mission_progress`
--

CREATE TABLE `user_mission_progress` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `mission_id` int(11) NOT NULL,
  `current_progress` int(11) DEFAULT 0,
  `is_completed` tinyint(1) DEFAULT 0,
  `completed_at` timestamp NULL DEFAULT NULL,
  `started_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `user_points`
--

CREATE TABLE `user_points` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `total_points` int(11) DEFAULT 0,
  `available_points` int(11) DEFAULT 0,
  `spent_points` int(11) DEFAULT 0,
  `current_level_id` int(11) DEFAULT NULL,
  `level_progress` decimal(5,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `user_roles`
--

CREATE TABLE `user_roles` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `assigned_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `assigned_by` int(11) DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `user_sessions`
--

CREATE TABLE `user_sessions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `session_id` varchar(128) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `user_agent` text DEFAULT NULL,
  `login_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_activity` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_active` tinyint(1) DEFAULT 1,
  `logout_time` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `email`, `senha`, `ativo`, `created_at`, `updated_at`) VALUES
(1, 'JoÒo Silva', 'joao@teste.com', '$2y$10$5fs9qAnT.HzVW2RYn78HrOg1LGrimR4hbu8XcjG551.F6mdaRafS2', 1, '2025-10-20 23:38:48', '2025-10-24 12:32:36'),
(2, 'Pedro Santos', 'pedro@teste.com', '$2y$10$5fs9qAnT.HzVW2RYn78HrOg1LGrimR4hbu8XcjG551.F6mdaRafS2', 1, '2025-10-20 23:38:48', '2025-10-24 12:32:36'),
(3, 'Maria Oliveira', 'maria@teste.com', '$2y$10$5fs9qAnT.HzVW2RYn78HrOg1LGrimR4hbu8XcjG551.F6mdaRafS2', 1, '2025-10-20 23:38:48', '2025-10-24 12:32:36'),
(4, 'Ana Costa', 'ana@teste.com', '$2y$10$5fs9qAnT.HzVW2RYn78HrOg1LGrimR4hbu8XcjG551.F6mdaRafS2', 1, '2025-10-20 23:38:48', '2025-10-24 12:32:36'),
(8, 'Admin Teste', 'admin@teste.com', '$2y$10$aHxvKaqGF6Zcspb1.NpzVOwbyrNPX8Px/X7jub2Hqr1gjyR1Oe3fa', 1, '2025-10-23 23:57:21', '2025-10-23 23:57:21'),
(9, 'Usuario Teste', 'user@teste.com', '$2y$10$4L7ilR1niNSPq34CzXayg.EqYqyIGcAyHKEK9oiXyJ5EID3GeZTJO', 1, '2025-10-23 23:57:22', '2025-10-23 23:57:22'),
(10, 'Gerente Teste', 'gerente@teste.com', '$2y$10$w5u0xodEZyT2TM5eR.QC8uQjK9pYajtGyu/65zIwu/ggUFHemcc6e', 1, '2025-10-23 23:57:22', '2025-10-23 23:57:22'),
(12, 'Gustavo Ferreria de Brito', 'pedrinhodomal@gmail.com', '$2y$10$o9TzgMd2Vww0Ug6f0PW2D.t2EMcqTeS7L94q7ym3U7xVFu1psuZH.', 1, '2025-10-24 22:15:20', '2025-10-24 22:15:20'),
(13, 'Pedro', 'pedroh@gmail.com', '$2y$10$FyXuCt.RkYEK9v.21k0Tx.cC07u2jtvUlvQ2sQySbywgngtYfTFPW', 1, '2025-10-24 23:55:21', '2025-10-24 23:55:21');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuario_departamentos`
--

CREATE TABLE `usuario_departamentos` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `departamento_id` int(11) NOT NULL,
  `cargo` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuario_grupos`
--

CREATE TABLE `usuario_grupos` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `grupo_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuario_perfis`
--

CREATE TABLE `usuario_perfis` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `perfil_id` int(11) NOT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `veiculos`
--

CREATE TABLE `veiculos` (
  `id` int(11) NOT NULL,
  `placa` varchar(10) DEFAULT NULL,
  `modelo` varchar(100) DEFAULT NULL,
  `marca` varchar(100) DEFAULT NULL,
  `ano` int(11) DEFAULT NULL,
  `cor` varchar(50) DEFAULT NULL,
  `combustivel` enum('gasolina','etanol','diesel','flex','eletrico','hibrido') DEFAULT 'flex',
  `km_atual` int(11) DEFAULT 0,
  `status` enum('ativo','manutencao','vendido','sinistrado') DEFAULT 'ativo',
  `responsavel_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `vendas`
--

CREATE TABLE `vendas` (
  `id` int(11) NOT NULL,
  `numero` varchar(20) DEFAULT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `data_venda` date NOT NULL,
  `subtotal` decimal(10,2) DEFAULT 0.00,
  `desconto` decimal(10,2) DEFAULT 0.00,
  `acrescimo` decimal(10,2) DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL,
  `status` enum('pendente','concluida','cancelada') DEFAULT 'pendente',
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `vendas`
--

INSERT INTO `vendas` (`id`, `numero`, `cliente_id`, `usuario_id`, `data_venda`, `subtotal`, `desconto`, `acrescimo`, `total`, `status`, `observacoes`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, 13, '2025-10-24', 4000.00, 0.00, 0.00, 4000.00, 'concluida', NULL, '2025-10-25 00:55:36', '2025-10-25 00:55:36');

-- --------------------------------------------------------

--
-- Estrutura para tabela `vendas_detalhes`
--

CREATE TABLE `vendas_detalhes` (
  `id` int(11) NOT NULL,
  `venda_id` int(11) NOT NULL,
  `tipo_venda` enum('balcao','delivery','online','telefone') DEFAULT 'balcao',
  `origem` varchar(100) DEFAULT NULL,
  `canal_venda` varchar(100) DEFAULT NULL,
  `vendedor_comissao` decimal(5,2) DEFAULT 0.00,
  `observacoes_internas` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `vendas_devolucoes`
--

CREATE TABLE `vendas_devolucoes` (
  `id` int(11) NOT NULL,
  `venda_id` int(11) NOT NULL,
  `numero` varchar(20) DEFAULT NULL,
  `data_devolucao` date NOT NULL,
  `motivo` text DEFAULT NULL,
  `valor_total` decimal(10,2) NOT NULL,
  `status` enum('pendente','processada','cancelada') DEFAULT 'pendente',
  `usuario_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `vendas_devolucoes_itens`
--

CREATE TABLE `vendas_devolucoes_itens` (
  `id` int(11) NOT NULL,
  `devolucao_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `preco_total` decimal(10,2) NOT NULL,
  `motivo` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `vendas_itens`
--

CREATE TABLE `vendas_itens` (
  `id` int(11) NOT NULL,
  `venda_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `preco_total` decimal(10,2) NOT NULL,
  `desconto_percentual` decimal(5,2) DEFAULT 0.00,
  `desconto_valor` decimal(10,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `vendas_pagamentos`
--

CREATE TABLE `vendas_pagamentos` (
  `id` int(11) NOT NULL,
  `venda_id` int(11) NOT NULL,
  `forma_pagamento_id` int(11) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `data_pagamento` date DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `vendas_parcelas`
--

CREATE TABLE `vendas_parcelas` (
  `id` int(11) NOT NULL,
  `venda_id` int(11) NOT NULL,
  `numero_parcela` int(11) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `data_vencimento` date NOT NULL,
  `data_pagamento` date DEFAULT NULL,
  `valor_pago` decimal(10,2) DEFAULT NULL,
  `status` enum('pendente','paga','vencida','cancelada') DEFAULT 'pendente',
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `vendas_status`
--

CREATE TABLE `vendas_status` (
  `id` int(11) NOT NULL,
  `venda_id` int(11) NOT NULL,
  `status_anterior` enum('pendente','concluida','cancelada') DEFAULT NULL,
  `status_novo` enum('pendente','concluida','cancelada') NOT NULL,
  `motivo` text DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `vendas_trocas`
--

CREATE TABLE `vendas_trocas` (
  `id` int(11) NOT NULL,
  `venda_id` int(11) NOT NULL,
  `numero` varchar(20) DEFAULT NULL,
  `data_troca` date NOT NULL,
  `motivo` text DEFAULT NULL,
  `diferenca_valor` decimal(10,2) DEFAULT 0.00,
  `status` enum('pendente','processada','cancelada') DEFAULT 'pendente',
  `usuario_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `vendas_trocas_itens_devolvidos`
--

CREATE TABLE `vendas_trocas_itens_devolvidos` (
  `id` int(11) NOT NULL,
  `troca_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `preco_total` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `vendas_trocas_itens_entregues`
--

CREATE TABLE `vendas_trocas_itens_entregues` (
  `id` int(11) NOT NULL,
  `troca_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `preco_total` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `venda_itens`
--

CREATE TABLE `venda_itens` (
  `id` int(11) NOT NULL,
  `venda_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `desconto_percentual` decimal(5,2) DEFAULT 0.00,
  `preco_total` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `venda_itens`
--

INSERT INTO `venda_itens` (`id`, `venda_id`, `produto_id`, `quantidade`, `preco_unitario`, `desconto_percentual`, `preco_total`) VALUES
(1, 1, 4, 8, 500.00, 0.00, 4000.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `versoes_sistema`
--

CREATE TABLE `versoes_sistema` (
  `id` int(11) NOT NULL,
  `versao` varchar(20) NOT NULL,
  `data_lancamento` date NOT NULL,
  `changelog` text DEFAULT NULL,
  `tipo` enum('major','minor','patch','hotfix') DEFAULT 'minor',
  `obrigatoria` tinyint(1) DEFAULT 0,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `viagens`
--

CREATE TABLE `viagens` (
  `id` int(11) NOT NULL,
  `veiculo_id` int(11) NOT NULL,
  `motorista_id` int(11) NOT NULL,
  `origem` varchar(255) DEFAULT NULL,
  `destino` varchar(255) DEFAULT NULL,
  `data_saida` datetime DEFAULT NULL,
  `data_retorno` datetime DEFAULT NULL,
  `km_inicial` int(11) DEFAULT NULL,
  `km_final` int(11) DEFAULT NULL,
  `combustivel_gasto` decimal(8,2) DEFAULT NULL,
  `valor_combustivel` decimal(8,2) DEFAULT NULL,
  `pedagios` decimal(8,2) DEFAULT NULL,
  `outras_despesas` decimal(8,2) DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `v_alert_dashboard`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `v_alert_dashboard` (
`id` int(11)
,`alert_type` varchar(50)
,`alert_level` enum('info','warning','error','critical')
,`title` varchar(200)
,`message` text
,`metric_value` decimal(10,2)
,`threshold_value` decimal(10,2)
,`is_resolved` tinyint(1)
,`created_at` timestamp
,`priority_order` int(1)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `v_recent_metrics`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `v_recent_metrics` (
`metric_type` varchar(50)
,`metric_name` varchar(100)
,`metric_value` decimal(10,2)
,`unit` varchar(20)
,`timestamp` timestamp
,`server_name` varchar(50)
);

-- --------------------------------------------------------

--
-- Estrutura para tabela `webhooks`
--

CREATE TABLE `webhooks` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `url` varchar(500) NOT NULL,
  `eventos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`eventos`)),
  `secret` varchar(255) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `webhook_logs`
--

CREATE TABLE `webhook_logs` (
  `id` int(11) NOT NULL,
  `webhook_id` int(11) NOT NULL,
  `evento` varchar(100) NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`payload`)),
  `response_status` int(11) DEFAULT NULL,
  `response_body` text DEFAULT NULL,
  `tentativas` int(11) DEFAULT 1,
  `sucesso` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `webhook_subscriptions`
--

CREATE TABLE `webhook_subscriptions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `event_type` varchar(100) NOT NULL,
  `callback_url` varchar(500) NOT NULL,
  `secret_key` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `workflow_steps`
--

CREATE TABLE `workflow_steps` (
  `id` int(11) NOT NULL,
  `workflow_type_id` int(11) NOT NULL,
  `step_order` int(11) NOT NULL,
  `step_name` varchar(100) NOT NULL,
  `required_role` varchar(50) DEFAULT NULL,
  `timeout_hours` int(11) DEFAULT 24,
  `is_parallel` tinyint(1) DEFAULT 0,
  `conditions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`conditions`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `workflow_types`
--

CREATE TABLE `workflow_types` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `max_amount` decimal(15,2) DEFAULT NULL,
  `auto_approve_threshold` decimal(15,2) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para view `recent_activities`
--
DROP TABLE IF EXISTS `recent_activities`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `recent_activities`  AS SELECT `ph`.`id` AS `id`, `u`.`nome` AS `user_name`, `ph`.`points_change` AS `points_change`, `ph`.`action_type` AS `action_type`, `ph`.`action_description` AS `action_description`, `ph`.`created_at` AS `created_at` FROM (`points_history` `ph` join `usuarios` `u` on(`ph`.`user_id` = `u`.`id`)) ORDER BY `ph`.`created_at` DESC LIMIT 0, 50 ;

-- --------------------------------------------------------

--
-- Estrutura para view `security_dashboard`
--
DROP TABLE IF EXISTS `security_dashboard`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `security_dashboard`  AS SELECT 'fraud_events' AS `metric_type`, count(0) AS `total_count`, count(case when `fraud_events`.`severity` = 'critical' then 1 end) AS `critical_count`, count(case when `fraud_events`.`severity` = 'high' then 1 end) AS `high_count`, count(case when `fraud_events`.`status` = 'pending' then 1 end) AS `pending_count`, cast(`fraud_events`.`created_at` as date) AS `metric_date` FROM `fraud_events` WHERE `fraud_events`.`created_at` >= current_timestamp() - interval 30 day GROUP BY cast(`fraud_events`.`created_at` as date)union all select 'blocked_ips' AS `metric_type`,count(0) AS `total_count`,count(case when `blocked_ips`.`is_permanent` = 1 then 1 end) AS `critical_count`,count(case when `blocked_ips`.`blocked_until` > current_timestamp() then 1 end) AS `high_count`,count(case when `blocked_ips`.`whitelist_requested` = 1 and `blocked_ips`.`whitelist_approved` = 0 then 1 end) AS `pending_count`,cast(`blocked_ips`.`blocked_at` as date) AS `metric_date` from `blocked_ips` where `blocked_ips`.`blocked_at` >= current_timestamp() - interval 30 day group by cast(`blocked_ips`.`blocked_at` as date) union all select 'security_alerts' AS `metric_type`,count(0) AS `total_count`,count(case when `security_alerts`.`severity` = 'critical' then 1 end) AS `critical_count`,count(case when `security_alerts`.`severity` = 'high' then 1 end) AS `high_count`,count(case when `security_alerts`.`status` = 'new' then 1 end) AS `pending_count`,cast(`security_alerts`.`created_at` as date) AS `metric_date` from `security_alerts` where `security_alerts`.`created_at` >= current_timestamp() - interval 30 day group by cast(`security_alerts`.`created_at` as date)  ;

-- --------------------------------------------------------

--
-- Estrutura para view `suspicious_users`
--
DROP TABLE IF EXISTS `suspicious_users`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `suspicious_users`  AS SELECT `u`.`id` AS `id`, `u`.`nome` AS `nome`, `u`.`email` AS `email`, count(`fe`.`id`) AS `fraud_events_count`, max(`fe`.`created_at`) AS `last_fraud_event`, avg(`uba`.`deviation_score`) AS `avg_deviation_score`, count(case when `uba`.`is_anomaly` = 1 then 1 end) AS `anomaly_count` FROM ((`usuarios` `u` left join `fraud_events` `fe` on(`u`.`id` = `fe`.`user_id`)) left join `user_behavior_analysis` `uba` on(`u`.`id` = `uba`.`user_id`)) WHERE `fe`.`created_at` >= current_timestamp() - interval 30 day OR `uba`.`analysis_date` >= current_timestamp() - interval 30 day GROUP BY `u`.`id`, `u`.`nome`, `u`.`email` HAVING `fraud_events_count` > 0 OR `anomaly_count` > 0 ORDER BY count(`fe`.`id`) DESC, avg(`uba`.`deviation_score`) DESC ;

-- --------------------------------------------------------

--
-- Estrutura para view `top_suspicious_ips`
--
DROP TABLE IF EXISTS `top_suspicious_ips`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `top_suspicious_ips`  AS SELECT `suspicious_login_attempts`.`ip_address` AS `ip_address`, count(0) AS `total_attempts`, count(distinct `suspicious_login_attempts`.`username`) AS `unique_usernames`, max(`suspicious_login_attempts`.`attempt_time`) AS `last_attempt`, count(case when `suspicious_login_attempts`.`attempt_time` >= current_timestamp() - interval 24 hour then 1 end) AS `attempts_24h`, group_concat(distinct `suspicious_login_attempts`.`failure_reason` separator ',') AS `failure_reasons` FROM `suspicious_login_attempts` WHERE `suspicious_login_attempts`.`attempt_time` >= current_timestamp() - interval 7 day GROUP BY `suspicious_login_attempts`.`ip_address` HAVING `total_attempts` >= 3 ORDER BY count(0) DESC, max(`suspicious_login_attempts`.`attempt_time`) DESC LIMIT 0, 50 ;

-- --------------------------------------------------------

--
-- Estrutura para view `top_users_by_points`
--
DROP TABLE IF EXISTS `top_users_by_points`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `top_users_by_points`  AS SELECT `u`.`id` AS `id`, `u`.`nome` AS `nome`, `u`.`email` AS `email`, `up`.`total_points` AS `total_points`, `ul`.`level_name` AS `level_name`, `ul`.`level_number` AS `level_number`, rank() over ( order by `up`.`total_points` desc) AS `ranking` FROM ((`usuarios` `u` join `user_points` `up` on(`u`.`id` = `up`.`user_id`)) left join `user_levels` `ul` on(`up`.`current_level_id` = `ul`.`id`)) ORDER BY `up`.`total_points` DESC ;

-- --------------------------------------------------------

--
-- Estrutura para view `user_gamification_stats`
--
DROP TABLE IF EXISTS `user_gamification_stats`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `user_gamification_stats`  AS SELECT `u`.`id` AS `user_id`, `u`.`nome` AS `user_name`, `u`.`email` AS `email`, coalesce(`up`.`total_points`,0) AS `total_points`, coalesce(`up`.`available_points`,0) AS `available_points`, coalesce(`up`.`spent_points`,0) AS `spent_points`, `ul`.`level_name` AS `level_name`, `ul`.`level_number` AS `level_number`, `ul`.`color` AS `level_color`, `ul`.`icon` AS `level_icon`, (select count(0) from `user_badges` `ub` where `ub`.`user_id` = `u`.`id` and `ub`.`is_visible` = 1) AS `total_badges`, (select count(0) from `user_mission_progress` `ump` where `ump`.`user_id` = `u`.`id` and `ump`.`is_completed` = 1) AS `completed_missions`, (select count(0) from `reward_redemptions` `rr` where `rr`.`user_id` = `u`.`id`) AS `total_redemptions` FROM ((`usuarios` `u` left join `user_points` `up` on(`u`.`id` = `up`.`user_id`)) left join `user_levels` `ul` on(`up`.`current_level_id` = `ul`.`id`)) ;

-- --------------------------------------------------------

--
-- Estrutura para view `v_alert_dashboard`
--
DROP TABLE IF EXISTS `v_alert_dashboard`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_alert_dashboard`  AS SELECT `a`.`id` AS `id`, `a`.`alert_type` AS `alert_type`, `a`.`alert_level` AS `alert_level`, `a`.`title` AS `title`, `a`.`message` AS `message`, `a`.`metric_value` AS `metric_value`, `a`.`threshold_value` AS `threshold_value`, `a`.`is_resolved` AS `is_resolved`, `a`.`created_at` AS `created_at`, CASE WHEN `a`.`is_resolved` = 0 AND `a`.`alert_level` = 'critical' THEN 1 WHEN `a`.`is_resolved` = 0 AND `a`.`alert_level` = 'error' THEN 2 WHEN `a`.`is_resolved` = 0 AND `a`.`alert_level` = 'warning' THEN 3 ELSE 4 END AS `priority_order` FROM `system_alerts` AS `a` WHERE `a`.`created_at` >= current_timestamp() - interval 24 hour ORDER BY CASE WHEN `a`.`is_resolved` = 0 AND `a`.`alert_level` = 'critical' THEN 1 WHEN `a`.`is_resolved` = 0 AND `a`.`alert_level` = 'error' THEN 2 WHEN `a`.`is_resolved` = 0 AND `a`.`alert_level` = 'warning' THEN 3 ELSE 4 END ASC, `a`.`created_at` DESC ;

-- --------------------------------------------------------

--
-- Estrutura para view `v_recent_metrics`
--
DROP TABLE IF EXISTS `v_recent_metrics`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_recent_metrics`  AS SELECT `system_metrics`.`metric_type` AS `metric_type`, `system_metrics`.`metric_name` AS `metric_name`, `system_metrics`.`metric_value` AS `metric_value`, `system_metrics`.`unit` AS `unit`, `system_metrics`.`timestamp` AS `timestamp`, `system_metrics`.`server_name` AS `server_name` FROM `system_metrics` WHERE `system_metrics`.`timestamp` >= current_timestamp() - interval 1 hour ORDER BY `system_metrics`.`timestamp` DESC ;

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `agenda`
--
ALTER TABLE `agenda`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cliente_id` (`cliente_id`),
  ADD KEY `idx_usuario` (`usuario_id`),
  ADD KEY `idx_data_inicio` (`data_inicio`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `agenda_participantes`
--
ALTER TABLE `agenda_participantes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_agenda_usuario` (`agenda_id`,`usuario_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `alertas_sistema`
--
ALTER TABLE `alertas_sistema`
  ADD PRIMARY KEY (`id`),
  ADD KEY `resolvido_por` (`resolvido_por`);

--
-- Índices de tabela `alert_notifications`
--
ALTER TABLE `alert_notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_alert` (`alert_id`),
  ADD KEY `idx_user` (`user_id`),
  ADD KEY `idx_read` (`is_read`),
  ADD KEY `idx_severity` (`severity`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Índices de tabela `alert_thresholds`
--
ALTER TABLE `alert_thresholds`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_metric` (`metric_type`,`metric_name`),
  ADD KEY `idx_metric_type` (`metric_type`),
  ADD KEY `idx_is_active` (`is_active`);

--
-- Índices de tabela `analises_vendas`
--
ALTER TABLE `analises_vendas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cliente_id` (`cliente_id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_periodo` (`periodo_inicio`,`periodo_fim`),
  ADD KEY `idx_produto` (`produto_id`),
  ADD KEY `idx_categoria` (`categoria_id`);

--
-- Índices de tabela `api_rate_limits`
--
ALTER TABLE `api_rate_limits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_endpoint` (`user_id`,`endpoint`);

--
-- Índices de tabela `api_tokens`
--
ALTER TABLE `api_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `idx_token` (`token`),
  ADD KEY `idx_usuario` (`usuario_id`),
  ADD KEY `idx_expires` (`expires_at`);

--
-- Índices de tabela `arquivos_anexos`
--
ALTER TABLE `arquivos_anexos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tabela_registro` (`tabela_origem`,`registro_id`),
  ADD KEY `idx_usuario` (`usuario_id`);

--
-- Índices de tabela `atualizacoes_aplicadas`
--
ALTER TABLE `atualizacoes_aplicadas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `versao_id` (`versao_id`),
  ADD KEY `aplicado_por` (`aplicado_por`);

--
-- Índices de tabela `audit_alerts`
--
ALTER TABLE `audit_alerts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_audit_alerts_type` (`alert_type`),
  ADD KEY `idx_audit_alerts_severity` (`severity`),
  ADD KEY `idx_audit_alerts_acknowledged` (`is_acknowledged`),
  ADD KEY `idx_audit_alerts_resolved` (`is_resolved`),
  ADD KEY `idx_audit_alerts_created_at` (`created_at`),
  ADD KEY `fk_audit_alerts_acknowledged_by` (`acknowledged_by`),
  ADD KEY `fk_audit_alerts_resolved_by` (`resolved_by`);

--
-- Índices de tabela `audit_config`
--
ALTER TABLE `audit_config`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_audit_config_key` (`config_key`),
  ADD KEY `idx_audit_config_active` (`is_active`),
  ADD KEY `fk_audit_config_updated_by` (`updated_by`);

--
-- Índices de tabela `audit_data_changes`
--
ALTER TABLE `audit_data_changes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_data_changes_audit_log` (`audit_log_id`),
  ADD KEY `idx_data_changes_table` (`table_name`),
  ADD KEY `idx_data_changes_record` (`record_id`),
  ADD KEY `idx_data_changes_operation` (`operation`),
  ADD KEY `idx_data_changes_created_at` (`created_at`),
  ADD KEY `idx_data_changes_composite` (`table_name`,`record_id`,`operation`);

--
-- Índices de tabela `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_table_record` (`table_name`,`record_id`),
  ADD KEY `idx_action` (`action`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `idx_severity` (`severity`),
  ADD KEY `idx_category` (`category`),
  ADD KEY `idx_session` (`session_id`),
  ADD KEY `idx_ip` (`ip_address`);

--
-- Índices de tabela `audit_security_events`
--
ALTER TABLE `audit_security_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_security_audit_log` (`audit_log_id`),
  ADD KEY `idx_security_category` (`event_category`),
  ADD KEY `idx_security_severity` (`severity`),
  ADD KEY `idx_security_source_ip` (`source_ip`),
  ADD KEY `idx_security_created_at` (`created_at`),
  ADD KEY `idx_security_risk_score` (`risk_score`);

--
-- Índices de tabela `audit_sessions`
--
ALTER TABLE `audit_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_audit_sessions_session_id` (`session_id`),
  ADD KEY `idx_audit_sessions_user_id` (`user_id`),
  ADD KEY `idx_audit_sessions_ip` (`ip_address`),
  ADD KEY `idx_audit_sessions_login_time` (`login_time`),
  ADD KEY `idx_audit_sessions_suspicious` (`is_suspicious`);

--
-- Índices de tabela `audit_statistics`
--
ALTER TABLE `audit_statistics`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_audit_stats_composite` (`stat_date`,`stat_hour`,`module`,`event_type`,`event_level`),
  ADD KEY `idx_audit_stats_date` (`stat_date`),
  ADD KEY `idx_audit_stats_module` (`module`),
  ADD KEY `idx_audit_stats_level` (`event_level`);

--
-- Índices de tabela `automacoes_marketing`
--
ALTER TABLE `automacoes_marketing`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `avaliacoes_desempenho`
--
ALTER TABLE `avaliacoes_desempenho`
  ADD PRIMARY KEY (`id`),
  ADD KEY `funcionario_id` (`funcionario_id`),
  ADD KEY `avaliador_id` (`avaliador_id`);

--
-- Índices de tabela `backups`
--
ALTER TABLE `backups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_backup_type` (`backup_type`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `idx_expires_at` (`expires_at`);

--
-- Índices de tabela `backups_sistema`
--
ALTER TABLE `backups_sistema`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `backup_configuracoes`
--
ALTER TABLE `backup_configuracoes`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `badges`
--
ALTER TABLE `badges`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `badge_name` (`badge_name`),
  ADD UNIQUE KEY `badge_slug` (`badge_slug`);

--
-- Índices de tabela `bancos`
--
ALTER TABLE `bancos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Índices de tabela `banners_promocionais`
--
ALTER TABLE `banners_promocionais`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_periodo` (`data_inicio`,`data_fim`),
  ADD KEY `idx_posicao` (`posicao`),
  ADD KEY `idx_ativo` (`ativo`),
  ADD KEY `idx_ordem` (`ordem`);

--
-- Índices de tabela `base_conhecimento`
--
ALTER TABLE `base_conhecimento`
  ADD PRIMARY KEY (`id`),
  ADD KEY `autor_id` (`autor_id`);

--
-- Índices de tabela `beneficios`
--
ALTER TABLE `beneficios`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `blockchain_transactions`
--
ALTER TABLE `blockchain_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transaction_hash` (`transaction_hash`),
  ADD KEY `idx_hash` (`transaction_hash`),
  ADD KEY `idx_block` (`block_number`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `blocked_ips`
--
ALTER TABLE `blocked_ips`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ip_address` (`ip_address`),
  ADD KEY `blocked_by` (`blocked_by`),
  ADD KEY `idx_ip_address` (`ip_address`),
  ADD KEY `idx_blocked_until` (`blocked_until`);

--
-- Índices de tabela `cache_entries`
--
ALTER TABLE `cache_entries`
  ADD PRIMARY KEY (`cache_key`),
  ADD KEY `idx_expires` (`expires_at`);

--
-- Índices de tabela `caixa`
--
ALTER TABLE `caixa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_usuario` (`usuario_id`),
  ADD KEY `idx_data_abertura` (`data_abertura`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `caixa_movimentacoes`
--
ALTER TABLE `caixa_movimentacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `forma_pagamento_id` (`forma_pagamento_id`),
  ADD KEY `venda_id` (`venda_id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_caixa` (`caixa_id`),
  ADD KEY `idx_tipo` (`tipo`),
  ADD KEY `idx_data` (`created_at`);

--
-- Índices de tabela `calculos_impostos`
--
ALTER TABLE `calculos_impostos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `venda_id` (`venda_id`),
  ADD KEY `imposto_id` (`imposto_id`);

--
-- Índices de tabela `campanhas_destinatarios`
--
ALTER TABLE `campanhas_destinatarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_campanha_cliente` (`campanha_id`,`cliente_id`),
  ADD KEY `cliente_id` (`cliente_id`);

--
-- Índices de tabela `campanhas_marketing`
--
ALTER TABLE `campanhas_marketing`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tipo` (`tipo`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_data_inicio` (`data_inicio`);

--
-- Índices de tabela `canais_venda`
--
ALTER TABLE `canais_venda`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tipo` (`tipo`),
  ADD KEY `idx_ativo` (`ativo`);

--
-- Índices de tabela `cargos`
--
ALTER TABLE `cargos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `departamento_id` (`departamento_id`);

--
-- Índices de tabela `carrinho_compras`
--
ALTER TABLE `carrinho_compras`
  ADD PRIMARY KEY (`id`),
  ADD KEY `canal_id` (`canal_id`),
  ADD KEY `idx_sessao` (`sessao_id`),
  ADD KEY `idx_cliente` (`cliente_id`);

--
-- Índices de tabela `carrinho_itens`
--
ALTER TABLE `carrinho_itens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_carrinho_produto` (`carrinho_id`,`produto_id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `cartoes_credito`
--
ALTER TABLE `cartoes_credito`
  ADD PRIMARY KEY (`id`),
  ADD KEY `banco_id` (`banco_id`);

--
-- Índices de tabela `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_nome` (`nome`),
  ADD KEY `idx_ativo` (`ativo`);

--
-- Índices de tabela `categorias_financeiras`
--
ALTER TABLE `categorias_financeiras`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `categorias_produtos`
--
ALTER TABLE `categorias_produtos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_nome` (`nome`),
  ADD KEY `idx_pai` (`categoria_pai_id`);

--
-- Índices de tabela `categorias_servicos`
--
ALTER TABLE `categorias_servicos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `centros_custo`
--
ALTER TABLE `centros_custo`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`),
  ADD KEY `centro_pai_id` (`centro_pai_id`);

--
-- Índices de tabela `certificados_digitais`
--
ALTER TABLE `certificados_digitais`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `cest`
--
ALTER TABLE `cest`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`),
  ADD KEY `ncm_id` (`ncm_id`);

--
-- Índices de tabela `cfop`
--
ALTER TABLE `cfop`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Índices de tabela `chamados_suporte`
--
ALTER TABLE `chamados_suporte`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero` (`numero`),
  ADD KEY `cliente_id` (`cliente_id`),
  ADD KEY `usuario_solicitante_id` (`usuario_solicitante_id`),
  ADD KEY `responsavel_id` (`responsavel_id`);

--
-- Índices de tabela `cheques`
--
ALTER TABLE `cheques`
  ADD PRIMARY KEY (`id`),
  ADD KEY `conta_bancaria_id` (`conta_bancaria_id`);

--
-- Índices de tabela `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_nome` (`nome`),
  ADD KEY `idx_email` (`email`);

--
-- Índices de tabela `clientes_segmentos`
--
ALTER TABLE `clientes_segmentos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_cliente_segmento` (`cliente_id`,`segmento_id`),
  ADD KEY `segmento_id` (`segmento_id`);

--
-- Índices de tabela `clientes_territorios`
--
ALTER TABLE `clientes_territorios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_cliente_territorio` (`cliente_id`,`territorio_id`),
  ADD KEY `territorio_id` (`territorio_id`);

--
-- Índices de tabela `comentarios`
--
ALTER TABLE `comentarios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tabela_registro` (`tabela_origem`,`registro_id`),
  ADD KEY `idx_usuario` (`usuario_id`),
  ADD KEY `idx_pai` (`comentario_pai_id`);

--
-- Índices de tabela `comissoes_vendas`
--
ALTER TABLE `comissoes_vendas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_venda` (`venda_id`),
  ADD KEY `idx_usuario` (`usuario_id`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `compliance_rules`
--
ALTER TABLE `compliance_rules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_rule_type` (`rule_type`),
  ADD KEY `idx_active` (`is_active`);

--
-- Índices de tabela `compliance_violations`
--
ALTER TABLE `compliance_violations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rule_id` (`rule_id`),
  ADD KEY `assigned_to` (`assigned_to`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_risk_score` (`risk_score`);

--
-- Índices de tabela `compras`
--
ALTER TABLE `compras`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero_compra` (`numero_compra`),
  ADD KEY `fornecedor_id` (`fornecedor_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `compras_recebimentos`
--
ALTER TABLE `compras_recebimentos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero` (`numero`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_pedido` (`pedido_id`),
  ADD KEY `idx_numero` (`numero`),
  ADD KEY `idx_data` (`data_recebimento`);

--
-- Índices de tabela `compras_recebimentos_itens`
--
ALTER TABLE `compras_recebimentos_itens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_recebimento` (`recebimento_id`),
  ADD KEY `idx_produto` (`produto_id`);

--
-- Índices de tabela `configuracoes`
--
ALTER TABLE `configuracoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `chave` (`chave`),
  ADD KEY `idx_chave` (`chave`),
  ADD KEY `idx_categoria` (`categoria`);

--
-- Índices de tabela `configuracoes_seguranca`
--
ALTER TABLE `configuracoes_seguranca`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `chave` (`chave`);

--
-- Índices de tabela `configuracoes_sistema`
--
ALTER TABLE `configuracoes_sistema`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `chave` (`chave`),
  ADD KEY `idx_categoria` (`categoria`);

--
-- Índices de tabela `configuracoes_usuario`
--
ALTER TABLE `configuracoes_usuario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_usuario_config` (`usuario_id`,`chave`);

--
-- Índices de tabela `contas_bancarias`
--
ALTER TABLE `contas_bancarias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `banco_id` (`banco_id`);

--
-- Índices de tabela `contas_pagar`
--
ALTER TABLE `contas_pagar`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_fornecedor` (`fornecedor_id`),
  ADD KEY `idx_pedido` (`pedido_id`),
  ADD KEY `idx_vencimento` (`data_vencimento`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `contas_receber`
--
ALTER TABLE `contas_receber`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_cliente` (`cliente_id`),
  ADD KEY `idx_venda` (`venda_id`),
  ADD KEY `idx_vencimento` (`data_vencimento`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `contratos_aditivos`
--
ALTER TABLE `contratos_aditivos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_contrato` (`contrato_id`),
  ADD KEY `idx_data` (`data_aditivo`);

--
-- Índices de tabela `contratos_clientes`
--
ALTER TABLE `contratos_clientes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero_contrato` (`numero_contrato`),
  ADD KEY `responsavel_id` (`responsavel_id`),
  ADD KEY `idx_cliente` (`cliente_id`),
  ADD KEY `idx_numero` (`numero_contrato`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `cupons_desconto`
--
ALTER TABLE `cupons_desconto`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`),
  ADD KEY `idx_codigo` (`codigo`),
  ADD KEY `idx_periodo` (`data_inicio`,`data_fim`),
  ADD KEY `idx_ativo` (`ativo`);

--
-- Índices de tabela `cupons_uso`
--
ALTER TABLE `cupons_uso`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cliente_id` (`cliente_id`),
  ADD KEY `idx_cupom` (`cupom_id`),
  ADD KEY `idx_venda` (`venda_id`);

--
-- Índices de tabela `custom_alerts`
--
ALTER TABLE `custom_alerts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_type` (`alert_type`),
  ADD KEY `idx_active` (`is_active`),
  ADD KEY `idx_created_by` (`created_by`);

--
-- Índices de tabela `custom_report_builder`
--
ALTER TABLE `custom_report_builder`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_public` (`user_id`,`is_public`);

--
-- Índices de tabela `darf`
--
ALTER TABLE `darf`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `dashboards`
--
ALTER TABLE `dashboards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_usuario` (`usuario_id`);

--
-- Índices de tabela `departamentos`
--
ALTER TABLE `departamentos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`),
  ADD KEY `responsavel_id` (`responsavel_id`);

--
-- Índices de tabela `despesas_viagem`
--
ALTER TABLE `despesas_viagem`
  ADD PRIMARY KEY (`id`),
  ADD KEY `viagem_id` (`viagem_id`);

--
-- Índices de tabela `documentos_fiscais`
--
ALTER TABLE `documentos_fiscais`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tipo_documento_id` (`tipo_documento_id`),
  ADD KEY `cliente_id` (`cliente_id`),
  ADD KEY `fornecedor_id` (`fornecedor_id`),
  ADD KEY `transportadora_id` (`transportadora_id`);

--
-- Índices de tabela `documentos_projeto`
--
ALTER TABLE `documentos_projeto`
  ADD PRIMARY KEY (`id`),
  ADD KEY `projeto_id` (`projeto_id`),
  ADD KEY `criado_por` (`criado_por`);

--
-- Índices de tabela `emails_enviados`
--
ALTER TABLE `emails_enviados`
  ADD PRIMARY KEY (`id`),
  ADD KEY `template_id` (`template_id`),
  ADD KEY `idx_destinatario` (`destinatario`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_data_envio` (`data_envio`);

--
-- Índices de tabela `email_templates_advanced`
--
ALTER TABLE `email_templates_advanced`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_category` (`category`),
  ADD KEY `idx_active` (`is_active`);

--
-- Índices de tabela `empresa`
--
ALTER TABLE `empresa`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cnpj` (`cnpj`);

--
-- Índices de tabela `equipamentos`
--
ALTER TABLE `equipamentos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `responsavel_id` (`responsavel_id`);

--
-- Índices de tabela `estoque_alertas`
--
ALTER TABLE `estoque_alertas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_produto` (`produto_id`),
  ADD KEY `idx_tipo` (`tipo`),
  ADD KEY `idx_lido` (`lido`),
  ADD KEY `idx_data` (`data_alerta`);

--
-- Índices de tabela `estoque_localizacoes`
--
ALTER TABLE `estoque_localizacoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`),
  ADD KEY `localizacao_pai_id` (`localizacao_pai_id`),
  ADD KEY `idx_nome` (`nome`),
  ADD KEY `idx_tipo` (`tipo`);

--
-- Índices de tabela `estoque_movimentacoes`
--
ALTER TABLE `estoque_movimentacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `localizacao_origem_id` (`localizacao_origem_id`),
  ADD KEY `localizacao_destino_id` (`localizacao_destino_id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_produto` (`produto_id`),
  ADD KEY `idx_tipo` (`tipo`),
  ADD KEY `idx_data` (`created_at`);

--
-- Índices de tabela `estoque_por_localizacao`
--
ALTER TABLE `estoque_por_localizacao`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_produto_localizacao` (`produto_id`,`localizacao_id`),
  ADD KEY `localizacao_id` (`localizacao_id`);

--
-- Índices de tabela `estoque_reservas`
--
ALTER TABLE `estoque_reservas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_produto` (`produto_id`),
  ADD KEY `idx_expiracao` (`data_expiracao`),
  ADD KEY `idx_ativo` (`ativo`);

--
-- Índices de tabela `eventos_analytics`
--
ALTER TABLE `eventos_analytics`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `cliente_id` (`cliente_id`);

--
-- Índices de tabela `execucoes_automacao`
--
ALTER TABLE `execucoes_automacao`
  ADD PRIMARY KEY (`id`),
  ADD KEY `automacao_id` (`automacao_id`),
  ADD KEY `cliente_id` (`cliente_id`);

--
-- Índices de tabela `external_api_logs`
--
ALTER TABLE `external_api_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_api_endpoint` (`api_name`,`endpoint`),
  ADD KEY `idx_response_code` (`response_code`);

--
-- Índices de tabela `failed_queue_jobs`
--
ALTER TABLE `failed_queue_jobs`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `faq`
--
ALTER TABLE `faq`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `fases_projeto`
--
ALTER TABLE `fases_projeto`
  ADD PRIMARY KEY (`id`),
  ADD KEY `projeto_id` (`projeto_id`);

--
-- Índices de tabela `faturas_cartao`
--
ALTER TABLE `faturas_cartao`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cartao_id` (`cartao_id`);

--
-- Índices de tabela `favoritos_usuario`
--
ALTER TABLE `favoritos_usuario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_usuario_favorito` (`usuario_id`,`tabela_origem`,`registro_id`),
  ADD KEY `idx_usuario` (`usuario_id`);

--
-- Índices de tabela `ferias_funcionarios`
--
ALTER TABLE `ferias_funcionarios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `funcionario_id` (`funcionario_id`);

--
-- Índices de tabela `fluxo_caixa`
--
ALTER TABLE `fluxo_caixa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `conta_receber_id` (`conta_receber_id`),
  ADD KEY `conta_pagar_id` (`conta_pagar_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `folha_pagamento`
--
ALTER TABLE `folha_pagamento`
  ADD PRIMARY KEY (`id`),
  ADD KEY `funcionario_id` (`funcionario_id`);

--
-- Índices de tabela `formas_pagamento`
--
ALTER TABLE `formas_pagamento`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`),
  ADD KEY `idx_tipo` (`tipo`);

--
-- Índices de tabela `formularios_contato`
--
ALTER TABLE `formularios_contato`
  ADD PRIMARY KEY (`id`),
  ADD KEY `landing_page_id` (`landing_page_id`);

--
-- Índices de tabela `fornecedores`
--
ALTER TABLE `fornecedores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cnpj` (`cnpj`),
  ADD UNIQUE KEY `cpf` (`cpf`),
  ADD KEY `idx_cnpj` (`cnpj`),
  ADD KEY `idx_nome` (`nome`),
  ADD KEY `idx_ativo` (`ativo`);

--
-- Índices de tabela `fraud_detection_config`
--
ALTER TABLE `fraud_detection_config`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`);

--
-- Índices de tabela `fraud_events`
--
ALTER TABLE `fraud_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `investigated_by` (`investigated_by`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_event_type` (`event_type`),
  ADD KEY `idx_severity` (`severity`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `idx_fraud_events_composite` (`user_id`,`event_type`,`created_at`);

--
-- Índices de tabela `funcionarios`
--
ALTER TABLE `funcionarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cpf` (`cpf`),
  ADD KEY `departamento_id` (`departamento_id`);

--
-- Índices de tabela `funcionario_beneficios`
--
ALTER TABLE `funcionario_beneficios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `funcionario_id` (`funcionario_id`),
  ADD KEY `beneficio_id` (`beneficio_id`);

--
-- Índices de tabela `funcionario_treinamentos`
--
ALTER TABLE `funcionario_treinamentos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `funcionario_id` (`funcionario_id`),
  ADD KEY `treinamento_id` (`treinamento_id`);

--
-- Índices de tabela `funil_vendas`
--
ALTER TABLE `funil_vendas`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `gamification_user_profiles`
--
ALTER TABLE `gamification_user_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_profile` (`user_id`),
  ADD KEY `idx_total_points` (`total_points`),
  ADD KEY `idx_current_level` (`current_level`),
  ADD KEY `idx_rank_position` (`rank_position`),
  ADD KEY `idx_last_activity` (`last_activity_date`);

--
-- Índices de tabela `gps`
--
ALTER TABLE `gps`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `grupos_usuarios`
--
ALTER TABLE `grupos_usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Índices de tabela `historico_alteracoes`
--
ALTER TABLE `historico_alteracoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tabela_registro` (`tabela_origem`,`registro_id`),
  ADD KEY `idx_usuario` (`usuario_id`),
  ADD KEY `idx_data` (`created_at`);

--
-- Índices de tabela `historico_senhas`
--
ALTER TABLE `historico_senhas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_usuario` (`usuario_id`);

--
-- Índices de tabela `impostos`
--
ALTER TABLE `impostos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `integracoes_externas`
--
ALTER TABLE `integracoes_externas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tipo` (`tipo`),
  ADD KEY `idx_ativo` (`ativo`);

--
-- Índices de tabela `interacoes_chamado`
--
ALTER TABLE `interacoes_chamado`
  ADD PRIMARY KEY (`id`),
  ADD KEY `chamado_id` (`chamado_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `inventarios`
--
ALTER TABLE `inventarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero` (`numero`),
  ADD KEY `responsavel_id` (`responsavel_id`),
  ADD KEY `idx_numero` (`numero`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_data` (`data_inicio`);

--
-- Índices de tabela `inventarios_itens`
--
ALTER TABLE `inventarios_itens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_inventario_produto` (`inventario_id`,`produto_id`),
  ADD KEY `produto_id` (`produto_id`),
  ADD KEY `contado_por` (`contado_por`);

--
-- Índices de tabela `inventory_categories`
--
ALTER TABLE `inventory_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_parent` (`parent_id`),
  ADD KEY `idx_active` (`is_active`);

--
-- Índices de tabela `iot_devices`
--
ALTER TABLE `iot_devices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `device_id` (`device_id`),
  ADD KEY `idx_device_id` (`device_id`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `ip_blacklist`
--
ALTER TABLE `ip_blacklist`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_ip` (`ip_address`),
  ADD KEY `idx_blocked_until` (`blocked_until`);

--
-- Índices de tabela `ip_whitelist`
--
ALTER TABLE `ip_whitelist`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_ip` (`ip_address`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_active` (`is_active`);

--
-- Índices de tabela `itens_compra`
--
ALTER TABLE `itens_compra`
  ADD PRIMARY KEY (`id`),
  ADD KEY `compra_id` (`compra_id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `itens_documento_fiscal`
--
ALTER TABLE `itens_documento_fiscal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `documento_fiscal_id` (`documento_fiscal_id`),
  ADD KEY `produto_id` (`produto_id`),
  ADD KEY `cfop_id` (`cfop_id`),
  ADD KEY `ncm_id` (`ncm_id`),
  ADD KEY `cest_id` (`cest_id`);

--
-- Índices de tabela `itens_inventario`
--
ALTER TABLE `itens_inventario`
  ADD PRIMARY KEY (`id`),
  ADD KEY `inventario_id` (`inventario_id`),
  ADD KEY `produto_id` (`produto_id`),
  ADD KEY `usuario_contagem_id` (`usuario_contagem_id`);

--
-- Índices de tabela `itens_orcamento`
--
ALTER TABLE `itens_orcamento`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orcamento_id` (`orcamento_id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `itens_transferencia`
--
ALTER TABLE `itens_transferencia`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transferencia_id` (`transferencia_id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `itens_venda`
--
ALTER TABLE `itens_venda`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_venda` (`venda_id`),
  ADD KEY `idx_produto` (`produto_id`);

--
-- Índices de tabela `lancamentos_cartao`
--
ALTER TABLE `lancamentos_cartao`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cartao_id` (`cartao_id`);

--
-- Índices de tabela `lancamentos_contabeis`
--
ALTER TABLE `lancamentos_contabeis`
  ADD PRIMARY KEY (`id`),
  ADD KEY `conta_debito_id` (`conta_debito_id`),
  ADD KEY `conta_credito_id` (`conta_credito_id`),
  ADD KEY `centro_custo_id` (`centro_custo_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `landing_pages`
--
ALTER TABLE `landing_pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `url_slug` (`url_slug`);

--
-- Índices de tabela `leaderboards`
--
ALTER TABLE `leaderboards`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `leaderboard_entries`
--
ALTER TABLE `leaderboard_entries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_leaderboard_user_period` (`leaderboard_id`,`user_id`,`period_start`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `idx_leaderboard_ranking` (`leaderboard_id`,`period_start`,`position`);

--
-- Índices de tabela `leads`
--
ALTER TABLE `leads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_origem` (`origem`),
  ADD KEY `idx_responsavel` (`responsavel_id`);

--
-- Índices de tabela `leads_interacoes`
--
ALTER TABLE `leads_interacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_lead` (`lead_id`),
  ADD KEY `idx_tipo` (`tipo`),
  ADD KEY `idx_data` (`data_interacao`);

--
-- Índices de tabela `lembretes`
--
ALTER TABLE `lembretes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_usuario` (`usuario_id`),
  ADD KEY `idx_data_lembrete` (`data_lembrete`),
  ADD KEY `idx_ativo` (`ativo`);

--
-- Índices de tabela `licencas_software`
--
ALTER TABLE `licencas_software`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `lista_desejos`
--
ALTER TABLE `lista_desejos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_cliente_produto` (`cliente_id`,`produto_id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `logs_acesso`
--
ALTER TABLE `logs_acesso`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_usuario` (`usuario_id`),
  ADD KEY `idx_acao` (`acao`),
  ADD KEY `idx_tabela` (`tabela_afetada`),
  ADD KEY `idx_data` (`created_at`);

--
-- Índices de tabela `logs_integracao`
--
ALTER TABLE `logs_integracao`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_integracao` (`integracao_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_data` (`created_at`);

--
-- Índices de tabela `logs_sistema`
--
ALTER TABLE `logs_sistema`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_nivel` (`nivel`),
  ADD KEY `idx_data` (`created_at`),
  ADD KEY `idx_usuario` (`usuario_id`);

--
-- Índices de tabela `manutencoes_equipamentos`
--
ALTER TABLE `manutencoes_equipamentos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `equipamento_id` (`equipamento_id`),
  ADD KEY `responsavel_id` (`responsavel_id`);

--
-- Índices de tabela `manutencoes_sistema`
--
ALTER TABLE `manutencoes_sistema`
  ADD PRIMARY KEY (`id`),
  ADD KEY `responsavel_id` (`responsavel_id`);

--
-- Índices de tabela `marcas`
--
ALTER TABLE `marcas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`),
  ADD KEY `idx_nome` (`nome`);

--
-- Índices de tabela `marcos_projeto`
--
ALTER TABLE `marcos_projeto`
  ADD PRIMARY KEY (`id`),
  ADD KEY `projeto_id` (`projeto_id`);

--
-- Índices de tabela `metas_analytics`
--
ALTER TABLE `metas_analytics`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `metas_vendas`
--
ALTER TABLE `metas_vendas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `produto_id` (`produto_id`),
  ADD KEY `categoria_id` (`categoria_id`),
  ADD KEY `idx_usuario` (`usuario_id`),
  ADD KEY `idx_periodo_data` (`periodo`,`data_inicio`,`data_fim`);

--
-- Índices de tabela `metricas_performance`
--
ALTER TABLE `metricas_performance`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_data` (`data_referencia`);

--
-- Índices de tabela `missions`
--
ALTER TABLE `missions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `badge_reward_id` (`badge_reward_id`),
  ADD KEY `idx_missions_active` (`is_active`,`mission_type`,`start_date`,`end_date`),
  ADD KEY `idx_missions_type_active` (`mission_type`,`is_active`);

--
-- Índices de tabela `ml_models`
--
ALTER TABLE `ml_models`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_model_type` (`model_type`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `ml_predictions`
--
ALTER TABLE `ml_predictions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_model_confidence` (`model_id`,`confidence_level`);

--
-- Índices de tabela `monitoramento_sistema`
--
ALTER TABLE `monitoramento_sistema`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `monitoring_config`
--
ALTER TABLE `monitoring_config`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `config_key` (`config_key`),
  ADD KEY `idx_config_key` (`config_key`),
  ADD KEY `idx_is_active` (`is_active`);

--
-- Índices de tabela `movimentacao_estoque`
--
ALTER TABLE `movimentacao_estoque`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_produto` (`produto_id`),
  ADD KEY `idx_tipo` (`tipo`),
  ADD KEY `idx_data` (`data_movimentacao`),
  ADD KEY `idx_referencia` (`referencia_tipo`,`referencia_id`);

--
-- Índices de tabela `movimentacoes_bancarias`
--
ALTER TABLE `movimentacoes_bancarias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `conta_bancaria_id` (`conta_bancaria_id`);

--
-- Índices de tabela `movimentacoes_financeiras`
--
ALTER TABLE `movimentacoes_financeiras`
  ADD PRIMARY KEY (`id`),
  ADD KEY `forma_pagamento_id` (`forma_pagamento_id`),
  ADD KEY `conta_receber_id` (`conta_receber_id`),
  ADD KEY `conta_pagar_id` (`conta_pagar_id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_tipo` (`tipo`),
  ADD KEY `idx_data` (`data_movimentacao`),
  ADD KEY `idx_categoria` (`categoria`);

--
-- Índices de tabela `ncm`
--
ALTER TABLE `ncm`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Índices de tabela `newsletters`
--
ALTER TABLE `newsletters`
  ADD PRIMARY KEY (`id`),
  ADD KEY `template_id` (`template_id`);

--
-- Índices de tabela `newsletter_destinatarios`
--
ALTER TABLE `newsletter_destinatarios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `newsletter_id` (`newsletter_id`),
  ADD KEY `cliente_id` (`cliente_id`);

--
-- Índices de tabela `notificacoes`
--
ALTER TABLE `notificacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_usuario` (`usuario_id`),
  ADD KEY `idx_lida` (`lida`),
  ADD KEY `idx_tipo` (`tipo`);

--
-- Índices de tabela `ocorrencias_funcionarios`
--
ALTER TABLE `ocorrencias_funcionarios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `funcionario_id` (`funcionario_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `oportunidades_historico`
--
ALTER TABLE `oportunidades_historico`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_oportunidade` (`oportunidade_id`),
  ADD KEY `idx_data` (`created_at`);

--
-- Índices de tabela `oportunidades_venda`
--
ALTER TABLE `oportunidades_venda`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lead_id` (`lead_id`),
  ADD KEY `funil_id` (`funil_id`),
  ADD KEY `idx_cliente` (`cliente_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_responsavel` (`responsavel_id`);

--
-- Índices de tabela `orcamentos`
--
ALTER TABLE `orcamentos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero` (`numero`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_numero` (`numero`),
  ADD KEY `idx_cliente` (`cliente_id`),
  ADD KEY `idx_data` (`data_orcamento`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `orcamentos_itens`
--
ALTER TABLE `orcamentos_itens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_orcamento` (`orcamento_id`),
  ADD KEY `idx_produto` (`produto_id`);

--
-- Índices de tabela `ordens_servico`
--
ALTER TABLE `ordens_servico`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero` (`numero`),
  ADD KEY `servico_id` (`servico_id`),
  ADD KEY `responsavel_id` (`responsavel_id`),
  ADD KEY `idx_numero` (`numero`),
  ADD KEY `idx_cliente` (`cliente_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_data_abertura` (`data_abertura`);

--
-- Índices de tabela `parametros_fiscais`
--
ALTER TABLE `parametros_fiscais`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `participantes_teste_ab`
--
ALTER TABLE `participantes_teste_ab`
  ADD PRIMARY KEY (`id`),
  ADD KEY `teste_id` (`teste_id`),
  ADD KEY `cliente_id` (`cliente_id`);

--
-- Índices de tabela `payment_gateways`
--
ALTER TABLE `payment_gateways`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_provider` (`provider`),
  ADD KEY `idx_active` (`is_active`);

--
-- Índices de tabela `payment_transactions`
--
ALTER TABLE `payment_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transaction_id` (`transaction_id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `idx_transaction_id` (`transaction_id`),
  ADD KEY `idx_gateway` (`gateway_id`),
  ADD KEY `idx_order` (`order_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Índices de tabela `pedidos_compra`
--
ALTER TABLE `pedidos_compra`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero` (`numero`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_numero` (`numero`),
  ADD KEY `idx_fornecedor` (`fornecedor_id`),
  ADD KEY `idx_data` (`data_pedido`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `pedidos_compra_itens`
--
ALTER TABLE `pedidos_compra_itens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_pedido` (`pedido_id`),
  ADD KEY `idx_produto` (`produto_id`);

--
-- Índices de tabela `perfil_permissoes`
--
ALTER TABLE `perfil_permissoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_perfil_permissao` (`perfil_id`,`permissao_id`),
  ADD KEY `permissao_id` (`permissao_id`);

--
-- Índices de tabela `perfis_usuario`
--
ALTER TABLE `perfis_usuario`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_nivel` (`nivel_acesso`);

--
-- Índices de tabela `perguntas_pesquisa`
--
ALTER TABLE `perguntas_pesquisa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pesquisa_id` (`pesquisa_id`);

--
-- Índices de tabela `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permission_name` (`permission_name`),
  ADD KEY `idx_module` (`module`),
  ADD KEY `idx_permission_name` (`permission_name`);

--
-- Índices de tabela `permissoes`
--
ALTER TABLE `permissoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`),
  ADD KEY `idx_modulo` (`modulo`);

--
-- Índices de tabela `pesquisas_satisfacao`
--
ALTER TABLE `pesquisas_satisfacao`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `plano_contas`
--
ALTER TABLE `plano_contas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`),
  ADD KEY `conta_pai_id` (`conta_pai_id`);

--
-- Índices de tabela `points_history`
--
ALTER TABLE `points_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_user_points_history` (`user_id`,`created_at`),
  ADD KEY `idx_reference` (`reference_type`,`reference_id`),
  ADD KEY `idx_points_history_action` (`action_type`,`created_at`);

--
-- Índices de tabela `ponto_eletronico`
--
ALTER TABLE `ponto_eletronico`
  ADD PRIMARY KEY (`id`),
  ADD KEY `funcionario_id` (`funcionario_id`);

--
-- Índices de tabela `predictive_analytics`
--
ALTER TABLE `predictive_analytics`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_model` (`model_name`),
  ADD KEY `idx_confidence` (`confidence_score`);

--
-- Índices de tabela `preferencias_usuario`
--
ALTER TABLE `preferencias_usuario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_usuario_preferencia` (`usuario_id`);

--
-- Índices de tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categoria_id` (`categoria_id`),
  ADD KEY `marca_id` (`marca_id`),
  ADD KEY `unidade_id` (`unidade_id`),
  ADD KEY `idx_nome` (`nome`),
  ADD KEY `idx_codigo_barras` (`codigo_barras`),
  ADD KEY `idx_codigo_interno` (`codigo_interno`),
  ADD KEY `idx_ativo` (`ativo`);

--
-- Índices de tabela `produtos_atributos`
--
ALTER TABLE `produtos_atributos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Índices de tabela `produtos_atributos_valores`
--
ALTER TABLE `produtos_atributos_valores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_produto_atributo` (`produto_id`,`atributo_id`),
  ADD KEY `atributo_id` (`atributo_id`);

--
-- Índices de tabela `produtos_avaliacoes`
--
ALTER TABLE `produtos_avaliacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `venda_id` (`venda_id`),
  ADD KEY `idx_produto` (`produto_id`),
  ADD KEY `idx_cliente` (`cliente_id`),
  ADD KEY `idx_nota` (`nota`),
  ADD KEY `idx_aprovado` (`aprovado`);

--
-- Índices de tabela `produtos_canais`
--
ALTER TABLE `produtos_canais`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_produto_canal` (`produto_id`,`canal_id`),
  ADD KEY `canal_id` (`canal_id`);

--
-- Índices de tabela `produtos_codigos_barras`
--
ALTER TABLE `produtos_codigos_barras`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`),
  ADD KEY `idx_produto` (`produto_id`),
  ADD KEY `idx_codigo` (`codigo`);

--
-- Índices de tabela `produtos_comparacao`
--
ALTER TABLE `produtos_comparacao`
  ADD PRIMARY KEY (`id`),
  ADD KEY `produto_id` (`produto_id`),
  ADD KEY `idx_sessao` (`sessao_id`),
  ADD KEY `idx_cliente` (`cliente_id`);

--
-- Índices de tabela `produtos_detalhes`
--
ALTER TABLE `produtos_detalhes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_produto` (`produto_id`),
  ADD KEY `marca_id` (`marca_id`);

--
-- Índices de tabela `produtos_historico_precos`
--
ALTER TABLE `produtos_historico_precos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_produto` (`produto_id`),
  ADD KEY `idx_data` (`created_at`);

--
-- Índices de tabela `produtos_imagens`
--
ALTER TABLE `produtos_imagens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_produto` (`produto_id`),
  ADD KEY `idx_principal` (`principal`),
  ADD KEY `idx_ordem` (`ordem`);

--
-- Índices de tabela `produtos_kits`
--
ALTER TABLE `produtos_kits`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_kit_item` (`produto_kit_id`,`produto_item_id`),
  ADD KEY `produto_item_id` (`produto_item_id`);

--
-- Índices de tabela `produtos_lotes`
--
ALTER TABLE `produtos_lotes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_produto` (`produto_id`),
  ADD KEY `idx_lote` (`numero_lote`),
  ADD KEY `idx_vencimento` (`data_vencimento`);

--
-- Índices de tabela `produtos_precos_tabelas`
--
ALTER TABLE `produtos_precos_tabelas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_produto_tabela` (`produto_id`,`tabela_id`),
  ADD KEY `tabela_id` (`tabela_id`);

--
-- Índices de tabela `produtos_promocoes`
--
ALTER TABLE `produtos_promocoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_periodo` (`data_inicio`,`data_fim`),
  ADD KEY `idx_ativo` (`ativo`);

--
-- Índices de tabela `produtos_promocoes_itens`
--
ALTER TABLE `produtos_promocoes_itens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_promocao_produto` (`promocao_id`,`produto_id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `produtos_relacionados`
--
ALTER TABLE `produtos_relacionados`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_produto_relacionado` (`produto_id`,`produto_relacionado_id`),
  ADD KEY `produto_relacionado_id` (`produto_relacionado_id`);

--
-- Índices de tabela `produtos_variacoes`
--
ALTER TABLE `produtos_variacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_produto_pai` (`produto_pai_id`),
  ADD KEY `idx_codigo_interno` (`codigo_interno`),
  ADD KEY `idx_codigo_barras` (`codigo_barras`);

--
-- Índices de tabela `projetos`
--
ALTER TABLE `projetos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cliente_id` (`cliente_id`),
  ADD KEY `responsavel_id` (`responsavel_id`);

--
-- Índices de tabela `queue_jobs`
--
ALTER TABLE `queue_jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_queue_reserved` (`queue`,`reserved_at`);

--
-- Índices de tabela `recursos_projeto`
--
ALTER TABLE `recursos_projeto`
  ADD PRIMARY KEY (`id`),
  ADD KEY `projeto_id` (`projeto_id`);

--
-- Índices de tabela `regimes_tributarios`
--
ALTER TABLE `regimes_tributarios`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `relatorios_analytics`
--
ALTER TABLE `relatorios_analytics`
  ADD PRIMARY KEY (`id`),
  ADD KEY `gerado_por` (`gerado_por`);

--
-- Índices de tabela `relatorios_salvos`
--
ALTER TABLE `relatorios_salvos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tipo` (`tipo`),
  ADD KEY `idx_usuario` (`usuario_id`);

--
-- Índices de tabela `report_schedules`
--
ALTER TABLE `report_schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `report_id` (`report_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `idx_next_run` (`next_run`),
  ADD KEY `idx_active` (`is_active`);

--
-- Índices de tabela `request_logs`
--
ALTER TABLE `request_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ip_address` (`ip_address`),
  ADD KEY `idx_response_code` (`response_code`),
  ADD KEY `idx_timestamp` (`timestamp`),
  ADD KEY `idx_user_id` (`user_id`);

--
-- Índices de tabela `respostas_pesquisa`
--
ALTER TABLE `respostas_pesquisa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pesquisa_id` (`pesquisa_id`),
  ADD KEY `pergunta_id` (`pergunta_id`),
  ADD KEY `cliente_id` (`cliente_id`);

--
-- Índices de tabela `rewards`
--
ALTER TABLE `rewards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_rewards_active` (`is_active`,`points_cost`),
  ADD KEY `idx_rewards_cost` (`points_cost`,`is_active`);

--
-- Índices de tabela `reward_redemptions`
--
ALTER TABLE `reward_redemptions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `redemption_code` (`redemption_code`),
  ADD KEY `reward_id` (`reward_id`),
  ADD KEY `processed_by` (`processed_by`),
  ADD KEY `idx_redemptions_user` (`user_id`,`redeemed_at`),
  ADD KEY `idx_redemptions_status` (`status`,`redeemed_at`);

--
-- Índices de tabela `riscos_projeto`
--
ALTER TABLE `riscos_projeto`
  ADD PRIMARY KEY (`id`),
  ADD KEY `projeto_id` (`projeto_id`),
  ADD KEY `responsavel_id` (`responsavel_id`);

--
-- Índices de tabela `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `role_name` (`role_name`),
  ADD KEY `idx_role_name` (`role_name`);

--
-- Índices de tabela `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_role_permission` (`role_id`,`permission_id`),
  ADD KEY `granted_by` (`granted_by`),
  ADD KEY `idx_role` (`role_id`),
  ADD KEY `idx_permission` (`permission_id`);

--
-- Índices de tabela `security_alerts`
--
ALTER TABLE `security_alerts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `fraud_event_id` (`fraud_event_id`),
  ADD KEY `assigned_to` (`assigned_to`),
  ADD KEY `idx_alert_type` (`alert_type`),
  ADD KEY `idx_severity` (`severity`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Índices de tabela `security_incidents`
--
ALTER TABLE `security_incidents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `affected_user_id` (`affected_user_id`),
  ADD KEY `idx_severity` (`severity`),
  ADD KEY `idx_resolved` (`resolved`);

--
-- Índices de tabela `security_logs`
--
ALTER TABLE `security_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_log_type` (`log_type`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_severity` (`severity`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `idx_ip_address` (`ip_address`),
  ADD KEY `idx_security_logs_composite` (`log_type`,`severity`,`created_at`);

--
-- Índices de tabela `security_settings`
--
ALTER TABLE `security_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`),
  ADD KEY `updated_by` (`updated_by`);

--
-- Índices de tabela `segmentos_clientes`
--
ALTER TABLE `segmentos_clientes`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `seguranca_logs`
--
ALTER TABLE `seguranca_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `sensor_readings`
--
ALTER TABLE `sensor_readings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_device_sensor` (`device_id`,`sensor_type`),
  ADD KEY `idx_timestamp` (`timestamp`);

--
-- Índices de tabela `servicos`
--
ALTER TABLE `servicos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_nome` (`nome`),
  ADD KEY `idx_categoria` (`categoria_servico_id`);

--
-- Índices de tabela `sessoes_ativas`
--
ALTER TABLE `sessoes_ativas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `sessoes_usuario`
--
ALTER TABLE `sessoes_usuario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_token` (`token`),
  ADD KEY `idx_expires` (`expires_at`);

--
-- Índices de tabela `sms_campaigns`
--
ALTER TABLE `sms_campaigns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_scheduled` (`scheduled_at`);

--
-- Índices de tabela `sped_contabil`
--
ALTER TABLE `sped_contabil`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `sped_fiscal`
--
ALTER TABLE `sped_fiscal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_name` (`name`),
  ADD KEY `idx_cnpj` (`cnpj`),
  ADD KEY `idx_active` (`is_active`);

--
-- Índices de tabela `suspicious_login_attempts`
--
ALTER TABLE `suspicious_login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fraud_event_id` (`fraud_event_id`),
  ADD KEY `idx_ip_address` (`ip_address`),
  ADD KEY `idx_username` (`username`),
  ADD KEY `idx_attempt_time` (`attempt_time`),
  ADD KEY `idx_suspicious_login_composite` (`ip_address`,`attempt_time`);

--
-- Índices de tabela `suspicious_sessions`
--
ALTER TABLE `suspicious_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_session_id` (`session_id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_risk_score` (`risk_score`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `system_alerts`
--
ALTER TABLE `system_alerts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_alert_type` (`alert_type`),
  ADD KEY `idx_alert_level` (`alert_level`),
  ADD KEY `idx_is_resolved` (`is_resolved`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Índices de tabela `system_health`
--
ALTER TABLE `system_health`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_metric` (`metric_name`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `system_metrics`
--
ALTER TABLE `system_metrics`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_timestamp` (`timestamp`),
  ADD KEY `idx_metric_type` (`metric_type`),
  ADD KEY `idx_metric_name` (`metric_name`);

--
-- Índices de tabela `tabelas_precos`
--
ALTER TABLE `tabelas_precos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Índices de tabela `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Índices de tabela `tags_registros`
--
ALTER TABLE `tags_registros`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_tag_registro` (`tag_id`,`tabela_origem`,`registro_id`),
  ADD KEY `idx_tabela_registro` (`tabela_origem`,`registro_id`);

--
-- Índices de tabela `tarefas`
--
ALTER TABLE `tarefas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cliente_id` (`cliente_id`),
  ADD KEY `lead_id` (`lead_id`),
  ADD KEY `oportunidade_id` (`oportunidade_id`),
  ADD KEY `idx_responsavel` (`responsavel_id`),
  ADD KEY `idx_vencimento` (`data_vencimento`),
  ADD KEY `idx_concluida` (`concluida`),
  ADD KEY `idx_tipo` (`tipo`);

--
-- Índices de tabela `tarefas_projeto`
--
ALTER TABLE `tarefas_projeto`
  ADD PRIMARY KEY (`id`),
  ADD KEY `projeto_id` (`projeto_id`),
  ADD KEY `fase_id` (`fase_id`),
  ADD KEY `responsavel_id` (`responsavel_id`);

--
-- Índices de tabela `templates_email`
--
ALTER TABLE `templates_email`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `tentativas_acesso`
--
ALTER TABLE `tentativas_acesso`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `tentativas_login`
--
ALTER TABLE `tentativas_login`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_ip` (`ip_address`),
  ADD KEY `idx_data` (`created_at`);

--
-- Índices de tabela `territorios_vendas`
--
ALTER TABLE `territorios_vendas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_responsavel` (`responsavel_id`);

--
-- Índices de tabela `testes_ab`
--
ALTER TABLE `testes_ab`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `timesheet`
--
ALTER TABLE `timesheet`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `projeto_id` (`projeto_id`),
  ADD KEY `tarefa_id` (`tarefa_id`),
  ADD KEY `aprovado_por` (`aprovado_por`);

--
-- Índices de tabela `tipos_documento`
--
ALTER TABLE `tipos_documento`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `tokens_recuperacao`
--
ALTER TABLE `tokens_recuperacao`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_token` (`token`),
  ADD KEY `idx_expires` (`expires_at`);

--
-- Índices de tabela `transferencias_estoque`
--
ALTER TABLE `transferencias_estoque`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero_transferencia` (`numero_transferencia`),
  ADD KEY `usuario_origem_id` (`usuario_origem_id`),
  ADD KEY `usuario_destino_id` (`usuario_destino_id`);

--
-- Índices de tabela `transportadoras`
--
ALTER TABLE `transportadoras`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cnpj` (`cnpj`);

--
-- Índices de tabela `treinamentos`
--
ALTER TABLE `treinamentos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `trusted_ips`
--
ALTER TABLE `trusted_ips`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ip_address` (`ip_address`),
  ADD KEY `added_by` (`added_by`),
  ADD KEY `idx_ip_address` (`ip_address`),
  ADD KEY `idx_is_active` (`is_active`);

--
-- Índices de tabela `unidades_medida`
--
ALTER TABLE `unidades_medida`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`),
  ADD UNIQUE KEY `sigla` (`sigla`),
  ADD KEY `idx_sigla` (`sigla`);

--
-- Índices de tabela `user_badges`
--
ALTER TABLE `user_badges`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_badge` (`user_id`,`badge_id`),
  ADD KEY `badge_id` (`badge_id`),
  ADD KEY `idx_user_badges` (`user_id`,`earned_at`),
  ADD KEY `idx_user_badges_visible` (`is_visible`,`earned_at`);

--
-- Índices de tabela `user_behavior_analysis`
--
ALTER TABLE `user_behavior_analysis`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_behavior_type` (`behavior_type`),
  ADD KEY `idx_is_anomaly` (`is_anomaly`),
  ADD KEY `idx_analysis_date` (`analysis_date`),
  ADD KEY `idx_behavior_analysis_composite` (`user_id`,`behavior_type`,`is_anomaly`);

--
-- Índices de tabela `user_behavior_analytics`
--
ALTER TABLE `user_behavior_analytics`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_session` (`user_id`,`session_id`),
  ADD KEY `idx_timestamp` (`timestamp`);

--
-- Índices de tabela `user_levels`
--
ALTER TABLE `user_levels`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `level_name` (`level_name`),
  ADD UNIQUE KEY `level_number` (`level_number`);

--
-- Índices de tabela `user_mission_progress`
--
ALTER TABLE `user_mission_progress`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_mission` (`user_id`,`mission_id`),
  ADD KEY `mission_id` (`mission_id`),
  ADD KEY `idx_user_missions` (`user_id`,`is_completed`);

--
-- Índices de tabela `user_points`
--
ALTER TABLE `user_points`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_points` (`user_id`),
  ADD KEY `idx_user_points_level` (`current_level_id`,`total_points`);

--
-- Índices de tabela `user_roles`
--
ALTER TABLE `user_roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_role` (`user_id`,`role_id`),
  ADD KEY `assigned_by` (`assigned_by`),
  ADD KEY `idx_user` (`user_id`),
  ADD KEY `idx_role` (`role_id`),
  ADD KEY `idx_active` (`is_active`);

--
-- Índices de tabela `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_session_id` (`session_id`),
  ADD KEY `idx_is_active` (`is_active`),
  ADD KEY `idx_last_activity` (`last_activity`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_email` (`email`);

--
-- Índices de tabela `usuario_departamentos`
--
ALTER TABLE `usuario_departamentos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_usuario_departamento` (`usuario_id`,`departamento_id`),
  ADD KEY `departamento_id` (`departamento_id`);

--
-- Índices de tabela `usuario_grupos`
--
ALTER TABLE `usuario_grupos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_usuario_grupo` (`usuario_id`,`grupo_id`),
  ADD KEY `grupo_id` (`grupo_id`);

--
-- Índices de tabela `usuario_perfis`
--
ALTER TABLE `usuario_perfis`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_usuario_perfil` (`usuario_id`,`perfil_id`),
  ADD KEY `idx_usuario` (`usuario_id`),
  ADD KEY `idx_perfil` (`perfil_id`);

--
-- Índices de tabela `veiculos`
--
ALTER TABLE `veiculos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `placa` (`placa`),
  ADD KEY `responsavel_id` (`responsavel_id`);

--
-- Índices de tabela `vendas`
--
ALTER TABLE `vendas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero` (`numero`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_numero` (`numero`),
  ADD KEY `idx_cliente` (`cliente_id`),
  ADD KEY `idx_data` (`data_venda`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `vendas_detalhes`
--
ALTER TABLE `vendas_detalhes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_venda` (`venda_id`);

--
-- Índices de tabela `vendas_devolucoes`
--
ALTER TABLE `vendas_devolucoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero` (`numero`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_venda` (`venda_id`),
  ADD KEY `idx_numero` (`numero`),
  ADD KEY `idx_data` (`data_devolucao`);

--
-- Índices de tabela `vendas_devolucoes_itens`
--
ALTER TABLE `vendas_devolucoes_itens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_devolucao` (`devolucao_id`),
  ADD KEY `idx_produto` (`produto_id`);

--
-- Índices de tabela `vendas_itens`
--
ALTER TABLE `vendas_itens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_venda` (`venda_id`),
  ADD KEY `idx_produto` (`produto_id`);

--
-- Índices de tabela `vendas_pagamentos`
--
ALTER TABLE `vendas_pagamentos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_venda` (`venda_id`),
  ADD KEY `idx_forma_pagamento` (`forma_pagamento_id`);

--
-- Índices de tabela `vendas_parcelas`
--
ALTER TABLE `vendas_parcelas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_venda` (`venda_id`),
  ADD KEY `idx_vencimento` (`data_vencimento`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `vendas_status`
--
ALTER TABLE `vendas_status`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_venda` (`venda_id`),
  ADD KEY `idx_data` (`created_at`);

--
-- Índices de tabela `vendas_trocas`
--
ALTER TABLE `vendas_trocas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero` (`numero`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_venda` (`venda_id`),
  ADD KEY `idx_numero` (`numero`),
  ADD KEY `idx_data` (`data_troca`);

--
-- Índices de tabela `vendas_trocas_itens_devolvidos`
--
ALTER TABLE `vendas_trocas_itens_devolvidos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_troca` (`troca_id`),
  ADD KEY `idx_produto` (`produto_id`);

--
-- Índices de tabela `vendas_trocas_itens_entregues`
--
ALTER TABLE `vendas_trocas_itens_entregues`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_troca` (`troca_id`),
  ADD KEY `idx_produto` (`produto_id`);

--
-- Índices de tabela `venda_itens`
--
ALTER TABLE `venda_itens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `venda_id` (`venda_id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `versoes_sistema`
--
ALTER TABLE `versoes_sistema`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `viagens`
--
ALTER TABLE `viagens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `veiculo_id` (`veiculo_id`),
  ADD KEY `motorista_id` (`motorista_id`);

--
-- Índices de tabela `webhooks`
--
ALTER TABLE `webhooks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ativo` (`ativo`);

--
-- Índices de tabela `webhook_logs`
--
ALTER TABLE `webhook_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_webhook` (`webhook_id`),
  ADD KEY `idx_evento` (`evento`),
  ADD KEY `idx_data` (`created_at`);

--
-- Índices de tabela `webhook_subscriptions`
--
ALTER TABLE `webhook_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `idx_event_type` (`event_type`),
  ADD KEY `idx_active` (`is_active`);

--
-- Índices de tabela `workflow_steps`
--
ALTER TABLE `workflow_steps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_workflow_type` (`workflow_type_id`),
  ADD KEY `idx_step_order` (`step_order`);

--
-- Índices de tabela `workflow_types`
--
ALTER TABLE `workflow_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_category` (`category`),
  ADD KEY `idx_active` (`is_active`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `agenda`
--
ALTER TABLE `agenda`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `agenda_participantes`
--
ALTER TABLE `agenda_participantes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `alertas_sistema`
--
ALTER TABLE `alertas_sistema`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `alert_notifications`
--
ALTER TABLE `alert_notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `alert_thresholds`
--
ALTER TABLE `alert_thresholds`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `analises_vendas`
--
ALTER TABLE `analises_vendas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `api_rate_limits`
--
ALTER TABLE `api_rate_limits`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `api_tokens`
--
ALTER TABLE `api_tokens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `arquivos_anexos`
--
ALTER TABLE `arquivos_anexos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `atualizacoes_aplicadas`
--
ALTER TABLE `atualizacoes_aplicadas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `audit_alerts`
--
ALTER TABLE `audit_alerts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `audit_config`
--
ALTER TABLE `audit_config`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `audit_data_changes`
--
ALTER TABLE `audit_data_changes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `audit_security_events`
--
ALTER TABLE `audit_security_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `audit_sessions`
--
ALTER TABLE `audit_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `audit_statistics`
--
ALTER TABLE `audit_statistics`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `automacoes_marketing`
--
ALTER TABLE `automacoes_marketing`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `avaliacoes_desempenho`
--
ALTER TABLE `avaliacoes_desempenho`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `backups`
--
ALTER TABLE `backups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `backups_sistema`
--
ALTER TABLE `backups_sistema`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `backup_configuracoes`
--
ALTER TABLE `backup_configuracoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `badges`
--
ALTER TABLE `badges`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `bancos`
--
ALTER TABLE `bancos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `banners_promocionais`
--
ALTER TABLE `banners_promocionais`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `base_conhecimento`
--
ALTER TABLE `base_conhecimento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `beneficios`
--
ALTER TABLE `beneficios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `blockchain_transactions`
--
ALTER TABLE `blockchain_transactions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `blocked_ips`
--
ALTER TABLE `blocked_ips`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `caixa`
--
ALTER TABLE `caixa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `caixa_movimentacoes`
--
ALTER TABLE `caixa_movimentacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `calculos_impostos`
--
ALTER TABLE `calculos_impostos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `campanhas_destinatarios`
--
ALTER TABLE `campanhas_destinatarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `campanhas_marketing`
--
ALTER TABLE `campanhas_marketing`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `canais_venda`
--
ALTER TABLE `canais_venda`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `cargos`
--
ALTER TABLE `cargos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `carrinho_compras`
--
ALTER TABLE `carrinho_compras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `carrinho_itens`
--
ALTER TABLE `carrinho_itens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `cartoes_credito`
--
ALTER TABLE `cartoes_credito`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `categorias_financeiras`
--
ALTER TABLE `categorias_financeiras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `categorias_produtos`
--
ALTER TABLE `categorias_produtos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `categorias_servicos`
--
ALTER TABLE `categorias_servicos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `centros_custo`
--
ALTER TABLE `centros_custo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `certificados_digitais`
--
ALTER TABLE `certificados_digitais`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `cest`
--
ALTER TABLE `cest`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `cfop`
--
ALTER TABLE `cfop`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chamados_suporte`
--
ALTER TABLE `chamados_suporte`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `cheques`
--
ALTER TABLE `cheques`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `clientes_segmentos`
--
ALTER TABLE `clientes_segmentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `clientes_territorios`
--
ALTER TABLE `clientes_territorios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `comentarios`
--
ALTER TABLE `comentarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `comissoes_vendas`
--
ALTER TABLE `comissoes_vendas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `compliance_rules`
--
ALTER TABLE `compliance_rules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `compliance_violations`
--
ALTER TABLE `compliance_violations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `compras`
--
ALTER TABLE `compras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `compras_recebimentos`
--
ALTER TABLE `compras_recebimentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `compras_recebimentos_itens`
--
ALTER TABLE `compras_recebimentos_itens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `configuracoes`
--
ALTER TABLE `configuracoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de tabela `configuracoes_seguranca`
--
ALTER TABLE `configuracoes_seguranca`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `configuracoes_sistema`
--
ALTER TABLE `configuracoes_sistema`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `configuracoes_usuario`
--
ALTER TABLE `configuracoes_usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `contas_bancarias`
--
ALTER TABLE `contas_bancarias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `contas_pagar`
--
ALTER TABLE `contas_pagar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `contas_receber`
--
ALTER TABLE `contas_receber`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `contratos_aditivos`
--
ALTER TABLE `contratos_aditivos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `contratos_clientes`
--
ALTER TABLE `contratos_clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `cupons_desconto`
--
ALTER TABLE `cupons_desconto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `cupons_uso`
--
ALTER TABLE `cupons_uso`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `custom_alerts`
--
ALTER TABLE `custom_alerts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `custom_report_builder`
--
ALTER TABLE `custom_report_builder`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `darf`
--
ALTER TABLE `darf`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `dashboards`
--
ALTER TABLE `dashboards`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `departamentos`
--
ALTER TABLE `departamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `despesas_viagem`
--
ALTER TABLE `despesas_viagem`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `documentos_fiscais`
--
ALTER TABLE `documentos_fiscais`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `documentos_projeto`
--
ALTER TABLE `documentos_projeto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `emails_enviados`
--
ALTER TABLE `emails_enviados`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `email_templates_advanced`
--
ALTER TABLE `email_templates_advanced`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `empresa`
--
ALTER TABLE `empresa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `equipamentos`
--
ALTER TABLE `equipamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `estoque_alertas`
--
ALTER TABLE `estoque_alertas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `estoque_localizacoes`
--
ALTER TABLE `estoque_localizacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `estoque_movimentacoes`
--
ALTER TABLE `estoque_movimentacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `estoque_por_localizacao`
--
ALTER TABLE `estoque_por_localizacao`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `estoque_reservas`
--
ALTER TABLE `estoque_reservas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `eventos_analytics`
--
ALTER TABLE `eventos_analytics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `execucoes_automacao`
--
ALTER TABLE `execucoes_automacao`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `external_api_logs`
--
ALTER TABLE `external_api_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `failed_queue_jobs`
--
ALTER TABLE `failed_queue_jobs`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `faq`
--
ALTER TABLE `faq`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `fases_projeto`
--
ALTER TABLE `fases_projeto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `faturas_cartao`
--
ALTER TABLE `faturas_cartao`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `favoritos_usuario`
--
ALTER TABLE `favoritos_usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `ferias_funcionarios`
--
ALTER TABLE `ferias_funcionarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `fluxo_caixa`
--
ALTER TABLE `fluxo_caixa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `folha_pagamento`
--
ALTER TABLE `folha_pagamento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `formas_pagamento`
--
ALTER TABLE `formas_pagamento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `formularios_contato`
--
ALTER TABLE `formularios_contato`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `fornecedores`
--
ALTER TABLE `fornecedores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `fraud_detection_config`
--
ALTER TABLE `fraud_detection_config`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `fraud_events`
--
ALTER TABLE `fraud_events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `funcionarios`
--
ALTER TABLE `funcionarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `funcionario_beneficios`
--
ALTER TABLE `funcionario_beneficios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `funcionario_treinamentos`
--
ALTER TABLE `funcionario_treinamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `funil_vendas`
--
ALTER TABLE `funil_vendas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `gamification_user_profiles`
--
ALTER TABLE `gamification_user_profiles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `gps`
--
ALTER TABLE `gps`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `grupos_usuarios`
--
ALTER TABLE `grupos_usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `historico_alteracoes`
--
ALTER TABLE `historico_alteracoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `historico_senhas`
--
ALTER TABLE `historico_senhas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `impostos`
--
ALTER TABLE `impostos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `integracoes_externas`
--
ALTER TABLE `integracoes_externas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `interacoes_chamado`
--
ALTER TABLE `interacoes_chamado`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `inventarios`
--
ALTER TABLE `inventarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `inventarios_itens`
--
ALTER TABLE `inventarios_itens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `inventory_categories`
--
ALTER TABLE `inventory_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `iot_devices`
--
ALTER TABLE `iot_devices`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `ip_blacklist`
--
ALTER TABLE `ip_blacklist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `ip_whitelist`
--
ALTER TABLE `ip_whitelist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `itens_compra`
--
ALTER TABLE `itens_compra`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `itens_documento_fiscal`
--
ALTER TABLE `itens_documento_fiscal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `itens_inventario`
--
ALTER TABLE `itens_inventario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `itens_orcamento`
--
ALTER TABLE `itens_orcamento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `itens_transferencia`
--
ALTER TABLE `itens_transferencia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `itens_venda`
--
ALTER TABLE `itens_venda`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `lancamentos_cartao`
--
ALTER TABLE `lancamentos_cartao`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `lancamentos_contabeis`
--
ALTER TABLE `lancamentos_contabeis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `landing_pages`
--
ALTER TABLE `landing_pages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `leaderboards`
--
ALTER TABLE `leaderboards`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `leaderboard_entries`
--
ALTER TABLE `leaderboard_entries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `leads`
--
ALTER TABLE `leads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `leads_interacoes`
--
ALTER TABLE `leads_interacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `lembretes`
--
ALTER TABLE `lembretes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `licencas_software`
--
ALTER TABLE `licencas_software`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `lista_desejos`
--
ALTER TABLE `lista_desejos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `logs_acesso`
--
ALTER TABLE `logs_acesso`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `logs_integracao`
--
ALTER TABLE `logs_integracao`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `logs_sistema`
--
ALTER TABLE `logs_sistema`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `manutencoes_equipamentos`
--
ALTER TABLE `manutencoes_equipamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `manutencoes_sistema`
--
ALTER TABLE `manutencoes_sistema`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `marcas`
--
ALTER TABLE `marcas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `marcos_projeto`
--
ALTER TABLE `marcos_projeto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `metas_analytics`
--
ALTER TABLE `metas_analytics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `metas_vendas`
--
ALTER TABLE `metas_vendas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `metricas_performance`
--
ALTER TABLE `metricas_performance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `missions`
--
ALTER TABLE `missions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `ml_models`
--
ALTER TABLE `ml_models`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `ml_predictions`
--
ALTER TABLE `ml_predictions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `monitoramento_sistema`
--
ALTER TABLE `monitoramento_sistema`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `monitoring_config`
--
ALTER TABLE `monitoring_config`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `movimentacao_estoque`
--
ALTER TABLE `movimentacao_estoque`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `movimentacoes_bancarias`
--
ALTER TABLE `movimentacoes_bancarias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `movimentacoes_financeiras`
--
ALTER TABLE `movimentacoes_financeiras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `ncm`
--
ALTER TABLE `ncm`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `newsletters`
--
ALTER TABLE `newsletters`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `newsletter_destinatarios`
--
ALTER TABLE `newsletter_destinatarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `notificacoes`
--
ALTER TABLE `notificacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `ocorrencias_funcionarios`
--
ALTER TABLE `ocorrencias_funcionarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `oportunidades_historico`
--
ALTER TABLE `oportunidades_historico`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `oportunidades_venda`
--
ALTER TABLE `oportunidades_venda`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `orcamentos`
--
ALTER TABLE `orcamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `orcamentos_itens`
--
ALTER TABLE `orcamentos_itens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `ordens_servico`
--
ALTER TABLE `ordens_servico`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `parametros_fiscais`
--
ALTER TABLE `parametros_fiscais`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `participantes_teste_ab`
--
ALTER TABLE `participantes_teste_ab`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `payment_gateways`
--
ALTER TABLE `payment_gateways`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `payment_transactions`
--
ALTER TABLE `payment_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `pedidos_compra`
--
ALTER TABLE `pedidos_compra`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `pedidos_compra_itens`
--
ALTER TABLE `pedidos_compra_itens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `perfil_permissoes`
--
ALTER TABLE `perfil_permissoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `perfis_usuario`
--
ALTER TABLE `perfis_usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `perguntas_pesquisa`
--
ALTER TABLE `perguntas_pesquisa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de tabela `permissoes`
--
ALTER TABLE `permissoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `pesquisas_satisfacao`
--
ALTER TABLE `pesquisas_satisfacao`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `plano_contas`
--
ALTER TABLE `plano_contas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `points_history`
--
ALTER TABLE `points_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `ponto_eletronico`
--
ALTER TABLE `ponto_eletronico`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `predictive_analytics`
--
ALTER TABLE `predictive_analytics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `preferencias_usuario`
--
ALTER TABLE `preferencias_usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `produtos_atributos`
--
ALTER TABLE `produtos_atributos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos_atributos_valores`
--
ALTER TABLE `produtos_atributos_valores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos_avaliacoes`
--
ALTER TABLE `produtos_avaliacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos_canais`
--
ALTER TABLE `produtos_canais`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos_codigos_barras`
--
ALTER TABLE `produtos_codigos_barras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos_comparacao`
--
ALTER TABLE `produtos_comparacao`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos_detalhes`
--
ALTER TABLE `produtos_detalhes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos_historico_precos`
--
ALTER TABLE `produtos_historico_precos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos_imagens`
--
ALTER TABLE `produtos_imagens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos_kits`
--
ALTER TABLE `produtos_kits`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos_lotes`
--
ALTER TABLE `produtos_lotes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos_precos_tabelas`
--
ALTER TABLE `produtos_precos_tabelas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos_promocoes`
--
ALTER TABLE `produtos_promocoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos_promocoes_itens`
--
ALTER TABLE `produtos_promocoes_itens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos_relacionados`
--
ALTER TABLE `produtos_relacionados`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos_variacoes`
--
ALTER TABLE `produtos_variacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `projetos`
--
ALTER TABLE `projetos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `queue_jobs`
--
ALTER TABLE `queue_jobs`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `recursos_projeto`
--
ALTER TABLE `recursos_projeto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `regimes_tributarios`
--
ALTER TABLE `regimes_tributarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `relatorios_analytics`
--
ALTER TABLE `relatorios_analytics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `relatorios_salvos`
--
ALTER TABLE `relatorios_salvos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `report_schedules`
--
ALTER TABLE `report_schedules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `request_logs`
--
ALTER TABLE `request_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `respostas_pesquisa`
--
ALTER TABLE `respostas_pesquisa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `rewards`
--
ALTER TABLE `rewards`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `reward_redemptions`
--
ALTER TABLE `reward_redemptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `riscos_projeto`
--
ALTER TABLE `riscos_projeto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `role_permissions`
--
ALTER TABLE `role_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `security_alerts`
--
ALTER TABLE `security_alerts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `security_incidents`
--
ALTER TABLE `security_incidents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `security_logs`
--
ALTER TABLE `security_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `security_settings`
--
ALTER TABLE `security_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `segmentos_clientes`
--
ALTER TABLE `segmentos_clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `seguranca_logs`
--
ALTER TABLE `seguranca_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `sensor_readings`
--
ALTER TABLE `sensor_readings`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `servicos`
--
ALTER TABLE `servicos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `sessoes_ativas`
--
ALTER TABLE `sessoes_ativas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `sessoes_usuario`
--
ALTER TABLE `sessoes_usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `sms_campaigns`
--
ALTER TABLE `sms_campaigns`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `sped_contabil`
--
ALTER TABLE `sped_contabil`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `sped_fiscal`
--
ALTER TABLE `sped_fiscal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `suspicious_login_attempts`
--
ALTER TABLE `suspicious_login_attempts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `suspicious_sessions`
--
ALTER TABLE `suspicious_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `system_alerts`
--
ALTER TABLE `system_alerts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `system_health`
--
ALTER TABLE `system_health`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `system_metrics`
--
ALTER TABLE `system_metrics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tabelas_precos`
--
ALTER TABLE `tabelas_precos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tags`
--
ALTER TABLE `tags`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tags_registros`
--
ALTER TABLE `tags_registros`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tarefas`
--
ALTER TABLE `tarefas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tarefas_projeto`
--
ALTER TABLE `tarefas_projeto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `templates_email`
--
ALTER TABLE `templates_email`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tentativas_acesso`
--
ALTER TABLE `tentativas_acesso`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tentativas_login`
--
ALTER TABLE `tentativas_login`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `territorios_vendas`
--
ALTER TABLE `territorios_vendas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `testes_ab`
--
ALTER TABLE `testes_ab`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `timesheet`
--
ALTER TABLE `timesheet`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tipos_documento`
--
ALTER TABLE `tipos_documento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tokens_recuperacao`
--
ALTER TABLE `tokens_recuperacao`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `transferencias_estoque`
--
ALTER TABLE `transferencias_estoque`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `transportadoras`
--
ALTER TABLE `transportadoras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `treinamentos`
--
ALTER TABLE `treinamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `trusted_ips`
--
ALTER TABLE `trusted_ips`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `unidades_medida`
--
ALTER TABLE `unidades_medida`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `user_badges`
--
ALTER TABLE `user_badges`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `user_behavior_analysis`
--
ALTER TABLE `user_behavior_analysis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `user_behavior_analytics`
--
ALTER TABLE `user_behavior_analytics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `user_levels`
--
ALTER TABLE `user_levels`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `user_mission_progress`
--
ALTER TABLE `user_mission_progress`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `user_points`
--
ALTER TABLE `user_points`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `user_roles`
--
ALTER TABLE `user_roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `user_sessions`
--
ALTER TABLE `user_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de tabela `usuario_departamentos`
--
ALTER TABLE `usuario_departamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `usuario_grupos`
--
ALTER TABLE `usuario_grupos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `usuario_perfis`
--
ALTER TABLE `usuario_perfis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `veiculos`
--
ALTER TABLE `veiculos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `vendas`
--
ALTER TABLE `vendas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `vendas_detalhes`
--
ALTER TABLE `vendas_detalhes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `vendas_devolucoes`
--
ALTER TABLE `vendas_devolucoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `vendas_devolucoes_itens`
--
ALTER TABLE `vendas_devolucoes_itens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `vendas_itens`
--
ALTER TABLE `vendas_itens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `vendas_pagamentos`
--
ALTER TABLE `vendas_pagamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `vendas_parcelas`
--
ALTER TABLE `vendas_parcelas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `vendas_status`
--
ALTER TABLE `vendas_status`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `vendas_trocas`
--
ALTER TABLE `vendas_trocas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `vendas_trocas_itens_devolvidos`
--
ALTER TABLE `vendas_trocas_itens_devolvidos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `vendas_trocas_itens_entregues`
--
ALTER TABLE `vendas_trocas_itens_entregues`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `venda_itens`
--
ALTER TABLE `venda_itens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `versoes_sistema`
--
ALTER TABLE `versoes_sistema`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `viagens`
--
ALTER TABLE `viagens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `webhooks`
--
ALTER TABLE `webhooks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `webhook_logs`
--
ALTER TABLE `webhook_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `webhook_subscriptions`
--
ALTER TABLE `webhook_subscriptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `workflow_steps`
--
ALTER TABLE `workflow_steps`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `workflow_types`
--
ALTER TABLE `workflow_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `agenda`
--
ALTER TABLE `agenda`
  ADD CONSTRAINT `agenda_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `agenda_ibfk_2` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `agenda_participantes`
--
ALTER TABLE `agenda_participantes`
  ADD CONSTRAINT `agenda_participantes_ibfk_1` FOREIGN KEY (`agenda_id`) REFERENCES `agenda` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `agenda_participantes_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `alertas_sistema`
--
ALTER TABLE `alertas_sistema`
  ADD CONSTRAINT `alertas_sistema_ibfk_1` FOREIGN KEY (`resolvido_por`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `alert_notifications`
--
ALTER TABLE `alert_notifications`
  ADD CONSTRAINT `alert_notifications_ibfk_1` FOREIGN KEY (`alert_id`) REFERENCES `custom_alerts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `alert_notifications_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `analises_vendas`
--
ALTER TABLE `analises_vendas`
  ADD CONSTRAINT `analises_vendas_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `analises_vendas_ibfk_2` FOREIGN KEY (`categoria_id`) REFERENCES `categorias_produtos` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `analises_vendas_ibfk_3` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `analises_vendas_ibfk_4` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `api_rate_limits`
--
ALTER TABLE `api_rate_limits`
  ADD CONSTRAINT `api_rate_limits_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `api_tokens`
--
ALTER TABLE `api_tokens`
  ADD CONSTRAINT `api_tokens_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `arquivos_anexos`
--
ALTER TABLE `arquivos_anexos`
  ADD CONSTRAINT `arquivos_anexos_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `atualizacoes_aplicadas`
--
ALTER TABLE `atualizacoes_aplicadas`
  ADD CONSTRAINT `atualizacoes_aplicadas_ibfk_1` FOREIGN KEY (`versao_id`) REFERENCES `versoes_sistema` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `atualizacoes_aplicadas_ibfk_2` FOREIGN KEY (`aplicado_por`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `audit_alerts`
--
ALTER TABLE `audit_alerts`
  ADD CONSTRAINT `fk_audit_alerts_acknowledged_by` FOREIGN KEY (`acknowledged_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_audit_alerts_resolved_by` FOREIGN KEY (`resolved_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Restrições para tabelas `audit_config`
--
ALTER TABLE `audit_config`
  ADD CONSTRAINT `fk_audit_config_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Restrições para tabelas `audit_data_changes`
--
ALTER TABLE `audit_data_changes`
  ADD CONSTRAINT `fk_audit_data_changes_log` FOREIGN KEY (`audit_log_id`) REFERENCES `audit_logs` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `audit_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `audit_security_events`
--
ALTER TABLE `audit_security_events`
  ADD CONSTRAINT `fk_audit_security_events_log` FOREIGN KEY (`audit_log_id`) REFERENCES `audit_logs` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `audit_sessions`
--
ALTER TABLE `audit_sessions`
  ADD CONSTRAINT `fk_audit_sessions_user` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Restrições para tabelas `avaliacoes_desempenho`
--
ALTER TABLE `avaliacoes_desempenho`
  ADD CONSTRAINT `avaliacoes_desempenho_ibfk_1` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `avaliacoes_desempenho_ibfk_2` FOREIGN KEY (`avaliador_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `backups`
--
ALTER TABLE `backups`
  ADD CONSTRAINT `backups_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `base_conhecimento`
--
ALTER TABLE `base_conhecimento`
  ADD CONSTRAINT `base_conhecimento_ibfk_1` FOREIGN KEY (`autor_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `blocked_ips`
--
ALTER TABLE `blocked_ips`
  ADD CONSTRAINT `blocked_ips_ibfk_1` FOREIGN KEY (`blocked_by`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `caixa`
--
ALTER TABLE `caixa`
  ADD CONSTRAINT `caixa_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `caixa_movimentacoes`
--
ALTER TABLE `caixa_movimentacoes`
  ADD CONSTRAINT `caixa_movimentacoes_ibfk_1` FOREIGN KEY (`caixa_id`) REFERENCES `caixa` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `caixa_movimentacoes_ibfk_2` FOREIGN KEY (`forma_pagamento_id`) REFERENCES `formas_pagamento` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `caixa_movimentacoes_ibfk_3` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `caixa_movimentacoes_ibfk_4` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `calculos_impostos`
--
ALTER TABLE `calculos_impostos`
  ADD CONSTRAINT `calculos_impostos_ibfk_1` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `calculos_impostos_ibfk_2` FOREIGN KEY (`imposto_id`) REFERENCES `impostos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `campanhas_destinatarios`
--
ALTER TABLE `campanhas_destinatarios`
  ADD CONSTRAINT `campanhas_destinatarios_ibfk_1` FOREIGN KEY (`campanha_id`) REFERENCES `campanhas_marketing` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `campanhas_destinatarios_ibfk_2` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `cargos`
--
ALTER TABLE `cargos`
  ADD CONSTRAINT `cargos_ibfk_1` FOREIGN KEY (`departamento_id`) REFERENCES `departamentos` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `carrinho_compras`
--
ALTER TABLE `carrinho_compras`
  ADD CONSTRAINT `carrinho_compras_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `carrinho_compras_ibfk_2` FOREIGN KEY (`canal_id`) REFERENCES `canais_venda` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `carrinho_itens`
--
ALTER TABLE `carrinho_itens`
  ADD CONSTRAINT `carrinho_itens_ibfk_1` FOREIGN KEY (`carrinho_id`) REFERENCES `carrinho_compras` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `carrinho_itens_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `cartoes_credito`
--
ALTER TABLE `cartoes_credito`
  ADD CONSTRAINT `cartoes_credito_ibfk_1` FOREIGN KEY (`banco_id`) REFERENCES `bancos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `categorias_produtos`
--
ALTER TABLE `categorias_produtos`
  ADD CONSTRAINT `categorias_produtos_ibfk_1` FOREIGN KEY (`categoria_pai_id`) REFERENCES `categorias_produtos` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `centros_custo`
--
ALTER TABLE `centros_custo`
  ADD CONSTRAINT `centros_custo_ibfk_1` FOREIGN KEY (`centro_pai_id`) REFERENCES `centros_custo` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `cest`
--
ALTER TABLE `cest`
  ADD CONSTRAINT `cest_ibfk_1` FOREIGN KEY (`ncm_id`) REFERENCES `ncm` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `chamados_suporte`
--
ALTER TABLE `chamados_suporte`
  ADD CONSTRAINT `chamados_suporte_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `chamados_suporte_ibfk_2` FOREIGN KEY (`usuario_solicitante_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `chamados_suporte_ibfk_3` FOREIGN KEY (`responsavel_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `cheques`
--
ALTER TABLE `cheques`
  ADD CONSTRAINT `cheques_ibfk_1` FOREIGN KEY (`conta_bancaria_id`) REFERENCES `contas_bancarias` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `clientes_segmentos`
--
ALTER TABLE `clientes_segmentos`
  ADD CONSTRAINT `clientes_segmentos_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `clientes_segmentos_ibfk_2` FOREIGN KEY (`segmento_id`) REFERENCES `segmentos_clientes` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `clientes_territorios`
--
ALTER TABLE `clientes_territorios`
  ADD CONSTRAINT `clientes_territorios_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `clientes_territorios_ibfk_2` FOREIGN KEY (`territorio_id`) REFERENCES `territorios_vendas` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `comentarios`
--
ALTER TABLE `comentarios`
  ADD CONSTRAINT `comentarios_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `comentarios_ibfk_2` FOREIGN KEY (`comentario_pai_id`) REFERENCES `comentarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `comissoes_vendas`
--
ALTER TABLE `comissoes_vendas`
  ADD CONSTRAINT `comissoes_vendas_ibfk_1` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comissoes_vendas_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `compliance_violations`
--
ALTER TABLE `compliance_violations`
  ADD CONSTRAINT `compliance_violations_ibfk_1` FOREIGN KEY (`rule_id`) REFERENCES `compliance_rules` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `compliance_violations_ibfk_2` FOREIGN KEY (`assigned_to`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `compras`
--
ALTER TABLE `compras`
  ADD CONSTRAINT `compras_ibfk_1` FOREIGN KEY (`fornecedor_id`) REFERENCES `fornecedores` (`id`),
  ADD CONSTRAINT `compras_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `compras_recebimentos`
--
ALTER TABLE `compras_recebimentos`
  ADD CONSTRAINT `compras_recebimentos_ibfk_1` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos_compra` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `compras_recebimentos_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `compras_recebimentos_itens`
--
ALTER TABLE `compras_recebimentos_itens`
  ADD CONSTRAINT `compras_recebimentos_itens_ibfk_1` FOREIGN KEY (`recebimento_id`) REFERENCES `compras_recebimentos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `compras_recebimentos_itens_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `configuracoes_usuario`
--
ALTER TABLE `configuracoes_usuario`
  ADD CONSTRAINT `configuracoes_usuario_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `contas_bancarias`
--
ALTER TABLE `contas_bancarias`
  ADD CONSTRAINT `contas_bancarias_ibfk_1` FOREIGN KEY (`banco_id`) REFERENCES `bancos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `contas_pagar`
--
ALTER TABLE `contas_pagar`
  ADD CONSTRAINT `contas_pagar_ibfk_1` FOREIGN KEY (`fornecedor_id`) REFERENCES `fornecedores` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `contas_pagar_ibfk_2` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos_compra` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `contas_receber`
--
ALTER TABLE `contas_receber`
  ADD CONSTRAINT `contas_receber_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `contas_receber_ibfk_2` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `contratos_aditivos`
--
ALTER TABLE `contratos_aditivos`
  ADD CONSTRAINT `contratos_aditivos_ibfk_1` FOREIGN KEY (`contrato_id`) REFERENCES `contratos_clientes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `contratos_aditivos_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `contratos_clientes`
--
ALTER TABLE `contratos_clientes`
  ADD CONSTRAINT `contratos_clientes_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `contratos_clientes_ibfk_2` FOREIGN KEY (`responsavel_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `cupons_uso`
--
ALTER TABLE `cupons_uso`
  ADD CONSTRAINT `cupons_uso_ibfk_1` FOREIGN KEY (`cupom_id`) REFERENCES `cupons_desconto` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cupons_uso_ibfk_2` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cupons_uso_ibfk_3` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `custom_alerts`
--
ALTER TABLE `custom_alerts`
  ADD CONSTRAINT `custom_alerts_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `custom_report_builder`
--
ALTER TABLE `custom_report_builder`
  ADD CONSTRAINT `custom_report_builder_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `dashboards`
--
ALTER TABLE `dashboards`
  ADD CONSTRAINT `dashboards_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `departamentos`
--
ALTER TABLE `departamentos`
  ADD CONSTRAINT `departamentos_ibfk_1` FOREIGN KEY (`responsavel_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `despesas_viagem`
--
ALTER TABLE `despesas_viagem`
  ADD CONSTRAINT `despesas_viagem_ibfk_1` FOREIGN KEY (`viagem_id`) REFERENCES `viagens` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `documentos_fiscais`
--
ALTER TABLE `documentos_fiscais`
  ADD CONSTRAINT `documentos_fiscais_ibfk_1` FOREIGN KEY (`tipo_documento_id`) REFERENCES `tipos_documento` (`id`),
  ADD CONSTRAINT `documentos_fiscais_ibfk_2` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `documentos_fiscais_ibfk_3` FOREIGN KEY (`fornecedor_id`) REFERENCES `fornecedores` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `documentos_fiscais_ibfk_4` FOREIGN KEY (`transportadora_id`) REFERENCES `transportadoras` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `documentos_projeto`
--
ALTER TABLE `documentos_projeto`
  ADD CONSTRAINT `documentos_projeto_ibfk_1` FOREIGN KEY (`projeto_id`) REFERENCES `projetos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `documentos_projeto_ibfk_2` FOREIGN KEY (`criado_por`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `emails_enviados`
--
ALTER TABLE `emails_enviados`
  ADD CONSTRAINT `emails_enviados_ibfk_1` FOREIGN KEY (`template_id`) REFERENCES `templates_email` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `equipamentos`
--
ALTER TABLE `equipamentos`
  ADD CONSTRAINT `equipamentos_ibfk_1` FOREIGN KEY (`responsavel_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `estoque_alertas`
--
ALTER TABLE `estoque_alertas`
  ADD CONSTRAINT `estoque_alertas_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `estoque_localizacoes`
--
ALTER TABLE `estoque_localizacoes`
  ADD CONSTRAINT `estoque_localizacoes_ibfk_1` FOREIGN KEY (`localizacao_pai_id`) REFERENCES `estoque_localizacoes` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `estoque_movimentacoes`
--
ALTER TABLE `estoque_movimentacoes`
  ADD CONSTRAINT `estoque_movimentacoes_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `estoque_movimentacoes_ibfk_2` FOREIGN KEY (`localizacao_origem_id`) REFERENCES `estoque_localizacoes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `estoque_movimentacoes_ibfk_3` FOREIGN KEY (`localizacao_destino_id`) REFERENCES `estoque_localizacoes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `estoque_movimentacoes_ibfk_4` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `estoque_por_localizacao`
--
ALTER TABLE `estoque_por_localizacao`
  ADD CONSTRAINT `estoque_por_localizacao_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `estoque_por_localizacao_ibfk_2` FOREIGN KEY (`localizacao_id`) REFERENCES `estoque_localizacoes` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `estoque_reservas`
--
ALTER TABLE `estoque_reservas`
  ADD CONSTRAINT `estoque_reservas_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `estoque_reservas_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `eventos_analytics`
--
ALTER TABLE `eventos_analytics`
  ADD CONSTRAINT `eventos_analytics_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `eventos_analytics_ibfk_2` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `execucoes_automacao`
--
ALTER TABLE `execucoes_automacao`
  ADD CONSTRAINT `execucoes_automacao_ibfk_1` FOREIGN KEY (`automacao_id`) REFERENCES `automacoes_marketing` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `execucoes_automacao_ibfk_2` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `fases_projeto`
--
ALTER TABLE `fases_projeto`
  ADD CONSTRAINT `fases_projeto_ibfk_1` FOREIGN KEY (`projeto_id`) REFERENCES `projetos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `faturas_cartao`
--
ALTER TABLE `faturas_cartao`
  ADD CONSTRAINT `faturas_cartao_ibfk_1` FOREIGN KEY (`cartao_id`) REFERENCES `cartoes_credito` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `favoritos_usuario`
--
ALTER TABLE `favoritos_usuario`
  ADD CONSTRAINT `favoritos_usuario_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `ferias_funcionarios`
--
ALTER TABLE `ferias_funcionarios`
  ADD CONSTRAINT `ferias_funcionarios_ibfk_1` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `fluxo_caixa`
--
ALTER TABLE `fluxo_caixa`
  ADD CONSTRAINT `fluxo_caixa_ibfk_1` FOREIGN KEY (`conta_receber_id`) REFERENCES `contas_receber` (`id`),
  ADD CONSTRAINT `fluxo_caixa_ibfk_2` FOREIGN KEY (`conta_pagar_id`) REFERENCES `contas_pagar` (`id`),
  ADD CONSTRAINT `fluxo_caixa_ibfk_3` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `folha_pagamento`
--
ALTER TABLE `folha_pagamento`
  ADD CONSTRAINT `folha_pagamento_ibfk_1` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `formularios_contato`
--
ALTER TABLE `formularios_contato`
  ADD CONSTRAINT `formularios_contato_ibfk_1` FOREIGN KEY (`landing_page_id`) REFERENCES `landing_pages` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `fraud_detection_config`
--
ALTER TABLE `fraud_detection_config`
  ADD CONSTRAINT `fraud_detection_config_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `fraud_events`
--
ALTER TABLE `fraud_events`
  ADD CONSTRAINT `fraud_events_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `fraud_events_ibfk_2` FOREIGN KEY (`investigated_by`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `funcionarios`
--
ALTER TABLE `funcionarios`
  ADD CONSTRAINT `funcionarios_ibfk_1` FOREIGN KEY (`departamento_id`) REFERENCES `departamentos` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `funcionario_beneficios`
--
ALTER TABLE `funcionario_beneficios`
  ADD CONSTRAINT `funcionario_beneficios_ibfk_1` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `funcionario_beneficios_ibfk_2` FOREIGN KEY (`beneficio_id`) REFERENCES `beneficios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `funcionario_treinamentos`
--
ALTER TABLE `funcionario_treinamentos`
  ADD CONSTRAINT `funcionario_treinamentos_ibfk_1` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `funcionario_treinamentos_ibfk_2` FOREIGN KEY (`treinamento_id`) REFERENCES `treinamentos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `gamification_user_profiles`
--
ALTER TABLE `gamification_user_profiles`
  ADD CONSTRAINT `gamification_user_profiles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `historico_alteracoes`
--
ALTER TABLE `historico_alteracoes`
  ADD CONSTRAINT `historico_alteracoes_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `historico_senhas`
--
ALTER TABLE `historico_senhas`
  ADD CONSTRAINT `historico_senhas_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `interacoes_chamado`
--
ALTER TABLE `interacoes_chamado`
  ADD CONSTRAINT `interacoes_chamado_ibfk_1` FOREIGN KEY (`chamado_id`) REFERENCES `chamados_suporte` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `interacoes_chamado_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `inventarios`
--
ALTER TABLE `inventarios`
  ADD CONSTRAINT `inventarios_ibfk_1` FOREIGN KEY (`responsavel_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `inventarios_itens`
--
ALTER TABLE `inventarios_itens`
  ADD CONSTRAINT `inventarios_itens_ibfk_1` FOREIGN KEY (`inventario_id`) REFERENCES `inventarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `inventarios_itens_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `inventarios_itens_ibfk_3` FOREIGN KEY (`contado_por`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `inventory_categories`
--
ALTER TABLE `inventory_categories`
  ADD CONSTRAINT `inventory_categories_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `inventory_categories` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `ip_whitelist`
--
ALTER TABLE `ip_whitelist`
  ADD CONSTRAINT `ip_whitelist_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `itens_compra`
--
ALTER TABLE `itens_compra`
  ADD CONSTRAINT `itens_compra_ibfk_1` FOREIGN KEY (`compra_id`) REFERENCES `compras` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `itens_compra_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `itens_documento_fiscal`
--
ALTER TABLE `itens_documento_fiscal`
  ADD CONSTRAINT `itens_documento_fiscal_ibfk_1` FOREIGN KEY (`documento_fiscal_id`) REFERENCES `documentos_fiscais` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `itens_documento_fiscal_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`),
  ADD CONSTRAINT `itens_documento_fiscal_ibfk_3` FOREIGN KEY (`cfop_id`) REFERENCES `cfop` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `itens_documento_fiscal_ibfk_4` FOREIGN KEY (`ncm_id`) REFERENCES `ncm` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `itens_documento_fiscal_ibfk_5` FOREIGN KEY (`cest_id`) REFERENCES `cest` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `itens_inventario`
--
ALTER TABLE `itens_inventario`
  ADD CONSTRAINT `itens_inventario_ibfk_1` FOREIGN KEY (`inventario_id`) REFERENCES `inventarios` (`id`),
  ADD CONSTRAINT `itens_inventario_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`),
  ADD CONSTRAINT `itens_inventario_ibfk_3` FOREIGN KEY (`usuario_contagem_id`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `itens_orcamento`
--
ALTER TABLE `itens_orcamento`
  ADD CONSTRAINT `itens_orcamento_ibfk_1` FOREIGN KEY (`orcamento_id`) REFERENCES `orcamentos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `itens_orcamento_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `itens_transferencia`
--
ALTER TABLE `itens_transferencia`
  ADD CONSTRAINT `itens_transferencia_ibfk_1` FOREIGN KEY (`transferencia_id`) REFERENCES `transferencias_estoque` (`id`),
  ADD CONSTRAINT `itens_transferencia_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `itens_venda`
--
ALTER TABLE `itens_venda`
  ADD CONSTRAINT `itens_venda_ibfk_1` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `itens_venda_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `lancamentos_cartao`
--
ALTER TABLE `lancamentos_cartao`
  ADD CONSTRAINT `lancamentos_cartao_ibfk_1` FOREIGN KEY (`cartao_id`) REFERENCES `cartoes_credito` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `lancamentos_contabeis`
--
ALTER TABLE `lancamentos_contabeis`
  ADD CONSTRAINT `lancamentos_contabeis_ibfk_1` FOREIGN KEY (`conta_debito_id`) REFERENCES `plano_contas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `lancamentos_contabeis_ibfk_2` FOREIGN KEY (`conta_credito_id`) REFERENCES `plano_contas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `lancamentos_contabeis_ibfk_3` FOREIGN KEY (`centro_custo_id`) REFERENCES `centros_custo` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `lancamentos_contabeis_ibfk_4` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `leaderboard_entries`
--
ALTER TABLE `leaderboard_entries`
  ADD CONSTRAINT `leaderboard_entries_ibfk_1` FOREIGN KEY (`leaderboard_id`) REFERENCES `leaderboards` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `leaderboard_entries_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `leads`
--
ALTER TABLE `leads`
  ADD CONSTRAINT `leads_ibfk_1` FOREIGN KEY (`responsavel_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `leads_interacoes`
--
ALTER TABLE `leads_interacoes`
  ADD CONSTRAINT `leads_interacoes_ibfk_1` FOREIGN KEY (`lead_id`) REFERENCES `leads` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `leads_interacoes_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `lembretes`
--
ALTER TABLE `lembretes`
  ADD CONSTRAINT `lembretes_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `lista_desejos`
--
ALTER TABLE `lista_desejos`
  ADD CONSTRAINT `lista_desejos_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `lista_desejos_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `logs_acesso`
--
ALTER TABLE `logs_acesso`
  ADD CONSTRAINT `logs_acesso_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `logs_integracao`
--
ALTER TABLE `logs_integracao`
  ADD CONSTRAINT `logs_integracao_ibfk_1` FOREIGN KEY (`integracao_id`) REFERENCES `integracoes_externas` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `logs_sistema`
--
ALTER TABLE `logs_sistema`
  ADD CONSTRAINT `logs_sistema_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `manutencoes_equipamentos`
--
ALTER TABLE `manutencoes_equipamentos`
  ADD CONSTRAINT `manutencoes_equipamentos_ibfk_1` FOREIGN KEY (`equipamento_id`) REFERENCES `equipamentos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `manutencoes_equipamentos_ibfk_2` FOREIGN KEY (`responsavel_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `manutencoes_sistema`
--
ALTER TABLE `manutencoes_sistema`
  ADD CONSTRAINT `manutencoes_sistema_ibfk_1` FOREIGN KEY (`responsavel_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `marcos_projeto`
--
ALTER TABLE `marcos_projeto`
  ADD CONSTRAINT `marcos_projeto_ibfk_1` FOREIGN KEY (`projeto_id`) REFERENCES `projetos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `metas_vendas`
--
ALTER TABLE `metas_vendas`
  ADD CONSTRAINT `metas_vendas_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `metas_vendas_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `metas_vendas_ibfk_3` FOREIGN KEY (`categoria_id`) REFERENCES `categorias_produtos` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `missions`
--
ALTER TABLE `missions`
  ADD CONSTRAINT `missions_ibfk_1` FOREIGN KEY (`badge_reward_id`) REFERENCES `badges` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `ml_predictions`
--
ALTER TABLE `ml_predictions`
  ADD CONSTRAINT `ml_predictions_ibfk_1` FOREIGN KEY (`model_id`) REFERENCES `ml_models` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `movimentacao_estoque`
--
ALTER TABLE `movimentacao_estoque`
  ADD CONSTRAINT `movimentacao_estoque_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`),
  ADD CONSTRAINT `movimentacao_estoque_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `movimentacoes_bancarias`
--
ALTER TABLE `movimentacoes_bancarias`
  ADD CONSTRAINT `movimentacoes_bancarias_ibfk_1` FOREIGN KEY (`conta_bancaria_id`) REFERENCES `contas_bancarias` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `movimentacoes_financeiras`
--
ALTER TABLE `movimentacoes_financeiras`
  ADD CONSTRAINT `movimentacoes_financeiras_ibfk_1` FOREIGN KEY (`forma_pagamento_id`) REFERENCES `formas_pagamento` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `movimentacoes_financeiras_ibfk_2` FOREIGN KEY (`conta_receber_id`) REFERENCES `contas_receber` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `movimentacoes_financeiras_ibfk_3` FOREIGN KEY (`conta_pagar_id`) REFERENCES `contas_pagar` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `movimentacoes_financeiras_ibfk_4` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `newsletters`
--
ALTER TABLE `newsletters`
  ADD CONSTRAINT `newsletters_ibfk_1` FOREIGN KEY (`template_id`) REFERENCES `templates_email` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `newsletter_destinatarios`
--
ALTER TABLE `newsletter_destinatarios`
  ADD CONSTRAINT `newsletter_destinatarios_ibfk_1` FOREIGN KEY (`newsletter_id`) REFERENCES `newsletters` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `newsletter_destinatarios_ibfk_2` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `notificacoes`
--
ALTER TABLE `notificacoes`
  ADD CONSTRAINT `notificacoes_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `ocorrencias_funcionarios`
--
ALTER TABLE `ocorrencias_funcionarios`
  ADD CONSTRAINT `ocorrencias_funcionarios_ibfk_1` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ocorrencias_funcionarios_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `oportunidades_historico`
--
ALTER TABLE `oportunidades_historico`
  ADD CONSTRAINT `oportunidades_historico_ibfk_1` FOREIGN KEY (`oportunidade_id`) REFERENCES `oportunidades_venda` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `oportunidades_historico_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `oportunidades_venda`
--
ALTER TABLE `oportunidades_venda`
  ADD CONSTRAINT `oportunidades_venda_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `oportunidades_venda_ibfk_2` FOREIGN KEY (`lead_id`) REFERENCES `leads` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `oportunidades_venda_ibfk_3` FOREIGN KEY (`funil_id`) REFERENCES `funil_vendas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `oportunidades_venda_ibfk_4` FOREIGN KEY (`responsavel_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `orcamentos`
--
ALTER TABLE `orcamentos`
  ADD CONSTRAINT `orcamentos_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orcamentos_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `orcamentos_itens`
--
ALTER TABLE `orcamentos_itens`
  ADD CONSTRAINT `orcamentos_itens_ibfk_1` FOREIGN KEY (`orcamento_id`) REFERENCES `orcamentos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orcamentos_itens_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `ordens_servico`
--
ALTER TABLE `ordens_servico`
  ADD CONSTRAINT `ordens_servico_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ordens_servico_ibfk_2` FOREIGN KEY (`servico_id`) REFERENCES `servicos` (`id`),
  ADD CONSTRAINT `ordens_servico_ibfk_3` FOREIGN KEY (`responsavel_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `participantes_teste_ab`
--
ALTER TABLE `participantes_teste_ab`
  ADD CONSTRAINT `participantes_teste_ab_ibfk_1` FOREIGN KEY (`teste_id`) REFERENCES `testes_ab` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `participantes_teste_ab_ibfk_2` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `payment_transactions`
--
ALTER TABLE `payment_transactions`
  ADD CONSTRAINT `payment_transactions_ibfk_1` FOREIGN KEY (`gateway_id`) REFERENCES `payment_gateways` (`id`),
  ADD CONSTRAINT `payment_transactions_ibfk_2` FOREIGN KEY (`order_id`) REFERENCES `vendas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `payment_transactions_ibfk_3` FOREIGN KEY (`customer_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `pedidos_compra`
--
ALTER TABLE `pedidos_compra`
  ADD CONSTRAINT `pedidos_compra_ibfk_1` FOREIGN KEY (`fornecedor_id`) REFERENCES `fornecedores` (`id`),
  ADD CONSTRAINT `pedidos_compra_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `pedidos_compra_itens`
--
ALTER TABLE `pedidos_compra_itens`
  ADD CONSTRAINT `pedidos_compra_itens_ibfk_1` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos_compra` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pedidos_compra_itens_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `perfil_permissoes`
--
ALTER TABLE `perfil_permissoes`
  ADD CONSTRAINT `perfil_permissoes_ibfk_1` FOREIGN KEY (`perfil_id`) REFERENCES `perfis_usuario` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `perfil_permissoes_ibfk_2` FOREIGN KEY (`permissao_id`) REFERENCES `permissoes` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `perguntas_pesquisa`
--
ALTER TABLE `perguntas_pesquisa`
  ADD CONSTRAINT `perguntas_pesquisa_ibfk_1` FOREIGN KEY (`pesquisa_id`) REFERENCES `pesquisas_satisfacao` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `plano_contas`
--
ALTER TABLE `plano_contas`
  ADD CONSTRAINT `plano_contas_ibfk_1` FOREIGN KEY (`conta_pai_id`) REFERENCES `plano_contas` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `points_history`
--
ALTER TABLE `points_history`
  ADD CONSTRAINT `points_history_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `points_history_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `ponto_eletronico`
--
ALTER TABLE `ponto_eletronico`
  ADD CONSTRAINT `ponto_eletronico_ibfk_1` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `preferencias_usuario`
--
ALTER TABLE `preferencias_usuario`
  ADD CONSTRAINT `preferencias_usuario_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `produtos`
--
ALTER TABLE `produtos`
  ADD CONSTRAINT `produtos_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `categorias_produtos` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `produtos_ibfk_2` FOREIGN KEY (`marca_id`) REFERENCES `marcas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `produtos_ibfk_3` FOREIGN KEY (`unidade_id`) REFERENCES `unidades_medida` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `produtos_atributos_valores`
--
ALTER TABLE `produtos_atributos_valores`
  ADD CONSTRAINT `produtos_atributos_valores_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `produtos_atributos_valores_ibfk_2` FOREIGN KEY (`atributo_id`) REFERENCES `produtos_atributos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `produtos_avaliacoes`
--
ALTER TABLE `produtos_avaliacoes`
  ADD CONSTRAINT `produtos_avaliacoes_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `produtos_avaliacoes_ibfk_2` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `produtos_avaliacoes_ibfk_3` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `produtos_canais`
--
ALTER TABLE `produtos_canais`
  ADD CONSTRAINT `produtos_canais_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `produtos_canais_ibfk_2` FOREIGN KEY (`canal_id`) REFERENCES `canais_venda` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `produtos_codigos_barras`
--
ALTER TABLE `produtos_codigos_barras`
  ADD CONSTRAINT `produtos_codigos_barras_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `produtos_comparacao`
--
ALTER TABLE `produtos_comparacao`
  ADD CONSTRAINT `produtos_comparacao_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `produtos_comparacao_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `produtos_detalhes`
--
ALTER TABLE `produtos_detalhes`
  ADD CONSTRAINT `produtos_detalhes_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `produtos_detalhes_ibfk_2` FOREIGN KEY (`marca_id`) REFERENCES `marcas` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `produtos_historico_precos`
--
ALTER TABLE `produtos_historico_precos`
  ADD CONSTRAINT `produtos_historico_precos_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `produtos_historico_precos_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `produtos_imagens`
--
ALTER TABLE `produtos_imagens`
  ADD CONSTRAINT `produtos_imagens_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `produtos_kits`
--
ALTER TABLE `produtos_kits`
  ADD CONSTRAINT `produtos_kits_ibfk_1` FOREIGN KEY (`produto_kit_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `produtos_kits_ibfk_2` FOREIGN KEY (`produto_item_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `produtos_lotes`
--
ALTER TABLE `produtos_lotes`
  ADD CONSTRAINT `produtos_lotes_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `produtos_precos_tabelas`
--
ALTER TABLE `produtos_precos_tabelas`
  ADD CONSTRAINT `produtos_precos_tabelas_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `produtos_precos_tabelas_ibfk_2` FOREIGN KEY (`tabela_id`) REFERENCES `tabelas_precos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `produtos_promocoes_itens`
--
ALTER TABLE `produtos_promocoes_itens`
  ADD CONSTRAINT `produtos_promocoes_itens_ibfk_1` FOREIGN KEY (`promocao_id`) REFERENCES `produtos_promocoes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `produtos_promocoes_itens_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `produtos_relacionados`
--
ALTER TABLE `produtos_relacionados`
  ADD CONSTRAINT `produtos_relacionados_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `produtos_relacionados_ibfk_2` FOREIGN KEY (`produto_relacionado_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `produtos_variacoes`
--
ALTER TABLE `produtos_variacoes`
  ADD CONSTRAINT `produtos_variacoes_ibfk_1` FOREIGN KEY (`produto_pai_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `projetos`
--
ALTER TABLE `projetos`
  ADD CONSTRAINT `projetos_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `projetos_ibfk_2` FOREIGN KEY (`responsavel_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `recursos_projeto`
--
ALTER TABLE `recursos_projeto`
  ADD CONSTRAINT `recursos_projeto_ibfk_1` FOREIGN KEY (`projeto_id`) REFERENCES `projetos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `relatorios_analytics`
--
ALTER TABLE `relatorios_analytics`
  ADD CONSTRAINT `relatorios_analytics_ibfk_1` FOREIGN KEY (`gerado_por`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `relatorios_salvos`
--
ALTER TABLE `relatorios_salvos`
  ADD CONSTRAINT `relatorios_salvos_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `report_schedules`
--
ALTER TABLE `report_schedules`
  ADD CONSTRAINT `report_schedules_ibfk_1` FOREIGN KEY (`report_id`) REFERENCES `custom_report_builder` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `report_schedules_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `respostas_pesquisa`
--
ALTER TABLE `respostas_pesquisa`
  ADD CONSTRAINT `respostas_pesquisa_ibfk_1` FOREIGN KEY (`pesquisa_id`) REFERENCES `pesquisas_satisfacao` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `respostas_pesquisa_ibfk_2` FOREIGN KEY (`pergunta_id`) REFERENCES `perguntas_pesquisa` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `respostas_pesquisa_ibfk_3` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `reward_redemptions`
--
ALTER TABLE `reward_redemptions`
  ADD CONSTRAINT `reward_redemptions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reward_redemptions_ibfk_2` FOREIGN KEY (`reward_id`) REFERENCES `rewards` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reward_redemptions_ibfk_3` FOREIGN KEY (`processed_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `riscos_projeto`
--
ALTER TABLE `riscos_projeto`
  ADD CONSTRAINT `riscos_projeto_ibfk_1` FOREIGN KEY (`projeto_id`) REFERENCES `projetos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `riscos_projeto_ibfk_2` FOREIGN KEY (`responsavel_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD CONSTRAINT `role_permissions_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_permissions_ibfk_2` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_permissions_ibfk_3` FOREIGN KEY (`granted_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `security_alerts`
--
ALTER TABLE `security_alerts`
  ADD CONSTRAINT `security_alerts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `security_alerts_ibfk_2` FOREIGN KEY (`fraud_event_id`) REFERENCES `fraud_events` (`id`),
  ADD CONSTRAINT `security_alerts_ibfk_3` FOREIGN KEY (`assigned_to`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `security_incidents`
--
ALTER TABLE `security_incidents`
  ADD CONSTRAINT `security_incidents_ibfk_1` FOREIGN KEY (`affected_user_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `security_logs`
--
ALTER TABLE `security_logs`
  ADD CONSTRAINT `security_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `security_settings`
--
ALTER TABLE `security_settings`
  ADD CONSTRAINT `security_settings_ibfk_1` FOREIGN KEY (`updated_by`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `seguranca_logs`
--
ALTER TABLE `seguranca_logs`
  ADD CONSTRAINT `seguranca_logs_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `sensor_readings`
--
ALTER TABLE `sensor_readings`
  ADD CONSTRAINT `sensor_readings_ibfk_1` FOREIGN KEY (`device_id`) REFERENCES `iot_devices` (`device_id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `servicos`
--
ALTER TABLE `servicos`
  ADD CONSTRAINT `servicos_ibfk_1` FOREIGN KEY (`categoria_servico_id`) REFERENCES `categorias_produtos` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `sessoes_ativas`
--
ALTER TABLE `sessoes_ativas`
  ADD CONSTRAINT `sessoes_ativas_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `sessoes_usuario`
--
ALTER TABLE `sessoes_usuario`
  ADD CONSTRAINT `sessoes_usuario_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `sms_campaigns`
--
ALTER TABLE `sms_campaigns`
  ADD CONSTRAINT `sms_campaigns_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `sped_contabil`
--
ALTER TABLE `sped_contabil`
  ADD CONSTRAINT `sped_contabil_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `sped_fiscal`
--
ALTER TABLE `sped_fiscal`
  ADD CONSTRAINT `sped_fiscal_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `suspicious_login_attempts`
--
ALTER TABLE `suspicious_login_attempts`
  ADD CONSTRAINT `suspicious_login_attempts_ibfk_1` FOREIGN KEY (`fraud_event_id`) REFERENCES `fraud_events` (`id`);

--
-- Restrições para tabelas `suspicious_sessions`
--
ALTER TABLE `suspicious_sessions`
  ADD CONSTRAINT `suspicious_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `tags_registros`
--
ALTER TABLE `tags_registros`
  ADD CONSTRAINT `tags_registros_ibfk_1` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `tarefas`
--
ALTER TABLE `tarefas`
  ADD CONSTRAINT `tarefas_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tarefas_ibfk_2` FOREIGN KEY (`lead_id`) REFERENCES `leads` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tarefas_ibfk_3` FOREIGN KEY (`oportunidade_id`) REFERENCES `oportunidades_venda` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tarefas_ibfk_4` FOREIGN KEY (`responsavel_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `tarefas_projeto`
--
ALTER TABLE `tarefas_projeto`
  ADD CONSTRAINT `tarefas_projeto_ibfk_1` FOREIGN KEY (`projeto_id`) REFERENCES `projetos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tarefas_projeto_ibfk_2` FOREIGN KEY (`fase_id`) REFERENCES `fases_projeto` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tarefas_projeto_ibfk_3` FOREIGN KEY (`responsavel_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `territorios_vendas`
--
ALTER TABLE `territorios_vendas`
  ADD CONSTRAINT `territorios_vendas_ibfk_1` FOREIGN KEY (`responsavel_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `timesheet`
--
ALTER TABLE `timesheet`
  ADD CONSTRAINT `timesheet_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `timesheet_ibfk_2` FOREIGN KEY (`projeto_id`) REFERENCES `projetos` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `timesheet_ibfk_3` FOREIGN KEY (`tarefa_id`) REFERENCES `tarefas_projeto` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `timesheet_ibfk_4` FOREIGN KEY (`aprovado_por`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `tokens_recuperacao`
--
ALTER TABLE `tokens_recuperacao`
  ADD CONSTRAINT `tokens_recuperacao_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `transferencias_estoque`
--
ALTER TABLE `transferencias_estoque`
  ADD CONSTRAINT `transferencias_estoque_ibfk_1` FOREIGN KEY (`usuario_origem_id`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `transferencias_estoque_ibfk_2` FOREIGN KEY (`usuario_destino_id`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `trusted_ips`
--
ALTER TABLE `trusted_ips`
  ADD CONSTRAINT `trusted_ips_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `user_badges`
--
ALTER TABLE `user_badges`
  ADD CONSTRAINT `user_badges_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_badges_ibfk_2` FOREIGN KEY (`badge_id`) REFERENCES `badges` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `user_behavior_analysis`
--
ALTER TABLE `user_behavior_analysis`
  ADD CONSTRAINT `user_behavior_analysis_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `user_behavior_analytics`
--
ALTER TABLE `user_behavior_analytics`
  ADD CONSTRAINT `user_behavior_analytics_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `user_mission_progress`
--
ALTER TABLE `user_mission_progress`
  ADD CONSTRAINT `user_mission_progress_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_mission_progress_ibfk_2` FOREIGN KEY (`mission_id`) REFERENCES `missions` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `user_points`
--
ALTER TABLE `user_points`
  ADD CONSTRAINT `user_points_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_points_ibfk_2` FOREIGN KEY (`current_level_id`) REFERENCES `user_levels` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `user_roles`
--
ALTER TABLE `user_roles`
  ADD CONSTRAINT `user_roles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_roles_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_roles_ibfk_3` FOREIGN KEY (`assigned_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `usuario_departamentos`
--
ALTER TABLE `usuario_departamentos`
  ADD CONSTRAINT `usuario_departamentos_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `usuario_departamentos_ibfk_2` FOREIGN KEY (`departamento_id`) REFERENCES `departamentos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `usuario_grupos`
--
ALTER TABLE `usuario_grupos`
  ADD CONSTRAINT `usuario_grupos_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `usuario_grupos_ibfk_2` FOREIGN KEY (`grupo_id`) REFERENCES `grupos_usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `usuario_perfis`
--
ALTER TABLE `usuario_perfis`
  ADD CONSTRAINT `usuario_perfis_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `usuario_perfis_ibfk_2` FOREIGN KEY (`perfil_id`) REFERENCES `perfis_usuario` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `veiculos`
--
ALTER TABLE `veiculos`
  ADD CONSTRAINT `veiculos_ibfk_1` FOREIGN KEY (`responsavel_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `vendas`
--
ALTER TABLE `vendas`
  ADD CONSTRAINT `vendas_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `vendas_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `vendas_detalhes`
--
ALTER TABLE `vendas_detalhes`
  ADD CONSTRAINT `vendas_detalhes_ibfk_1` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `vendas_devolucoes`
--
ALTER TABLE `vendas_devolucoes`
  ADD CONSTRAINT `vendas_devolucoes_ibfk_1` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `vendas_devolucoes_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `vendas_devolucoes_itens`
--
ALTER TABLE `vendas_devolucoes_itens`
  ADD CONSTRAINT `vendas_devolucoes_itens_ibfk_1` FOREIGN KEY (`devolucao_id`) REFERENCES `vendas_devolucoes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `vendas_devolucoes_itens_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `vendas_itens`
--
ALTER TABLE `vendas_itens`
  ADD CONSTRAINT `vendas_itens_ibfk_1` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `vendas_itens_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `vendas_pagamentos`
--
ALTER TABLE `vendas_pagamentos`
  ADD CONSTRAINT `vendas_pagamentos_ibfk_1` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `vendas_pagamentos_ibfk_2` FOREIGN KEY (`forma_pagamento_id`) REFERENCES `formas_pagamento` (`id`);

--
-- Restrições para tabelas `vendas_parcelas`
--
ALTER TABLE `vendas_parcelas`
  ADD CONSTRAINT `vendas_parcelas_ibfk_1` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `vendas_status`
--
ALTER TABLE `vendas_status`
  ADD CONSTRAINT `vendas_status_ibfk_1` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `vendas_status_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `vendas_trocas`
--
ALTER TABLE `vendas_trocas`
  ADD CONSTRAINT `vendas_trocas_ibfk_1` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `vendas_trocas_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `vendas_trocas_itens_devolvidos`
--
ALTER TABLE `vendas_trocas_itens_devolvidos`
  ADD CONSTRAINT `vendas_trocas_itens_devolvidos_ibfk_1` FOREIGN KEY (`troca_id`) REFERENCES `vendas_trocas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `vendas_trocas_itens_devolvidos_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `vendas_trocas_itens_entregues`
--
ALTER TABLE `vendas_trocas_itens_entregues`
  ADD CONSTRAINT `vendas_trocas_itens_entregues_ibfk_1` FOREIGN KEY (`troca_id`) REFERENCES `vendas_trocas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `vendas_trocas_itens_entregues_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `venda_itens`
--
ALTER TABLE `venda_itens`
  ADD CONSTRAINT `venda_itens_ibfk_1` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `venda_itens_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `viagens`
--
ALTER TABLE `viagens`
  ADD CONSTRAINT `viagens_ibfk_1` FOREIGN KEY (`veiculo_id`) REFERENCES `veiculos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `viagens_ibfk_2` FOREIGN KEY (`motorista_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `webhook_logs`
--
ALTER TABLE `webhook_logs`
  ADD CONSTRAINT `webhook_logs_ibfk_1` FOREIGN KEY (`webhook_id`) REFERENCES `webhooks` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `webhook_subscriptions`
--
ALTER TABLE `webhook_subscriptions`
  ADD CONSTRAINT `webhook_subscriptions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `workflow_steps`
--
ALTER TABLE `workflow_steps`
  ADD CONSTRAINT `workflow_steps_ibfk_1` FOREIGN KEY (`workflow_type_id`) REFERENCES `workflow_types` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
