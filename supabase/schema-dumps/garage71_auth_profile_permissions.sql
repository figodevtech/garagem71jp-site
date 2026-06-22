-- Replicate auth.users automation from Itamatay.
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
after insert on auth.users
for each row execute function public.new_auth_user();

drop trigger if exists on_auth_user_updated_email on auth.users;
create trigger on_auth_user_updated_email
after update of email on auth.users
for each row execute function public.update_auth_user_email();

-- Seed Administrador profile and all permissions used by Itamatay.
insert into public.profiles (name, description)
values ('Administrador', null)
on conflict (name) do update set description = excluded.description;

insert into public.permissions (module, action, slug, description)
values
  ('banners', 'create', 'banners:create', null),
  ('banners', 'delete', 'banners:delete', null),
  ('banners', 'read', 'banners:read', null),
  ('banners', 'update', 'banners:update', null),
  ('banners', 'view', 'banners:view', null),
  ('customers', 'create', 'customers:create', null),
  ('customers', 'delete', 'customers:delete', null),
  ('customers', 'read', 'customers:read', null),
  ('customers', 'update', 'customers:update', null),
  ('customers', 'view', 'customers:view', null),
  ('dashboard', 'view', 'dashboard:view', null),
  ('documents', 'create', 'documents:create', 'Criar anexos de veiculos'),
  ('documents', 'delete', 'documents:delete', 'Excluir anexos de veiculos'),
  ('documents', 'update', 'documents:update', 'Editar anexos de veiculos'),
  ('documents', 'view', 'documents:view', 'Visualizar anexos de veiculos'),
  ('finance', 'create', 'finance:create', 'Criar transacoes financeiras'),
  ('finance', 'delete', 'finance:delete', 'Excluir transacoes financeiras'),
  ('finance', 'update', 'finance:update', 'Editar transacoes financeiras'),
  ('finance', 'view', 'finance:view', 'Visualizar fluxo de caixa'),
  ('sales', 'create', 'sales:create', 'Criar vendas'),
  ('sales', 'delete', 'sales:delete', 'Cancelar vendas'),
  ('sales', 'update', 'sales:update', 'Editar vendas'),
  ('sales', 'view', 'sales:view', 'Visualizar vendas'),
  ('contas', 'update', 'settings:accounts:update', 'Conectar e remover contas externas'),
  ('contas', 'view', 'settings:accounts:view', 'Visualizar contas conectadas'),
  ('profiles', 'create', 'settings:profiles:create', null),
  ('profiles', 'delete', 'settings:profiles:delete', null),
  ('profiles', 'read', 'settings:profiles:read', null),
  ('profiles', 'update', 'settings:profiles:update', null),
  ('profiles', 'view', 'settings:profiles:view', null),
  ('site', 'update', 'settings:site:update', 'Atualizar configuracoes do site'),
  ('site', 'view', 'settings:site:view', 'Visualizar configuracoes do site'),
  ('users', 'create', 'settings:users:create', null),
  ('users', 'delete', 'settings:users:delete', null),
  ('users', 'read', 'settings:users:read', null),
  ('users', 'update', 'settings:users:update', null),
  ('users', 'view', 'settings:users:view', null),
  ('settings', 'view', 'settings:view', null),
  ('types', 'create', 'types:create', 'Criar cadastros de tipos'),
  ('types', 'delete', 'types:delete', 'Excluir cadastros de tipos'),
  ('types', 'update', 'types:update', 'Editar cadastros de tipos'),
  ('types', 'view', 'types:view', 'Visualizar cadastros de tipos'),
  ('vehicles', 'create', 'vehicles:create', null),
  ('vehicles', 'delete', 'vehicles:delete', null),
  ('vehicles', 'read', 'vehicles:read', null),
  ('vehicles', 'update', 'vehicles:update', null),
  ('vehicles', 'view', 'vehicles:view', null),
  ('website', 'view', 'website:view', null)
on conflict (slug) do update
set module = excluded.module,
    action = excluded.action,
    description = excluded.description;

insert into public.role_permissions (role_name, permission_slug)
select 'Administrador', p.slug
from public.permissions p
where not exists (
  select 1
  from public.role_permissions rp
  where rp.role_name = 'Administrador'
    and rp.permission_slug = p.slug
);
