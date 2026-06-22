--
-- PostgreSQL database dump
--

\restrict b059vuk0bU22tC8o50UNuBltilhU9hwXcaDYYVGWddrX3eLKe0Hqkyi3t6sfrsN

-- Dumped from database version 17.6
-- Dumped by pg_dump version 18.1

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: buckets; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

INSERT INTO storage.buckets (id, name, owner, created_at, updated_at, public, avif_autodetection, file_size_limit, allowed_mime_types, owner_id, type) VALUES ('empresa', 'empresa', NULL, '2026-03-15 13:39:27.240373+00', '2026-03-15 13:39:27.240373+00', true, false, NULL, NULL, NULL, 'STANDARD');
INSERT INTO storage.buckets (id, name, owner, created_at, updated_at, public, avif_autodetection, file_size_limit, allowed_mime_types, owner_id, type) VALUES ('vehicles', 'vehicles', NULL, '2026-03-14 00:52:10.53064+00', '2026-03-14 00:52:10.53064+00', true, false, 104857600, '{image/jpeg,image/webp,image/png,video/mp4,video/webm,video/quicktime}', NULL, 'STANDARD');
INSERT INTO storage.buckets (id, name, owner, created_at, updated_at, public, avif_autodetection, file_size_limit, allowed_mime_types, owner_id, type) VALUES ('website', 'website', NULL, '2026-03-26 01:29:57.573268+00', '2026-03-26 01:29:57.573268+00', true, false, NULL, NULL, NULL, 'STANDARD');
INSERT INTO storage.buckets (id, name, owner, created_at, updated_at, public, avif_autodetection, file_size_limit, allowed_mime_types, owner_id, type) VALUES ('vehicle-documents', 'vehicle-documents', NULL, '2026-04-30 02:12:11.737804+00', '2026-04-30 02:12:11.737804+00', false, false, 52428800, '{application/pdf,image/jpeg,image/png,image/webp,application/msword,application/vnd.openxmlformats-officedocument.wordprocessingml.document}', NULL, 'STANDARD');
INSERT INTO storage.buckets (id, name, owner, created_at, updated_at, public, avif_autodetection, file_size_limit, allowed_mime_types, owner_id, type) VALUES ('transaction-attachments', 'transaction-attachments', NULL, '2026-04-30 16:21:13.342201+00', '2026-04-30 16:21:13.342201+00', false, false, 52428800, '{application/pdf,image/jpeg,image/png,image/webp}', NULL, 'STANDARD');


--
-- PostgreSQL database dump complete
--

\unrestrict b059vuk0bU22tC8o50UNuBltilhU9hwXcaDYYVGWddrX3eLKe0Hqkyi3t6sfrsN

