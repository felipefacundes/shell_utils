# shellcheck shell=bash
pronomes_obliquos()
{
echo -e "
# pronomes oblíquos e pronomes pessoais do caso reto
   ${shell_color_palette[byellow_on_black]}PESSOAS VERBAIS    |    PRONOMES DO CASO RETO    |    PRONOMES DO CASO OBLÍQUO${shell_color_palette[color_off]}

${shell_color_palette[blue]}1ª pessoa do singular      ${shell_color_palette[bcyan]}Eu                            me, mim, comigo
${shell_color_palette[blue]}2ª pessoa do singular      ${shell_color_palette[bcyan]}Tu, você                      te, ti, contigo
${shell_color_palette[blue]}3ª pessoa do singular      ${shell_color_palette[bcyan]}Ele, ela                      o, a, -lo, -la, -no, -na, lhe, se, si, consigo
${shell_color_palette[blue]}1ª pessoa do plural        ${shell_color_palette[bcyan]}Nós                           nos, conosco
${shell_color_palette[blue]}2ª pessoa do plural        ${shell_color_palette[bcyan]}Vós, vocês                    vos, convosco
${shell_color_palette[blue]}3ª pessoa do plural        ${shell_color_palette[bcyan]}Eles, elas                    os, as, -los, -las, -nos, -nas, lhes, se, si, consigo${shell_color_palette[color_off]}
--------------------------------------------------------------------------------------------------------------

        ${shell_color_palette[byellow_on_black]}Pronomes pessoais retos:${shell_color_palette[color_off]}

${shell_color_palette[bred]}Exemplos:
${shell_color_palette[bold]}1. ${shell_color_palette[bcyan]}Eu${shell_color_palette[color_off]} fui aprovado em vários concursos.
${shell_color_palette[bold]}2. ${shell_color_palette[bcyan]}Ele${shell_color_palette[color_off]} é um excelente aluno.
${shell_color_palette[bold]}3. ${shell_color_palette[bcyan]}Elas${shell_color_palette[color_off]} foram promovidas no trabalho.
${shell_color_palette[bold]}4. ${shell_color_palette[bcyan]}Nós${shell_color_palette[color_off]} tivemos um ótimo desempenho na prova.

${shell_color_palette[byellow_on_black]}Pronomes pessoais oblíquos tônicos:${shell_color_palette[color_off]}

${shell_color_palette[bred]}Exemplos${shell_color_palette[color_off]}:

1. Estão ${shell_color_palette[bcyan]}comigo${shell_color_palette[color_off]} os seus livros.
2. gostaria de falar ${shell_color_palette[bcyan]}contigo${shell_color_palette[color_off]}.
3. Paulo foi ${shell_color_palette[bcyan]}conosco${shell_color_palette[color_off]} ao cinema.
4. Vou entregar um livro para ${shell_color_palette[bcyan]}ti${shell_color_palette[color_off]}.
5. Comprei um livro para ${shell_color_palette[bcyan]}mim${shell_color_palette[color_off]}.

${shell_color_palette[byellow_on_black]}Pronomes pessoais oblíquos átonos${shell_color_palette[color_off]}

${shell_color_palette[bred]}Exemplos${shell_color_palette[color_off]}:

${shell_color_palette[bgreen]}1. Diga-${shell_color_palette[bcyan]}me ${shell_color_palette[bgreen]}o que aconteceu.

${shell_color_palette[bcyan]}O pronome ${shell_color_palette[bred]}“me” ${shell_color_palette[bcyan]}está se referindo à ${shell_color_palette[bred]}1ª pessoa do singular “eu”

${shell_color_palette[bcyan]}A frase poderia ser reescrita da seguinte forma:${shell_color_palette[color_off]}
Diga para ${shell_color_palette[bcyan]}mim${shell_color_palette[color_off]} o que aconteceu.

${shell_color_palette[bgreen]}2. Gostaria de ${shell_color_palette[bcyan]}te ${shell_color_palette[bgreen]}falar algo.

${shell_color_palette[bcyan]}O pronome ${shell_color_palette[bred]}“te” ${shell_color_palette[bcyan]}está se referindo à ${shell_color_palette[bred]}2º pessoa do singular “tu”${shell_color_palette[color_off]}

${shell_color_palette[bcyan]}A frase poderia ser reescrita da seguinte forma:${shell_color_palette[color_off]}
Gostaria de falar algo para ${shell_color_palette[bcyan]}ti${shell_color_palette[color_off]}.

${shell_color_palette[bgreen]}3. Encontramo-${shell_color_palette[bcyan]}nos ${shell_color_palette[bgreen]}com nossos amigos.

${shell_color_palette[bcyan]}O pronome ${shell_color_palette[bred]}“nos” ${shell_color_palette[bcyan]}está se referindo à ${shell_color_palette[bred]}1º pessoa do plural “nós”

${shell_color_palette[bcyan]}A frase poderia ser reescrita da seguinte forma:
${shell_color_palette[bcyan]}Nós${shell_color_palette[color_off]} encontramos os nossos amigos.

${shell_color_palette[bgreen]}4. Ao Pedro, dei-${shell_color_palette[bcyan]}lhe ${shell_color_palette[bgreen]}um conselho.

${shell_color_palette[bcyan]}O pronome ${shell_color_palette[bred]}“lhe” ${shell_color_palette[bcyan]}está se referindo ao ${shell_color_palette[bred]}substantivo Pedro, 3º pessoa do singular${shell_color_palette[color_off]}

${shell_color_palette[bgreen]}5. Os amigos, devo encontrá${shell_color_palette[bcyan]}-los ${shell_color_palette[bgreen]}ainda hoje.

${shell_color_palette[bcyan]}O pronome ${shell_color_palette[bred]}“-los” ${shell_color_palette[bcyan]}está se referindo ao ${shell_color_palette[bred]}substantivo amigos, 3º pessoa do plural${shell_color_palette[color_off]}

${shell_color_palette[bred]}Pronome pessoal ${shell_color_palette[bblue]}EU
${shell_color_palette[bcyan]}Usado antes de verbos com a função de conjugá-los.

${shell_color_palette[bred]}Exemplos${shell_color_palette[color_off]}:

1. Este é um lanche para ${shell_color_palette[bcyan]}eu comer${shell_color_palette[color_off]}.
2. Você e ${shell_color_palette[bcyan]}eu fizemos${shell_color_palette[color_off]} a tarefa.
3. ${shell_color_palette[bcyan]}Eu${shell_color_palette[color_off]} e você ${shell_color_palette[bcyan]}fizemos${shell_color_palette[color_off]} a tarefa.
4. ${shell_color_palette[bcyan]}Fizemos${shell_color_palette[color_off]} a tarefa, ${shell_color_palette[bcyan]}eu${shell_color_palette[color_off]} e você.
5. ${shell_color_palette[bcyan]}Fizemos${shell_color_palette[color_off]} a tarefa, você e ${shell_color_palette[bcyan]}eu${shell_color_palette[color_off]}.

${shell_color_palette[bred]}Pronome pessoal ${shell_color_palette[bblue]}MIM

${shell_color_palette[bcyan]}Usado em três situações:

${shell_color_palette[bblue]}1. Final de períodos. ${shell_color_palette[bred]}Exemplo:${shell_color_palette[color_off]} ${shell_color_palette[bold]}Comprei um livro para ${shell_color_palette[bcyan]}mim${shell_color_palette[color_off]}.
${shell_color_palette[bblue]}2. Antes de vírgula. ${shell_color_palette[bred]}Exemplo:${shell_color_palette[color_off]} ${shell_color_palette[bold]}Para ${shell_color_palette[bcyan]}mim${shell_color_palette[color_off]}${shell_color_palette[bold]}, estudar é bem tranquilo.
${shell_color_palette[bblue]}3. Antes ou depois da conjunção ${shell_color_palette[bred]}“e”.

${shell_color_palette[bred]}Exemplos${shell_color_palette[color_off]}:
Há um obstáculo entre ${shell_color_palette[bcyan]}mim e${shell_color_palette[color_off]} você/ti.
Há um obstáculo entre você/ti ${shell_color_palette[bcyan]}e mim${shell_color_palette[color_off]}.

${shell_color_palette[byellow_on_black]}Uso dos pronomes COM NÓS e CONOSCO${shell_color_palette[color_off]}

${shell_color_palette[bgreen]}COM NÓS

A expressão ${shell_color_palette[bgreen]}COM NÓS${shell_color_palette[color_off]} poderá ser usada sempre quando estiver seguida de ${shell_color_palette[bcyan]}numeral${shell_color_palette[color_off]} ou dos
termos ${shell_color_palette[bcyan]}todos(as), próprios(as)${shell_color_palette[color_off]} e ${shell_color_palette[bcyan]}mesmos(as)${shell_color_palette[color_off]}.

${shell_color_palette[bred]}Exemplos${shell_color_palette[color_off]}:

1. Estão falando ${shell_color_palette[bold]}com nós ${shell_color_palette[bcyan]}dois${shell_color_palette[color_off]}.
2. Falaram ${shell_color_palette[bold]}com nós ${shell_color_palette[bcyan]}todos${shell_color_palette[color_off]}.
3. Ele falou ${shell_color_palette[bold]}com nós ${shell_color_palette[bcyan]}próprios${shell_color_palette[color_off]} sobre o caso.
4, Ele falou ${shell_color_palette[bold]}com nós ${shell_color_palette[bcyan]}mesmos${shell_color_palette[color_off]}.

${shell_color_palette[bgreen]}CONOSCO${shell_color_palette[color_off]}

Trata-se de uma contração de ${shell_color_palette[bgreen]}COM NÓS${shell_color_palette[color_off]} e é utilizada no ${shell_color_palette[byellow]}final de períodos${shell_color_palette[color_off]} ou quando ${shell_color_palette[byellow]}NÃO${shell_color_palette[color_off]}
houver qualquer uma das referências como ${shell_color_palette[bcyan]}numerais, todo(s), próprio(s)${shell_color_palette[color_off]} e ${shell_color_palette[bcyan]}mesmo(as)${shell_color_palette[color_off]}.

${shell_color_palette[bred]}Exemplos${shell_color_palette[color_off]}:

1. Eles estão ${shell_color_palette[bcyan]}conosco${shell_color_palette[color_off]}.
2. Querem falar ${shell_color_palette[bcyan]}conosco${shell_color_palette[color_off]}, portanto é melhor que vocês saiam da sala.
3. As crianças foram ${shell_color_palette[bcyan]}conosco${shell_color_palette[color_off]} à festa.

${shell_color_palette[bgreen]}1. Frases com os pronomes EU ou MIM${shell_color_palette[color_off]}:

A) Este presente é para ${shell_color_palette[bcyan]}mim${shell_color_palette[color_off]}?
B) Preciso de dinheiro para ${shell_color_palette[bcyan]}eu${shell_color_palette[color_off]} comprar aquele carro.
C) Falta uma semana para ${shell_color_palette[bcyan]}eu${shell_color_palette[color_off]} viajar.
D) Comprei doces para ${shell_color_palette[bcyan]}mim${shell_color_palette[color_off]}.
E) Eles saíram antes de ${shell_color_palette[bcyan]}mim${shell_color_palette[color_off]}.

