/*
O outside room é ativado, toda vez que a instacia sai da sala
Como nós só temos uma direção possivel para sair
Iremos utilizala
Ok, mas como vamos utiliza-la?
Nós queremos que toda vez que a bolnha saia da sala:
1 - Diminui a vida em 1
2 - Faça uma animação de dano
3 - Crie uma nova bolinha

Então, primeiro vamos começar pelo mais fácil, diminuir a 
quantidade de vidas em 1
*/

global.vidas--

/*
Primeira parte feita, agora inicaremos uma animação de dano
Para isto, criaremos um objeto chamado objDano, e cria-lo
No x de onde a bolinha saiu, deixar até a animação acabar e 
depois destrui-lo
Assim que sair, vamos criar uma instancia do objDano
Mas como criamos uma inmstancia?
Para isto iremos usar a função instance_create_layer()
Descrição da função:
function inswtance_create_layer(
x:Real,
y:Real,
layer_id:String OR Id. Layer,
obj: Asset.GMObject,
)
[var_sttruct: Struct]
->Id. Instance
With this function you can create a new instance of the 
- specified object at any given point within the room and 
- on the layer specified.
X The x position the object will be created at
Y The y position the object wioll be created at
layer_id The layer ID (or name) to 
- assign the created instance to 
- obj The object index of the object 
- to create an instance of 
var_struct A structure that 
- contains variables that are
- copied into the new instance
- before the Create Event is
- called 

Tradução:
função instance_create_layer(z: valor real,y: valor real.
- layer_id: valor String ou Id da layer, obj: Objeto do sistema)
[var_struct: Struct] retorno do Id de uma nova instancia 
Com esta função, você pode criar uma nova instancia de um objeto 
especifico, em qualquer ponto da sala e em uma layer especifia
X A posição x do objeto a ser criado
Y A posição y do objeto a ser criado 
layer_id O Id da layer ( ou o nome dela) para criar a instancia 
var_struct:Um estruturamento que contenha variaveis que são 
- copiadas parea anova instancia antes do evento de criação ser
chamado

Então, usaremos esta função para criar a nova bola,
inlcusive, caso queira alterar outras informações da nova bola 
Você pode armazenar o Id da nova instancia em uma variável
*/
instance_create_layer(objPlayer.x,objPlayer.y - 10,"Instances",objBola)
/*
Assim que a bola sai , ela inicia , pois esquecemos de voltar
Para falso, a variavel global isStart
*/
//Então é só trocar o valor da variável 
global.isStart = false 

//Também vamos criar o objDano aonde a bolinha saiu 
//A teoria é a mesma , só que desta vez, o x é o da bola 
//E o y vai ser a borda de baixo da tela

instance_create_layer(x, room_height - 32 ,"Instances", objDano)
//Mas como vocês viram , a animação fica infinita, então vamos 
//Configurar para ela desparecer depois de 2~3 segundos

//Item 3 efeito , e além de criar a nova bola, vamos apagar a antiga
instance_destrov()