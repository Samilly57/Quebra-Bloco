/*
Como não temos câmera, não importa usar o draw normal ou o draw gui
Aqui usaremos uma função para desenhar
Junto também, aprenderemos a padronização de comandos dentro do Game Maker
Primeiro, vamos definir o que queremos fazer
No nosso caso queremos desenhar um texto
Utilizado o objetivo, vamo separar as plavras cheves: desenhar e texto
Com isto em mente, podemos traduzir os nomes para os equivalentes em inglês
desenhar fica draw e texto fica text
Então, o padrão de criar funções independente do linguagem ulizada -
é normear a função utilizando um vverbo e se tiver um completo, colocar -
- depois
Como desenhar é um verbo, podemos pesquisar por draw, e como queremos -
- desenhar um texto, colocamos text após isto e vuala, achamos a função -
draw_text()
Então, podemos definir que caso queiramos usar alguma função, podemos -
- acha-lá sem saber o nome préviamente, utilizando apenas palavras chves
Exemplo:
Se quisermos algo relacionado a desenho, ao digitar draw, já aparecerá -
- as funções, variáveis, etc, releacionadas
Caso seja algo relçacionado as salas do jogo, colocaremos room e aparecerá -
- tudo relecionado
Se quisermos algo relacionado ao conteúdo do texto, só digitar text
E assim por diante
Agora iremos observar a descrição da função draw_text():
function draw_text(x: Real, y: Real, string: Any) ->Undefined
With this function you can draw any string at any 
- position within the room (for drawing real numbers you 
- should use the string() function to convert them into text).
X The x coordinate of the drawn string.
The y coordinate of the drawn string.
string The string to draw.

Tradução:
Função draw_text(x: valor real, y: valor real, string: qualquer) 
retorno vazio ou indefinido
Com esta função, vocÊ consegue desenhar qualquer texto em qualquer posição -
- nesta sala () Para desenhar números, você deve usar a função string() -
- para converter eles em texto).
x A Coordenada x do texto desenhado
Y A Coordenada y do texto desenhado
string: O texto para desenhar

Interresante, é que a própria função diz que, quando formos desenhar -
- um número, devemos usar a função string()
Como queremos desenhar a quantidade de pontos, iremos usa-lá
Descrição da função string()
function string(val_or_format: Any, [...: Any*]) -> String
With this function you can turn any value into a string.
val_or_format The value to be turned into a string or a format string.
... Values to replace the placeholders with.

Tradução:
Função string(val_or_format: qualquer. [...: Any*]) retorno do tipo string
Com esta função, você consegue tirnanr qulaquer valor em string
val_or_format O valor para ser convertido em string ou um forma string
... Valores para serem trocado no placeholders

Ou seja, iremos informar que queremos converter a pontução para texto
E depois desenha-lá na tela
Vamos aproveitar por causa de futuras mudanças, e ao invés de conveter
Os pontos diretamente, iremos criar uma váriável para isto
*/
//Para mostrarmos alguns zeros na frente, iremos verificar a quantidade
//atual de pontos e adicionar ou retirar zeros a partir dai
if global.pontos < 10{
	mensagem = "0000" + string(global.pontos)
}
else if global.pontos < 100{
	mensagem = "000" + string(global.pontos)
}
else if global.pontos < 1000{
	mensagem = "00" + string(global.pontos)
}
else if global.pontos < 10000{
	mensagem = "0" + string(global.pontos)
}
else{
	mensagem = string(global.pontos)
}

/*
Ao executar o jogo, podemos perceber que a fonte utilizada é muito baixa
Poderiamos usar a função draw_text_transformed(), o problema dela
- é que ao aumentar o texto, acaba ficando um texto "feio", no caso
Fica muit piexelizado e com, algumas cores faltando e também
Não fica no centro, então no lugar criaremos uma fonte própria para 
os pontos, pois desta maneira, poderemos controlar o tamanho
e qual fonte usar

Com a fonte criada, agora colocaremos para segui-lá
Para isto usaremos a função draw_set_font()
*****Alias, as função que contém set no nome, são para, modificar o 
a informação de algo, e a get por sua vez, para buscar o valor de algo
Descrição da função:
function draw_set_font (font: Asset.GMFont) -> Undefined
This function will set the font to be used for all further text drawing.
font The name of the font to use.

Tradução:
Função draw_set_font()font: fonte criada) retorno vazio ou ondefinido
Esta função irá definir a font a ser usada para todos os textos desenhados
font O nome da fonte para usar

Para definir a centralização, usaremos as funções:
draw_set_halign():
function draw_set_halign(halign: Constant.HAlign) ->
Undefined
This function is used to align text along the horizontal axis -
- and changing the horizontal alignment will -
- change the position and direction in which all 
- further text is drawn with the default value being fa_left.
halign Horizontal alignment.

Tradução:
Função draw_set_halign(halign: Constant. alinhamento horizontal) -
- retorno vazio ou indefinido
Esta função é usada pra alinhar o texto no eixo horizontal e mudar -
- o alinhamento horizontal e irá mudar a posição e a direção em tudos -
- os texto desenhados, com o padrão sendo iniciar pela esquerda (fa_left)
halign Alinhamento horizontal
Aqui as possiveis variáveis são:
fa_left: Para a esquerda
fa_center: Para o centro
fa_right: Para a direita
No caso iremos usar a fa_center


draw_set_valign():
function draw_set_valign(valign: Constant.VAlign) -> Undefined
This function is used to align text along the vertical axis and
- changing the vertical alignment will change the position and -
- direction in which all further text is drawn, with the default -
- value being fa_top.
valign Vertical alignment.

Função draw_set_valign(valign: Constante. alinhamnto vertical) -
- retorno vazio ou indefinido
Esta função é usada pra alinhar o texto no eixo vertical e mudar -
- o alinhamento vertical e irá mudar a posição e a direção em todos -
- os texto desenhados, com o padrão sendo iniciar pelo topo
valign Alinhamento vertical
Aqui as possiveis variáveis são:
fa_top: Para o topo
fa_middle: Para o meio
fa_bottom: Para baixo
No caso iremos usar a fa_top, então não necessáriamente teremos que 
- utilizar esta função, mas já fica de ensinamento
*/
draw_set_font(fntPontos)
draw_set_halign(fa_center)
draw_set_valign(fa_top)

draw_text(x, y, mensagem)