-------------------------------------------------
${shell_color_palette[bgreen]}Levando em consideração os aspectos linguísticos:

${shell_color_palette[bblue]}1. Na frase${shell_color_palette[color_off]} ${shell_color_palette[byellow]}- Para mim, estudar é muito valioso — ${shell_color_palette[bcyan]}o pronome ${shell_color_palette[bred]}“mim” ${shell_color_palette[bcyan]}foi corretamente empregado${shell_color_palette[color_off]}
pois, uma vez que que ${shell_color_palette[bcyan]}há vírgula pondo fim ao período${shell_color_palette[color_off]}, o sentido é o mesmo que se ${shell_color_palette[bcyan]}invertesse a frase${shell_color_palette[color_off]}.
Deste modo: ${shell_color_palette[byellow]}“Estudar é muito valioso para mim”${shell_color_palette[color_off]}. Sendo assim, é como se ${shell_color_palette[bred]}“mim” ${shell_color_palette[bgreen]}NÃO${shell_color_palette[color_off]} estivesse antes do verbo.

${shell_color_palette[bblue]}2. A expressão ${shell_color_palette[bred]}“com nós”${shell_color_palette[color_off]} ${shell_color_palette[bold]}em${shell_color_palette[color_off]} — Naquela tarde, todos encontraram ${shell_color_palette[bcyan]}com nós${shell_color_palette[color_off]} — deverá ser
substituída por ${shell_color_palette[bred]}“conosco”${shell_color_palette[color_off]}.

" | less -R -i
}

# Uso da vírgula
virgula()
{
echo "
# Site explicando sobre o uso da vírgula.
"
xdg-open 'https://funag.gov.br/manual/index.php?title=V%C3%ADrgula'
}

#
pronomes_relativos()
{
echo -e "
# Pronomes relativos
${shell_color_palette[bgreen]}A opção cuja frase apresenta um pronome relativo.${shell_color_palette[color_off]}

A) O povo tem necessidade de que haja paz.
B) É preciso que você se esforce mais.
C) Insistimos em que você fique para o jantar.
D) Todos pediram que a festa fosse adiada.
${shell_color_palette[bcyan]}E) Encontrei o livro de que você gostou.${shell_color_palette[color_off]}

Pois, nitidamente, na opção ${shell_color_palette[bcyan]}“E”${shell_color_palette[color_off]}, ${shell_color_palette[bred]}“de que”${shell_color_palette[color_off]} pode ser substituído por ${shell_color_palette[bred]}“o qual”${shell_color_palette[color_off]} ou ${shell_color_palette[bred]}“do qual”${shell_color_palette[color_off]}.

