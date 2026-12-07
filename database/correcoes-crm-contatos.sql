begin;
create or replace function public.sincronizar_contatos_crm() returns void language plpgsql security invoker set search_path='' as $$
declare c record;
begin
 for c in select cl.id,cl.consultor_id,cl.proximo_contato from public.clientes cl join public.equipe e on e.id=auth.uid() and e.ativo where (e.papel='admin' or cl.consultor_id=e.id) and cl.proximo_contato <= (now() at time zone 'America/Fortaleza')::date order by cl.id for update of cl loop
  if not exists(select 1 from public.contatos t where t.cliente_id=c.id and t.status in ('pendente','sem_resposta','retorno_solicitado','reagendado') and t.data_retorno=c.proximo_contato) then
   insert into public.contatos(cliente_id,consultor_id,motivo,data_retorno) values(c.id,c.consultor_id,'Acompanhamento CRM',c.proximo_contato);
  end if;
 end loop;
end $$;
create or replace function public.atualizar_contato_crm(p_id uuid,p_status text,p_data date,p_obs text) returns table(id uuid) language plpgsql security invoker set search_path='' as $$
declare t record; c record;
begin
 if p_status not in ('realizado','sem_resposta','retorno_solicitado','reagendado','exame_confirmado','concluido') then raise exception 'Status inválido'; end if;
 select * into t from public.contatos where contatos.id=p_id;
 if not found then raise exception 'Contato não localizado'; end if;
 select * into c from public.clientes where clientes.id=t.cliente_id for update;
 if not found then raise exception 'Cliente não localizado'; end if;
 update public.contatos set status=p_status,data_retorno=p_data,observacoes=p_obs where contatos.id=p_id and status in ('pendente','sem_resposta','retorno_solicitado','reagendado');
 if not found then raise exception 'Contato já atualizado ou sem permissão'; end if;
 if p_status in ('sem_resposta','retorno_solicitado','reagendado') then
  update public.clientes set proximo_contato=p_data where clientes.id=t.cliente_id;
  if not found then raise exception 'Sem permissão para sincronizar CRM'; end if;
 elsif c.proximo_contato=t.data_retorno then
  update public.clientes set proximo_contato=null where clientes.id=t.cliente_id;
  if not found then raise exception 'Sem permissão para sincronizar CRM'; end if;
 end if;
 return query select p_id;
end $$;
revoke execute on function public.sincronizar_contatos_crm() from public,anon;
revoke execute on function public.atualizar_contato_crm(uuid,text,date,text) from public,anon;
grant execute on function public.sincronizar_contatos_crm() to authenticated;
grant execute on function public.atualizar_contato_crm(uuid,text,date,text) to authenticated;
commit;