export function mensagens(categoria,nome,ultimaCompra){
 const n=nome||'';
 const saudacao='Olá, '+n+'! Aqui é da Ótica Ouro.';
 const pares=[
 ['Desejamos um feliz aniversário e um novo ciclo de muitas alegrias!','Passando para desejar um aniversário especial. Conte sempre com nossa equipe!'],
 ['Podemos confirmar seu exame agendado?','Estamos organizando nossa agenda de exames. Você poderá comparecer no horário combinado?'],
 ['Gostaria de conversar sobre o retorno recomendado para seu exame?','Podemos ajudar a organizar seu próximo exame conforme a orientação registrada?'],
 ['Ficou alguma dúvida sobre o orçamento que apresentamos?','Gostaria de revisar as opções do seu orçamento com nossa equipe?'],
 ['Como está sua experiência com o produto recebido?','Estamos acompanhando sua satisfação. Precisa de alguma assistência?'],
 ['Faz algum tempo que não conversamos. Como podemos ajudar você?','Estamos à disposição para conhecer suas necessidades atuais. Gostaria de conversar?']
 ];
 return pares[categoria].map(m=>saudacao+' '+m);
}
export function idade(nascimento,hoje){
 if(!nascimento)return null;
 let anos=Number(hoje.slice(0,4))-Number(nascimento.slice(0,4));
 if(hoje.slice(5)<nascimento.slice(5))anos--;
 return anos>=0?anos:null;
}
export function diasEntre(a,b){
 if(!a||!b)return null;
 return Math.floor((Date.parse(b.slice(0,10)+'T00:00:00Z')-Date.parse(a.slice(0,10)+'T00:00:00Z'))/86400000);
}