" | less -R -i
}
#
pronomes_relativos_ou_interrogativos()
{
echo -e "
# Pronomes relativos ou interrogativos
${shell_color_palette[bred]}Como não confundir os pronomes relativos com os interrogativos?${shell_color_palette[color_off]}

Os termos ${shell_color_palette[bcyan]}que, quem, qual, quais, quanto(s) e quanta(s)${shell_color_palette[color_off]} podem ser classificados tanto
como ${shell_color_palette[bblue]}pronomes relativos${shell_color_palette[color_off]}, quanto como ${shell_color_palette[bblue]}pronomes indefinidos${shell_color_palette[color_off]}. A principal diferença é que os
${shell_color_palette[bblue]}pronomes relativos${shell_color_palette[color_off]} nunca poderão aparecer no início de uma frase, ao contrário dos
${shell_color_palette[bblue]}interrogativos${shell_color_palette[color_off]}, que podem ser usados no início de uma frase como ${shell_color_palette[bblue]}interrogativa direta${shell_color_palette[color_off]}.

Porém, os ${shell_color_palette[bblue]}pronomes interrogativos${shell_color_palette[color_off]} podem aparecer no interior de uma frase
${shell_color_palette[bblue]}(interrogativa indireta)${shell_color_palette[color_off]}, assim como os ${shell_color_palette[bblue]}relativos${shell_color_palette[color_off]}. Nesse caso, é preciso avaliar o contexto em
que essas palavras foram empregadas, pois os ${shell_color_palette[bblue]}relativos${shell_color_palette[color_off]} sempre terão um substantivo
anteposto ao qual farão referência.

Por outro lado, os ${shell_color_palette[bblue]}pronomes interrogativos${shell_color_palette[color_off]} NÃO substituem substantivos, além de
serem empregados em frases que denotam ${shell_color_palette[bblue]}questionamentos${shell_color_palette[color_off]}.

${shell_color_palette[bblue]}Pronomes indefinidos. ${ugreen}Variáveis${shell_color_palette[color_off]}: ${shell_color_palette[bcyan]}algum/alguma/alguns, nenhum/nenhuma/nenhuns, todo/toda/todos, muito/muita/muitos,
${shell_color_palette[bcyan]}pouco/pouca/poucos, vário/vária/vários, tanto/tanta/tantos, outro/outra/outros, quanto/quanta/quantos, qualquer/quaisquer.\n
${shell_color_palette[bold]}${ugreen}Invariáveis${shell_color_palette[color_off]}: ${shell_color_palette[bcyan]}alguém, ninguém, outrem, tudo, nada, algo, cada.${shell_color_palette[color_off]}\n" | less -R -i
}

# Remetente e destinatario
remetente_destinatario()
{
echo -e "
# Remetente ou destinatário
${shell_color_palette[bold]}O lado que possui a aba para fechar é onde se deve preencher os dados do ${shell_color_palette[bblue]}remetente ${shell_color_palette[bcyan]}(dados de quem está enviando).\n${shell_color_palette[color_off]}
${shell_color_palette[bold]}E o lado completamente liso é onde se deve preencher os dados do ${shell_color_palette[bblue]}destinatário ${shell_color_palette[bcyan]}(quem vai receber o envelope).${shell_color_palette[color_off]}\n" | less -R -i
}

alface() {
echo "
# “O alface” ou “a alface”?

Contudo, essa regra não se aplica à palavra alface, que tem gênero feminino definido.
Portanto, a maneira correta de escrever ou falar é “a alface”.

Alface é um substantivo feminino, logo, diz-se a alface. A dúvida acerca do gênero dessa palavra surge, sobretudo,
porque ela termina em “e”, não possuindo vogal final que marque o feminino (a) ou o masculino (o).

Na língua portuguesa existem muitas palavras terminadas em -e que apresentam a mesma forma no masculino e no feminino,
como o cliente/a cliente, o agente/a agente, o estudante/a estudante,… Contudo, essa regra não se aplica à palavra alface,
que tem gênero feminino definido. A utilização da palavra alface no masculino também sofre influência da designação
do conjunto das suas folhas, o pé de alface.

Para não errar, fique atento aos exemplos a seguir:

   > Esta alface está muito bonita.
   > Este pé de alface parece ótimo.

Adaptado de: http://duvidas.dicio.com.br/o-alface-ou-a-alface/
" | less -R -i
}

pronomes_demonstrativos()
{
echo -e "
# Pronomes demonstrativos - esse, este e aquele
${shell_color_palette[bred]}Pronomes Demonstrativos${shell_color_palette[color_off]}

${ugreen}Invariáveis${shell_color_palette[color_off]}: ${shell_color_palette[bcyan]}Isto, Isso, Aquilo

${ugreen}Variáveis${shell_color_palette[color_off]}: ${shell_color_palette[bcyan]}Este Estes Esta Estas
           Esse Esses Essa Essas
           Aquele Aqueles Aquela Aquelas${shell_color_palette[color_off]}

Os pronomes demonstrativos são termos que fazem referência a ${shell_color_palette[bred]}elementos${shell_color_palette[color_off]}, levando-se
em consideração o ${shell_color_palette[bred]}espaço${shell_color_palette[color_off]} ou o ${shell_color_palette[bred]}tempo${shell_color_palette[color_off]} em que esses elementos foram empregados em um
${shell_color_palette[bred]}contexto${shell_color_palette[color_off]}.

${shell_color_palette[bgreen]}Levando-se em consideração o espaço${shell_color_palette[color_off]}:

${shell_color_palette[bred]}Exemplos${shell_color_palette[color_off]}:
a) Comprei ${shell_color_palette[bcyan]}este${shell_color_palette[color_off]} livro. ${shell_color_palette[bcyan]}(Aqui perto)${shell_color_palette[color_off]}
b) Comprei ${shell_color_palette[bcyan]}aquele${shell_color_palette[color_off]} livro. ${shell_color_palette[bcyan]}(Lá longe)${shell_color_palette[color_off]}

${shell_color_palette[bgreen]}Levando-se em consideração o tempo${shell_color_palette[color_off]}:

${shell_color_palette[bred]}Exemplos${shell_color_palette[color_off]}:
a) ${shell_color_palette[bcyan]}Este${shell_color_palette[color_off]} mês está sendo o melhor para nós. ${shell_color_palette[bcyan]}(Refere-se ao presente mês)${shell_color_palette[color_off]}
b) ${shell_color_palette[bcyan]}Aquele${shell_color_palette[color_off]} mês foi o melhor para nós. ${shell_color_palette[bcyan]}(Refere-se a um mês passado mais distante)${shell_color_palette[color_off]}
c) ${shell_color_palette[bcyan]}Esse${shell_color_palette[color_off]} mês foi o melhor para nós. ${shell_color_palette[bcyan]}(Refere-se a um mês passado mais próximo)${shell_color_palette[color_off]}

${shell_color_palette[bgreen]}Quando são usados como referentes${shell_color_palette[color_off]}:

a) ${shell_color_palette[bblue]}João${shell_color_palette[color_off]}, ${shell_color_palette[bcyan]}Pedro${shell_color_palette[color_off]} e ${shell_color_palette[byellow]}Juliana${shell_color_palette[color_off]} saíram da sala. ${shell_color_palette[byellow]}Esta${shell_color_palette[color_off]} foi para casa, ${shell_color_palette[bblue]}aquele${shell_color_palette[color_off]} foi ao clube e ${shell_color_palette[bcyan]}esse${shell_color_palette[color_off]} foi à
biblioteca.

