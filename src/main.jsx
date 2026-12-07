import React,{useState,useEffect} from 'react';
import {createRoot} from 'react-dom/client';
import './index.css';
import './central.css';
import CRM from './CRM';
import Comercial from './Comercial';
import Agenda from './Agenda';
import AuthGate from './AuthGate';
import Contatos,{countPending} from './Contatos';
import centralImage from '../Central de Comandos em Ouro.webp';
const modules=[['contatos','Contatos do Dia',6.15,26.7],['agenda','Agenda de Exames',52.25,26.7],['crm','Clientes e CRM',6.15,46.9],['vendas','Vendas e Orçamentos',52.25,46.9],['estoque','Estoque',6.15,67.3],['relatorios','Relatórios',52.25,67.3]];
function App(){const [selected,setSelected]=useState(null);const [count,setCount]=useState(null);useEffect(()=>{if(!selected)countPending().then(({count,error})=>setCount(error?null:count))},[selected]);return selected?<main className="module"><button onClick={()=>setSelected(null)}>Voltar à Central</button><h1>{selected[1]}</h1>{selected[0]==='crm'?<CRM/>:selected[0]==='contatos'?<Contatos/>:selected[0]==='agenda'?<Agenda/>:<Comercial mode={selected[0]}/>}</main>:<main className="central"><img src={centralImage} alt="Ótica Ouro Santa Luzia — Central de Comandos"/>{modules.map(m=><button key={m[0]} aria-label={m[1]} className="hotspot" style={{left:m[2]+'%',top:m[3]+'%'}} onClick={()=>setSelected(m)}/>)}<span className="counter" aria-label="Contatos pendentes">{count??"—"}</span></main>}
createRoot(document.getElementById('root')).render(<AuthGate><App/></AuthGate>);
