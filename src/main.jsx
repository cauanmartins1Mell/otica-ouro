import React, {useEffect,useState} from 'react';
import {createRoot} from 'react-dom/client';
import './index.css';
import {supabase} from './lib/supabase';
function App(){
 const [status,setStatus]=useState('Verificando conexão...');
 useEffect(()=>{let active=true;supabase.auth.getSession().then(async ({error})=>{if(error)throw error;const {error:healthError}=await supabase.auth.getUser();if(active)setStatus(healthError?'Sessão não autenticada; teste remoto pendente.':'Sessão autenticada.');}).catch(()=>{if(active)setStatus('Falha na verificação.');});return()=>{active=false};},[]);
 return <main className="p-6"><h1>Ótica Ouro — Ambiente técnico</h1><p role="status">{status}</p></main>;
}
createRoot(document.getElementById('root')).render(<App/>);