O pronome ${shell_color_palette[bred]}Esta${shell_color_palette[color_off]} faz referência ao substantivo mais próximo do final do período ${shell_color_palette[bred]}Juliana${shell_color_palette[color_off]}. O
pronome ${shell_color_palette[bred]}aquele${shell_color_palette[color_off]} tem como referente ${shell_color_palette[bred]}João${shell_color_palette[color_off]}, que é o substantivo mais distante do final do
período. E, por fim, o pronome ${shell_color_palette[bred]}esse${shell_color_palette[color_off]} faz referência ao substantivo intermediário ${shell_color_palette[bred]}Pedro${shell_color_palette[color_off]}.

b) ${shell_color_palette[bblue]}João${shell_color_palette[color_off]}, ${shell_color_palette[bcyan]}Pedro, Juliana${shell_color_palette[color_off]} e ${shell_color_palette[byellow]}Cláudia${shell_color_palette[color_off]} saíram da sala. ${shell_color_palette[byellow]}Esta${shell_color_palette[color_off]} foi para casa, ${shell_color_palette[bblue]}aquele${shell_color_palette[color_off]} foi ao clube e ${shell_color_palette[bcyan]}esses${shell_color_palette[color_off]} foram ao cinema.

O pronome ${shell_color_palette[bred]}Esta${shell_color_palette[color_off]} faz referência ao substantivo mais próximo do final do período ${shell_color_palette[bred]}Cláudia${shell_color_palette[color_off]}. O
pronome ${shell_color_palette[bred]}aquele${shell_color_palette[color_off]} tem como referente ${shell_color_palette[bred]}João${shell_color_palette[color_off]}, que é o substantivo mais distante do final do
período. E, por fim, o pronome ${shell_color_palette[bred]}esses${shell_color_palette[color_off]} faz referência aos substantivos intermediários ${shell_color_palette[bred]}Pedro e Juliana${shell_color_palette[color_off]}.

${shell_color_palette[bold]}Além desses, também são considerados pronomes demonstrativos${shell_color_palette[color_off]}:

\tOs termos ${shell_color_palette[bred]}“o”, “a”, “os”, “as”.${shell_color_palette[color_off]}

Quando acompanhados do pronome ${shell_color_palette[bred]}“que”${shell_color_palette[color_off]} ou da preposição ${shell_color_palette[bred]}“de”${shell_color_palette[color_off]}, podendo ser substituídos
por ${shell_color_palette[bred]}isto, isso, aquele(s), aquela(s).${shell_color_palette[color_off]}

${shell_color_palette[bold]}Acompanhados com o pronome “que”. Exemplos${shell_color_palette[color_off]}:

a) ${shell_color_palette[bcyan]}O ${shell_color_palette[bred]}que${shell_color_palette[color_off]} ela me contou ontem aconteceu agora.
${shell_color_palette[bcyan]}Aquilo ${shell_color_palette[bred]}que${shell_color_palette[color_off]} ela me contou ontem aconteceu agora.

b) Gostaria de falar com ${shell_color_palette[bcyan]}o ${shell_color_palette[bred]}que${shell_color_palette[color_off]} está no guichê quatro.
Gostaria de falar com ${shell_color_palette[bcyan]}aquele ${shell_color_palette[bred]}que${shell_color_palette[color_off]} está no guichê quatro.

c) Gostaria de falar com ${shell_color_palette[bcyan]}a ${shell_color_palette[bred]}que${shell_color_palette[color_off]} está no guichê quatro.
Gostaria de falar com ${shell_color_palette[bcyan]}aquela ${shell_color_palette[bred]}que${shell_color_palette[color_off]} está no guichê quatro.

d) Gostaria de falar com ${shell_color_palette[bcyan]}os ${shell_color_palette[bred]}que${shell_color_palette[color_off]} estão na sala de aula.
Gostaria de falar com ${shell_color_palette[bcyan]}aqueles ${shell_color_palette[bred]}que${shell_color_palette[color_off]} estão na sala de aula.

${shell_color_palette[bold]}Acompanhados com a preposição “de”. Exemplos${shell_color_palette[color_off]}:

a) ${shell_color_palette[bcyan]}O ${shell_color_palette[bred]}de${shell_color_palette[color_off]} camisa azul é meu irmão.
${shell_color_palette[bcyan]}Aquele ${shell_color_palette[bred]}de${shell_color_palette[color_off]} camisa azul é meu irmão.

b) ${shell_color_palette[bcyan]}A ${shell_color_palette[bred]}de${shell_color_palette[color_off]} cabelos amarrados chegou agora.
${shell_color_palette[bcyan]}Aquela ${shell_color_palette[bred]}de${shell_color_palette[color_off]} cabelos amarrados chegou agora.

c) Observe ${shell_color_palette[bcyan]}os ${shell_color_palette[bred]}de${shell_color_palette[color_off]} uniforme! São os atletas do clube.
Observe aqueles ${shell_color_palette[bred]}de${shell_color_palette[color_off]} uniforme! São os atletas do clube.

d) Você viu ${shell_color_palette[bcyan]}as ${shell_color_palette[bred]}de${shell_color_palette[color_off]} vestidos semelhantes? Foram aprovadas no concurso.
Você viu ${shell_color_palette[bcyan]}aquelas ${shell_color_palette[bred]}de${shell_color_palette[color_off]} vestidos semelhantes? Foram aprovadas no concurso.

${shell_color_palette[bgreen]}Além desses, também são considerados pronomes demonstrativos${shell_color_palette[color_off]}:

${shell_color_palette[bold]}Os termos ${shell_color_palette[bred]}“mesmo(s)”, “mesma(s)”${shell_color_palette[color_off]} ${shell_color_palette[bold]}e ${shell_color_palette[bred]}“próprio(s)”, “própria(s)${shell_color_palette[color_off]} ${shell_color_palette[bold]}quando reforçam
${shell_color_palette[bred]}pronomes pessoais retos${shell_color_palette[color_off]} ${shell_color_palette[bold]}ou fazem referência a algo expresso anteriormente.${shell_color_palette[color_off]}

\t${shell_color_palette[bold]}Exemplos${shell_color_palette[color_off]}:

a) Eu ${shell_color_palette[bred]}mesmo / próprio${shell_color_palette[color_off]} conversei com ela agora há pouco.
b) Ela ${shell_color_palette[bred]}mesma / própria${shell_color_palette[color_off]} abriu o portão para você.
c) Elas ${shell_color_palette[bred]}mesmas / próprias${shell_color_palette[color_off]} reuniram a turma.
d) Nós ${shell_color_palette[bred]}mesmos / próprios${shell_color_palette[color_off]} fizemos a ligação elétrica da casa.

Nesses exemplos, os pronomes demonstrativos ${shell_color_palette[bred]}mesmo(a), mesmos(as), próprio(a),
${shell_color_palette[bred]}próprios(as)${shell_color_palette[color_off]} concordam, em ${shell_color_palette[bcyan]}número${shell_color_palette[color_off]} e em ${shell_color_palette[bcyan]}gênero${shell_color_palette[color_off]} com a pessoa gramatical representada
pelos pronomes pessoais retos ${shell_color_palette[bred]}eu, tu, ele(a), nós, vós, eles(as).${shell_color_palette[color_off]}

${shell_color_palette[bgreen]}Além desses, também são considerados pronomes demonstrativos${shell_color_palette[color_off]}:


