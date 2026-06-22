drop policy if exists "Allow authenticated users to delete from vehicles bucket" on storage.objects;
create policy "Allow authenticated users to delete from vehicles bucket"
on storage.objects for delete
using ((bucket_id = 'vehicles'::text) and (auth.role() = 'authenticated'::text));

drop policy if exists "Allow authenticated users to delete from website bucket" on storage.objects;
create policy "Allow authenticated users to delete from website bucket"
on storage.objects for delete
using ((bucket_id = 'website'::text) and (auth.role() = 'authenticated'::text));

drop policy if exists "Allow authenticated users to manage vehicles bucket" on storage.objects;
create policy "Allow authenticated users to manage vehicles bucket"
on storage.objects for update
using ((bucket_id = 'vehicles'::text) and (auth.role() = 'authenticated'::text));

drop policy if exists "Allow authenticated users to modify website bucket" on storage.objects;
create policy "Allow authenticated users to modify website bucket"
on storage.objects for update
using ((bucket_id = 'website'::text) and (auth.role() = 'authenticated'::text));

drop policy if exists "Allow authenticated users to upload to vehicles bucket" on storage.objects;
create policy "Allow authenticated users to upload to vehicles bucket"
on storage.objects for insert
with check ((bucket_id = 'vehicles'::text) and (auth.role() = 'authenticated'::text));

drop policy if exists "Allow authenticated users to upload to website bucket" on storage.objects;
create policy "Allow authenticated users to upload to website bucket"
on storage.objects for insert
with check ((bucket_id = 'website'::text) and (auth.role() = 'authenticated'::text));

drop policy if exists "Allow public access to vehicles bucket" on storage.objects;
create policy "Allow public access to vehicles bucket"
on storage.objects for select
using (bucket_id = 'vehicles'::text);

drop policy if exists "Allow public access to website bucket" on storage.objects;
create policy "Allow public access to website bucket"
on storage.objects for select
using (bucket_id = 'website'::text);
