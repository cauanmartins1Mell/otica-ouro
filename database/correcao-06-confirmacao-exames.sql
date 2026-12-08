-- Preserva o vínculo existente de pós-exame.
alter table public.contatos add column if not exists exame_confirmacao_id uuid references public.exames(id);
alter table public.contatos add column if not exists exame_confirmacao_horario timestamptz;
create unique index if not exists contatos_exame_confirmacao_unique on public.contatos(exame_confirmacao_id);
create or replace function public.sincronizar_confirmacoes_exames()
returns void language plpgsql security invoker set search_path = '' as $$
declare x record;
begin
 for x in select a.* from public.exames a join public.equipe e on e.id=auth.uid() and e.ativo
 where e.papel='admin' or a.consultor_id=e.id order by a.id for update of a loop
 if x.status in ('agendado','reagendado') and x.horario between now() and now()+interval '24 hours' then
 insert into public.contatos(cliente_id,consultor_id,motivo,data_retorno,exame_confirmacao_id,exame_confirmacao_horario)
 values(x.cliente_id,x.consultor_id,'Confirmação de exame',((x.horario - interval '24 hours') at time zone 'America/Fortaleza')::date,x.id,x.horario)
 on conflict(exame_confirmacao_id) do update set data_retorno=excluded.data_retorno,status='pendente',exame_confirmacao_horario=excluded.exame_confirmacao_horario
 where contatos.exame_confirmacao_horario is distinct from excluded.exame_confirmacao_horario;
 else
 update public.contatos set status=case when x.status='confirmado' then 'exame_confirmado' else 'concluido' end
 where exame_confirmacao_id=x.id and status in ('pendente','sem_resposta','retorno_solicitado','reagendado');
 end if;
 end loop;
end $$;
revoke execute on function public.sincronizar_confirmacoes_exames() from public,anon;
grant execute on function public.sincronizar_confirmacoes_exames() to authenticated;