Os termos ${shell_color_palette[bred]}“tal”, “tais”, “semelhante(s)”${shell_color_palette[color_off]}, quando equivalem a ${shell_color_palette[bred]}esse(s), essa(s), aquele(s), “aquela(s)”.${shell_color_palette[color_off]}

\t${shell_color_palette[bold]}Exemplos${shell_color_palette[color_off]}:

a) Os livros foram entregues aos alunos. ${shell_color_palette[bcyan]}Tais (Esses)${shell_color_palette[color_off]} livros encontram-se na biblioteca.
b) O mundo vive atualmente uma reclusão. ${shell_color_palette[bcyan]}Semelhante (Essa)${shell_color_palette[color_off]} situação também já ocorreu.

------------------------------------------------------------------
${shell_color_palette[bgreen]}A alternativa que completa, correta e respectivamente as lacunas do texto${shell_color_palette[color_off]}:

${shell_color_palette[bold]}Por gentileza, pegue ___ caneca que está aí perto de você; ___ aqui é muito pequena e
${shell_color_palette[bold]}___ que está lá na casa da Isabel ainda não me foi devolvida.${shell_color_palette[color_off]}

a) aquela, esta, essa
b) esta, esta, aquela
${shell_color_palette[bcyan]}c) essa, esta, aquela${shell_color_palette[color_off]}
d) essa, essa, aquela
e) aquela, essa, esta

${shell_color_palette[bgreen]}Resposta:   ${shell_color_palette[bred]}“Essa”${shell_color_palette[color_off]}, está longe do emissor e perto do receptor.
            ${shell_color_palette[bred]}“Esta”${shell_color_palette[color_off]}, está próximo do emissor e longe do receptor.
            ${shell_color_palette[bred]}“Aquela”${shell_color_palette[color_off]}, está longe tanto do emissor quanto do receptor.

${shell_color_palette[bgreen]}Legenda: ${shell_color_palette[bcyan]} Emissor${shell_color_palette[color_off]}, é quem fala. ${shell_color_palette[bcyan]}Receptor${shell_color_palette[color_off]}, aquele que recebe a mensagem.

" | less -R -i
}

pronomes_indefinidos()
{
echo -e "
# Pronomes indefinidos
${shell_color_palette[byellow_on_black]}Pronomes Indefinidos${shell_color_palette[color_off]}

${shell_color_palette[bcyan]}Os pronomes indefinidos fazem referência a ${shell_color_palette[bred]}substantivos de uma forma ${shell_color_palette[bred]}imprecisa ${shell_color_palette[bcyan]}ou ${shell_color_palette[bred]}genérica.

${shell_color_palette[bblue]}Esses pronomes podem ser:

${shell_color_palette[bred]}Variáveis:${shell_color_palette[color_off]} Podem sofrer flexão de gênero e número

${shell_color_palette[bred]}Invariáveis:${shell_color_palette[color_off]} NÃO sofrem flexão de gênero e número


                                ${shell_color_palette[byellow_on_black]}Variáveis${shell_color_palette[color_off]}                                       |    ${shell_color_palette[byellow_on_black]}Invariáveis${shell_color_palette[color_off]}
                                                                                |
${shell_color_palette[bred_on_black]}Masculino singular | Masculino plural | Feminino singular | Feminino plural${shell_color_palette[color_off]}     |
                                                                                |
    ${shell_color_palette[bcyan]}algum                alguns              alguma            algumas${shell_color_palette[color_off]}          |      ${shell_color_palette[bcyan]}alguém${shell_color_palette[color_off]}
    ${shell_color_palette[bcyan]}nenhum               nenhuns             nenhuma           nenhumas${shell_color_palette[color_off]}         |      ${shell_color_palette[bcyan]}ninguém${shell_color_palette[color_off]}
    ${shell_color_palette[bcyan]}todo                 todos               toda              todas${shell_color_palette[color_off]}            |      ${shell_color_palette[bcyan]}outrem${shell_color_palette[color_off]}
    ${shell_color_palette[bcyan]}muito                muitos              muita             muitas${shell_color_palette[color_off]}           |      ${shell_color_palette[bcyan]}tudo${shell_color_palette[color_off]}
    ${shell_color_palette[bcyan]}pouco                poucos              pouca             poucas${shell_color_palette[color_off]}           |      ${shell_color_palette[bcyan]}nada${shell_color_palette[color_off]}
    ${shell_color_palette[bcyan]}vário                vários              vária             várias${shell_color_palette[color_off]}           |      ${shell_color_palette[bcyan]}algo${shell_color_palette[color_off]}
    ${shell_color_palette[bcyan]}tanto                tantos              tanta             tantas${shell_color_palette[color_off]}           |      ${shell_color_palette[bcyan]}cada${shell_color_palette[color_off]}
    ${shell_color_palette[bcyan]}outro                outros              outra             outras${shell_color_palette[color_off]}           |
    ${shell_color_palette[bcyan]}quanto               quantos             quanta            quantas${shell_color_palette[color_off]}          |
                                                                                |
                        ${shell_color_palette[bcyan]}qualquer    quaisquer${shell_color_palette[color_off]}                                   |


\t\t${shell_color_palette[bold]}${ured}Observação${shell_color_palette[color_off]}

${shell_color_palette[bold]}1. O pronome indefinido ${shell_color_palette[bred]}“algum”${shell_color_palette[color_off]} ${shell_color_palette[bold]}ou ${shell_color_palette[bred]}“alguma”${shell_color_palette[color_off]}${shell_color_palette[bold]}, quando usado após o substantivo a que se
${shell_color_palette[bold]}referir, terá sentido negativo.

${shell_color_palette[bred]}Exemplos:${shell_color_palette[color_off]}
a) Livro ${shell_color_palette[bcyan]}algum${shell_color_palette[color_off]} é melhor que Dom Casmurro.
b) ${shell_color_palette[bcyan]}Nenhum${shell_color_palette[color_off]} livro é melhor que Dom Casmurro.

${shell_color_palette[bold]}2. Quando pronome indefinido ${shell_color_palette[bred]}“certo(s)” ${shell_color_palette[bold]}ou ${shell_color_palette[bred]}“certa(s)”${shell_color_palette[color_off]}${shell_color_palette[bold]}, aparecer antes de um substantivo,
${shell_color_palette[bold]}assumirá o sentido de pronome indefinido.

${shell_color_palette[bred]}Exemplos:${shell_color_palette[color_off]}
a) ${shell_color_palette[bcyan]}Certas${shell_color_palette[color_off]} palavras podem ofender.
b) ${shell_color_palette[bcyan]}Algumas${shell_color_palette[color_off]} palavras podem ofender.

${shell_color_palette[bold]}3. O pronome indefinido ${shell_color_palette[bred]}“certo(s)”${shell_color_palette[color_off]} ${shell_color_palette[bold]}ou ${shell_color_palette[bred]}“certa(s)”${shell_color_palette[color_off]}${shell_color_palette[bold]}, quando usado depois de um substantivo,
${shell_color_palette[bold]}será classificado como adijetivo.

${shell_color_palette[bred]}Exemplo:${shell_color_palette[color_off]}

\t\t${shell_color_palette[bold]}Encontramos a palavra ${shell_color_palette[bred]}certa${shell_color_palette[color_off]} ${shell_color_palette[bold]}para demonstrar o que houve.${shell_color_palette[color_off]}
O pronome ${shell_color_palette[bred]}“certa”${shell_color_palette[color_off]} atribuindo uma característica ou qualidade ao substantivo “palavra”


