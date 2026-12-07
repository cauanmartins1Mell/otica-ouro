import React from 'react';
import { createRoot } from 'react-dom/client';
import './index.css';
import { supabase } from './lib/supabase';
// Tela exclusivamente técnica, não representa o layout aprovado.
function App(){return <main className="p-6"><h1>Ótica Ouro — Ambiente técnico</h1><p>{supabase ? 'Cliente Supabase configurado; conexão ainda não validada.' : 'Configuração Supabase pendente.'}</p></main>}
createRoot(document.getElementById('root')).render(<App />);
