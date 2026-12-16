-- Supabase migration 20261216052456_create_private_avatar_storage
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types)
values ('avatars','avatars',false,2097152,array['image/jpeg','image/png','image/webp'])
on conflict (id) do update set public=false,file_size_limit=2097152,
 allowed_mime_types=array['image/jpeg','image/png','image/webp'];

drop policy if exists "avatar owners read own files" on storage.objects;
create policy "avatar owners read own files" on storage.objects
 for select to authenticated
 using(bucket_id='avatars' and (storage.foldername(name))[1]=(select auth.uid()::text));

drop policy if exists "avatar owners upload own files" on storage.objects;
create policy "avatar owners upload own files" on storage.objects
 for insert to authenticated
 with check(bucket_id='avatars' and (storage.foldername(name))[1]=(select auth.uid()::text));

drop policy if exists "avatar owners update own files" on storage.objects;
create policy "avatar owners update own files" on storage.objects
 for update to authenticated
 using(bucket_id='avatars' and (storage.foldername(name))[1]=(select auth.uid()::text))
 with check(bucket_id='avatars' and (storage.foldername(name))[1]=(select auth.uid()::text));

drop policy if exists "avatar owners delete own files" on storage.objects;
create policy "avatar owners delete own files" on storage.objects
 for delete to authenticated
 using(bucket_id='avatars' and (storage.foldername(name))[1]=(select auth.uid()::text));