\t\t\t${shell_color_palette[bred]}Sentido dos pronomes indefinidos

\t\t${shell_color_palette[bcyan]}Algum / Alguém / Algo${shell_color_palette[color_off]} — ${shell_color_palette[bold]}Sentido afirmativo${shell_color_palette[color_off]}
\t\t${shell_color_palette[bcyan]}Todo / Tudo${shell_color_palette[color_off]} — ${shell_color_palette[bold]}Sentido de totalidade afirmativa${shell_color_palette[color_off]}

\t\t${shell_color_palette[bcyan]}Nenhum / Nada / Ninguém${shell_color_palette[color_off]} — ${shell_color_palette[bold]}Sentido de totalidade negativa${shell_color_palette[color_off]}

\t\t${shell_color_palette[bcyan]}Alguém / Ninguém${shell_color_palette[color_off]} — ${shell_color_palette[bold]}Referem-se à pessoa${shell_color_palette[color_off]}
\t\t${shell_color_palette[bcyan]}Algo / Nada${shell_color_palette[color_off]} — ${shell_color_palette[bold]}Referem-se à coisa${shell_color_palette[color_off]}

\t\t${shell_color_palette[bcyan]}Certo${shell_color_palette[color_off]} — ${shell_color_palette[bold]}Particulariza algo${shell_color_palette[color_off]}
\t\t${shell_color_palette[bcyan]}Qualquer${shell_color_palette[color_off]} — ${shell_color_palette[bold]}Generaliza algo${shell_color_palette[color_off]}


${shell_color_palette[bold]}---------------------------------------------------------------------------
${shell_color_palette[bgreen]}1. A opção em que a palavra “certo” é classificada como pronome indefinido.${shell_color_palette[color_off]}

a) Esse caminho não é certo.
${shell_color_palette[bcyan]}b) Certo convidado está chegando para a festa.${shell_color_palette[color_off]}
c) Você escolheu o assunto certo.
d) Você já largou o certo pelo duvidoso?
e) Isso é o certo a fazer.

A palavra ${shell_color_palette[bred]}“Certo”${shell_color_palette[color_off]} poderia ser substituída por ${shell_color_palette[bred]}“Algum”${shell_color_palette[color_off]}. Quando as palavras ${shell_color_palette[bred]}“certo(s)”${shell_color_palette[color_off]} ou
${shell_color_palette[bred]}“certa(s)”${shell_color_palette[color_off]}, aparecerem antes de um substantivo, assumirão o sentido de ${shell_color_palette[bcyan]}pronome indefinido${shell_color_palette[color_off]}.

${shell_color_palette[bgreen]}2. Há pronome indefinido apenas na alternativa:

${shell_color_palette[bcyan]}a) Muitas semanas depois, ficamos sabendo do ocorrido.${shell_color_palette[color_off]}
O pronome indefinido ${shell_color_palette[bred]}“Muitas”${shell_color_palette[color_off]}, pois aparece anteposto a um substantivo, no caso, ${shell_color_palette[bred]}“semanas”${shell_color_palette[color_off]}

${shell_color_palette[bold]}b) Aqueles dias eram difíceis.${shell_color_palette[color_off]}
O pronome demonstrativo ${shell_color_palette[bred]}“Aqueles”${shell_color_palette[color_off]} faz referência ao substantivo ${shell_color_palette[bred]}“dias”${shell_color_palette[color_off]}.

${shell_color_palette[bold]}c) Durante a aula, o professor fez menção a nós.${shell_color_palette[color_off]}
NÃO apresenta qualquer pronome.

${shell_color_palette[bold]}d) Tais assuntos foram retomados na aula.${shell_color_palette[color_off]}
O pronome demonstrativo ${shell_color_palette[bred]}“Tais”${shell_color_palette[color_off]} e poderá ser substituído pelo pronome correspondente
${shell_color_palette[bred]}“Esses”${shell_color_palette[color_off]}.

${shell_color_palette[bold]}e) Foi comentado o que você disse na reunião.${shell_color_palette[color_off]}
O pronome demonstrativo ${shell_color_palette[bred]}“o”${shell_color_palette[color_off]}, que poderia ser substituído pelo pronome demonstrativo
correspondente ${shell_color_palette[bred]}“aquilo”${shell_color_palette[color_off]}.

" | less -R -i
}

pronomes_possessivos()
{
echo -e "
# Pronomes possessivos
\t\t${shell_color_palette[byellow_on_black]}Pronomes Possessivos${shell_color_palette[color_off]}

${shell_color_palette[bred]}1.º pessoa do singular     ${shell_color_palette[bcyan]}meu(s), minha(s)
${shell_color_palette[bred]}2.º pessoa do singular     ${shell_color_palette[bcyan]}teu(s), tua(s)
${shell_color_palette[bred]}3.º pessoa do singular     ${shell_color_palette[bcyan]}seu(s), sua(s)

${shell_color_palette[bred]}1.º pessoa do plural       ${shell_color_palette[bcyan]}nosso(s), nossa(s)
${shell_color_palette[bred]}2.º pessoa do plural       ${shell_color_palette[bcyan]}vosso(s), vossa(s)
${shell_color_palette[bred]}3.º pessoa do plural       ${shell_color_palette[bcyan]}seu(s), sua(s)

${shell_color_palette[bold]}Os pronomes possessivos são aqueles que indicam a pessoa gramatical ${shell_color_palette[bred]}(chamada de possuidor)${shell_color_palette[color_off]}
${shell_color_palette[bold]}e acrescentam a essa pessoa uma ideia de posse de algo ${shell_color_palette[bred]}(chamada de coisa possuída).${shell_color_palette[color_off]}

${shell_color_palette[bred]}Exemplo:${shell_color_palette[color_off]}

${shell_color_palette[bold]}Os óculos são ${shell_color_palette[bred]}meus${shell_color_palette[color_off]}.

${shell_color_palette[bcyan]}Pronome ${shell_color_palette[bred]}“meu” ${shell_color_palette[bcyan]}indica o possuidor na ${shell_color_palette[bred]}1º pessoa do singular

${shell_color_palette[bcyan]}Substantivo ${shell_color_palette[bred]}“óculos” ${shell_color_palette[bcyan]}indica algo${shell_color_palette[color_off]} — ${shell_color_palette[bred]}a coisa possuída${shell_color_palette[color_off]}


\t\t\t\t${shell_color_palette[bold]}${ured}Observação${shell_color_palette[color_off]}

${shell_color_palette[bold]}Quando o termo ${shell_color_palette[bcyan]}“seu”${shell_color_palette[color_off]} ${shell_color_palette[bold]}aparecer antecedendo o nome de alguém, ${shell_color_palette[bred]}NÃO${shell_color_palette[color_off]} ${shell_color_palette[bold]}será considerado um
${shell_color_palette[bold]}pronome e, sim, uma forma reduzida de ${shell_color_palette[bcyan]}“senhor”${shell_color_palette[color_off]}.

${shell_color_palette[bred]}Exemplos:${shell_color_palette[color_off]}

${shell_color_palette[bold]}a) O ${shell_color_palette[bcyan]}seu${shell_color_palette[color_off]} ${shell_color_palette[bold]}Paulo foi um grande amigo do meu pai.
${shell_color_palette[bold]}b) O ${shell_color_palette[bcyan]}senhor${shell_color_palette[color_off]} ${shell_color_palette[bold]}Paulo foi um grande amigo do meu pai${shell_color_palette[color_off]}.

\t\t\t\t${shell_color_palette[bold]}${ured}ATENÇÃO${shell_color_palette[color_off]}

${shell_color_palette[bold]}O pronome possessivo foi criado para indicar posse. No entanto,
${shell_color_palette[bold]}há situações em que ele terá outra interpretação.

${shell_color_palette[bcyan]}1. Sentido de aproximação numérica

${shell_color_palette[bred]}Exemplo:${shell_color_palette[color_off]} ${shell_color_palette[bold]}Quando isso aconteceu, eu devia ter os ${shell_color_palette[bcyan]}meus${shell_color_palette[color_off]} ${shell_color_palette[bold]}doze anos.

${shell_color_palette[bcyan]}2. Sentido de afetividade

${shell_color_palette[bred]}Exemplo:${shell_color_palette[color_off]} ${shell_color_palette[bold]}Quantas saudades de você, ${shell_color_palette[bcyan]}meu${shell_color_palette[color_off]} ${shell_color_palette[bold]}amigo!

${shell_color_palette[bcyan]}3. Sentido de ofensa

${shell_color_palette[bred]}Exemplo:${shell_color_palette[color_off]} ${shell_color_palette[bold]}Pare de agredir a moça, ${shell_color_palette[bcyan]}seu${shell_color_palette[color_off]} ${shell_color_palette[bold]}estúpido!${shell_color_palette[color_off]}


${shell_color_palette[bgreen]}Em qual das frases abaixo é possível encontrar um pronome possessivo?${shell_color_palette[color_off]}

a) Fizemos comentários sobre aquele caso.
${shell_color_palette[bcyan]}b) Gosto de me reunir com meus amigos.${shell_color_palette[color_off]}
c) Falaram exatamente disso durante a aula de ontem.
d) Esse caso foi comentado na imprensa.
e) Nós temos que contribuir para um país melhor.

" | less -R -i
}

pronomes_de_tratamento()
{
echo -e "
# Pronomes de tratamento
\t\t\t${shell_color_palette[byellow_on_black]}Pronomes te Tratamento${shell_color_palette[color_off]}

${shell_color_palette[bold]}Vossa Alteza${shell_color_palette[color_off]}                ${shell_color_palette[bcyan]}V. A.${shell_color_palette[color_off]}             ${shell_color_palette[bold]}Príncipes, duques
${shell_color_palette[bold]}Vossa Eminência${shell_color_palette[color_off]}             ${shell_color_palette[bcyan]}V. Ema.(s)${shell_color_palette[color_off]}        ${shell_color_palette[bold]}Cardeais
${shell_color_palette[bold]}Vossa Reverendíssima${shell_color_palette[color_off]}        ${shell_color_palette[bcyan]}V. Revma.(s)${shell_color_palette[color_off]}      ${shell_color_palette[bold]}Sacerdotes e bispos
${shell_color_palette[bold]}Vossa Excelência${shell_color_palette[color_off]}            ${shell_color_palette[bcyan]}V. Ex.º (s)${shell_color_palette[color_off]}       ${shell_color_palette[bold]}Altas autoridades e oficiais-generais
${shell_color_palette[bold]}Vossa Magnificência${shell_color_palette[color_off]}         ${shell_color_palette[bcyan]}V. Mag.º (s)${shell_color_palette[color_off]}      ${shell_color_palette[bold]}Reitores de universidades
${shell_color_palette[bold]}Vossa Majestade${shell_color_palette[color_off]}             ${shell_color_palette[bcyan]}V. M.${shell_color_palette[color_off]}             ${shell_color_palette[bold]}Reis e rainhas
${shell_color_palette[bold]}Vossa Majestade Imperial${shell_color_palette[color_off]}    ${shell_color_palette[bcyan]}V. M. I.${shell_color_palette[color_off]}          ${shell_color_palette[bold]}Imperadores
${shell_color_palette[bold]}Vossa Santidade${shell_color_palette[color_off]}             ${shell_color_palette[bcyan]}V. S.${shell_color_palette[color_off]}             ${shell_color_palette[bold]}Papa
${shell_color_palette[bold]}Vossa Senhoria${shell_color_palette[color_off]}              ${shell_color_palette[bcyan]}V. S.ª (s)${shell_color_palette[color_off]}        ${shell_color_palette[bold]}Tratamento cerimonioso
${shell_color_palette[bold]}Vossa Onipotência${shell_color_palette[color_off]}           ${shell_color_palette[bcyan]}V. O.${shell_color_palette[color_off]}             ${shell_color_palette[bold]}Deus${shell_color_palette[color_off]}


\t\t\t\t${shell_color_palette[bold]}${ured}Observação${shell_color_palette[color_off]}

${shell_color_palette[bcyan]}Senhor, Senhora, Senhores e Senhoras${shell_color_palette[color_off]}

${shell_color_palette[bold]}Também são pronomes de tratamento empregados em situações mais cerimoniosas.

${shell_color_palette[bcyan]}Você(s)${shell_color_palette[color_off]}

${shell_color_palette[bold]}Igualmente considerados pronomes de tratamento, porém empregados de uma forma familiar.

\t\t\t\t${shell_color_palette[bred]}ATENÇÃO${shell_color_palette[color_off]}

${shell_color_palette[bold]}1. Os pronomes de tratamento que possuem os termos ${shell_color_palette[bred]}Vossa${shell_color_palette[color_off]} ${shell_color_palette[bold]}ou ${shell_color_palette[bred]}Vossas${shell_color_palette[color_off]} ${shell_color_palette[bold]}serão sempre
${shell_color_palette[bold]}empregados quando dirigidos de forma ${shell_color_palette[bcyan]}direta${shell_color_palette[color_off]} ${shell_color_palette[bold]}a determinadas autoridades, em virtude do
${shell_color_palette[bold]}cargo que ocupa. São usados em relação à pessoa ${shell_color_palette[bred]}com quem se fala${shell_color_palette[color_off]}${shell_color_palette[bold]}, isto é, à ${shell_color_palette[bred]}2º pessoa.

${shell_color_palette[bred]}Exemplo:${shell_color_palette[color_off]}

${shell_color_palette[bold]}Por favor, ${shell_color_palette[bcyan]}Vossa Excelência${shell_color_palette[color_off]} ${shell_color_palette[bold]}poderia assinar este documento?${shell_color_palette[color_off]}

${shell_color_palette[bold]}2. Os pronomes de tratamento que possuem os termos ${shell_color_palette[bred]}Sua${shell_color_palette[color_off]} ${shell_color_palette[bold]}ou ${shell_color_palette[bred]}Suas${shell_color_palette[color_off]} ${shell_color_palette[bold]}serão empregados
${shell_color_palette[bold]}quando dirigidos de forma ${shell_color_palette[bcyan]}indireta${shell_color_palette[color_off]} ${shell_color_palette[bold]}a determinadas autoridades, em virtude do cargo que
${shell_color_palette[bold]}ocupa. São usados em relação à pessoa ${shell_color_palette[bred]}de quem se fala${shell_color_palette[color_off]}${shell_color_palette[bold]}, isto é, ${shell_color_palette[bred]}à 3º pessoa.

${shell_color_palette[bred]}Exemplo:${shell_color_palette[color_off]}

${shell_color_palette[bold]}Paulo, falei com ${shell_color_palette[bcyan]}Sua Excelência${shell_color_palette[color_off]} ${shell_color_palette[bold]}sobre este assunto.

${shell_color_palette[bold]}Mesmo que os pronomes de tratamento sejam dirigidos à ${shell_color_palette[bred]}2º pessoa${shell_color_palette[color_off]}${shell_color_palette[bold]}, isto é, ${shell_color_palette[bred]}com quem se fala${shell_color_palette[color_off]},
${shell_color_palette[bold]}a ${shell_color_palette[bred]}concordância${shell_color_palette[color_off]} ${shell_color_palette[bold]}sempre será feita com a ${shell_color_palette[bred]}3º pessoa.

${shell_color_palette[bold]}Dessa forma, todos os ${shell_color_palette[bcyan]}verbos, pronomes possessivos e oblíquos átonos${shell_color_palette[color_off]} ${shell_color_palette[bold]}sempre ficarão na ${shell_color_palette[bred]}3º pessoa.

${shell_color_palette[bred]}Exemplo:${shell_color_palette[color_off]}

${shell_color_palette[bcyan]}Vossa Excelência apresentou suas${shell_color_palette[color_off]} ${shell_color_palette[bold]}contas e os deputados ${shell_color_palette[bcyan]}lhe${shell_color_palette[color_off]} ${shell_color_palette[bold]}agradeceram.${shell_color_palette[color_off]}

\t\t\t\t${shell_color_palette[bred]}Uniformidade de tratamento${shell_color_palette[color_off]}

${shell_color_palette[bold]}Ao escrever um texto ou se dirigir a alguém, inicialmente, deve-se ter atenção à pessoa
${shell_color_palette[bold]}do tratamento escolhida, pois a norma-padrão da língua não permite que haja mudança de
${shell_color_palette[bold]}tratamento no decorrer do texto ou da fala.

${shell_color_palette[bold]}Dessa forma, se o tratamento escolhido for o pronome ${shell_color_palette[bred]}“você”${shell_color_palette[color_off]}${shell_color_palette[bold]}, não será permitido usar
${shell_color_palette[bold]}os pronomes ${shell_color_palette[bred]}“te” ${shell_color_palette[bcyan]}(átono)${shell_color_palette[color_off]} ou ${shell_color_palette[bred]}“teu” ${shell_color_palette[bcyan]}(possessivo)${shell_color_palette[color_off]}.

${shell_color_palette[bold]}Além disso, o verbo deverá ser empregado na ${shell_color_palette[bred]}3º pessoa.

${shell_color_palette[bred]}Exemplo:
${shell_color_palette[bold]}Se ${shell_color_palette[bcyan]}você dissesse sua${shell_color_palette[color_off]}${shell_color_palette[bold]} opinião eu ${shell_color_palette[bcyan]}o${shell_color_palette[color_off]}${shell_color_palette[bold]} agradeceria.${shell_color_palette[color_off]}

${shell_color_palette[bold]}Nessa frase, o pronome de tratamento escolhido inicialmente foi ${shell_color_palette[bred]}“você”${shell_color_palette[color_off]}${shell_color_palette[bold]}. Dessa forma,
${shell_color_palette[bold]}no restante do período, foram usados o pronome possessivo ${shell_color_palette[bred]}“sua”${shell_color_palette[color_off]}${shell_color_palette[bold]} e o pronome oblíquo
${shell_color_palette[bold]}átono ${shell_color_palette[bred]}“o”${shell_color_palette[color_off]}${shell_color_palette[bold]}, além do ${shell_color_palette[bred]}verbo${shell_color_palette[color_off]}${shell_color_palette[bold]} na ${shell_color_palette[bred]}3º pessoa${shell_color_palette[color_off]}${shell_color_palette[bold]}, para manter a uniformidade de tratamento.${shell_color_palette[color_off]}

Por outro, se o tratamento escolhido for o pronome ${shell_color_palette[bred]}“tu” ${shell_color_palette[bcyan]}(2º pessoa)${shell_color_palette[color_off]}, deve-se usar os
pronomes possessivos, os pronomes átonos e os verbos, também, na ${shell_color_palette[bred]}2º pessoa.

${shell_color_palette[bred]}Exemplo:${shell_color_palette[color_off]}

${shell_color_palette[bold]}Se ${shell_color_palette[bcyan]}tu disseres tua${shell_color_palette[color_off]} opinião eu ${shell_color_palette[bcyan]}te${shell_color_palette[color_off]} agradeceria.

${shell_color_palette[bred]}Observe uma forma incorreta${shell_color_palette[color_off]}

${shell_color_palette[bold]}Se ${shell_color_palette[bcyan]}você${shell_color_palette[color_off]} ${shell_color_palette[bold]}dissesse ${shell_color_palette[bcyan]}tua${shell_color_palette[color_off]} ${shell_color_palette[bold]}opinião eu ${shell_color_palette[bcyan]}te${shell_color_palette[color_off]} ${shell_color_palette[bold]}agradeceria.

Nessa frase, o pronome de tratamento escolhido foi ${shell_color_palette[bred]}“você” (3º pessoa), porém, no
restante do trecho, não houve uniformidade de tratamento ao usar o pronome possessivo
${shell_color_palette[bred]}“tua”${shell_color_palette[color_off]} e o pronome oblíquo átono ${shell_color_palette[bred]}“te”${shell_color_palette[color_off]}, ambos na ${shell_color_palette[bred]}2º pessoa.${shell_color_palette[color_off]}

" | less -R -i
}

porque()
{
echo -e "
# O uso dos 4 porquês.
${shell_color_palette[bold]}Dicas rápidas para o uso dos porquês${shell_color_palette[color_off]}:

    ${shell_color_palette[bcyan]}Por que${shell_color_palette[color_off]}: normalmente usado em perguntas.
    ${shell_color_palette[bold]}Exemplo${shell_color_palette[color_off]}: “Por que você não foi à escola ontem?”.

    ${shell_color_palette[bcyan]}Por quê${shell_color_palette[color_off]}: normalmente usado no fim de perguntas.
    ${shell_color_palette[bold]}Exemplo${shell_color_palette[color_off]}: “A festa acabou, mas por quê?”.

    ${shell_color_palette[bcyan]}Porque${shell_color_palette[color_off]}: normalmente usado em respostas.
    ${shell_color_palette[bold]}Exemplo${shell_color_palette[color_off]}: “A festa acabou porque houve uma grande confusão.”

    ${shell_color_palette[bcyan]}Porquê${shell_color_palette[color_off]}:  tem valor de substantivo e aparece acompanhado de determinanto (um artigo, por exemplo).
    ${shell_color_palette[bold]}Exemplo${shell_color_palette[color_off]}: “Queria saber o porquê de sua tristeza para poder ajudá-lo.”
" | less -R -i
}
