/*
Primeiro, no inicio do jogo, a bola vai acompanhar o player
Por enquanto, vamos apenas checar se as direções são iguais a zero
Se sim, vamos seguir o player
*/
/* Jeito "errado" de verificar o incio do jogo
if direcaoHorizontal == 0 and direcaoVertical == 0{
	x = objPlayer.x
}
*/
/*E para começar o jogo, vamos adcionar a tecla W ou seta para cima
Mas, temos que fazer uma validação para isto, então vamos criar uma
- variavel
*/

// Jeito "certo"
//Então caso o jogo não esteja iniciado, iremos seguir o player
//E esperar a tecla para cima ser apertada
if !global.isStart{
	x = objPlayer.x
	y = objPlayer.y - 10
	direcaoVertical = 0
	direcaoHorizontal = 0
	if keyboard_check(vk_up) or keyboard_check(ord("W")){
		//Assim que apertado, inciamos o jogo
		global.isStart = true
		direcaoVertical = -1
		
		/*
		Vamos calcular se estamos na esquerda ou na direita da sala 
		A partir do meio da mesma 
		Para calcular o meio , pagamos a largura da sala e dividimos 
		Por dois , ou seja , calculamos a metade
		Se eu estiver antes da metade( o meu x é menor que a metade -
		- da sala ) estou na esquerda , portanto a bola irá para direita
		Se eu estiver no meio ou depois da metade da largura ( meu x-
		- é igual ou maior que a metade da largura da largura ), estou na direita 
		- portanto a bola irá para esquerda
		*/
		
		if x < room_width /2{
			direcaoHorizontal = 1 
		}
		else{
			direcaoHorizontal = -1
		}
	}
}
//Se começou o jogo
else{
	/*
	Primeiro, vamos criar as rebitadas da bola 
	Para isto, iremos usaremos novamente a função place meeting()
	Só que desta vez, verificando se há colisão  das paredes ou  com o player 
	Então , dependendo de onde a bola bater , ela irá na direção oposta 
	Ou seja , se bater na esquerda no objColisão, ela vai para esquerda 
	Se bater encima , vai para baixo
	E por fim , se ela estiver indo para baixo e colidir com o player , ela voltá a subir
	Explicação da função place_meentig: objBola.create linha 18
	*/
	// Verificar a colisão na esquerda
	if place_meeting(x-3,y,objColisao){
		direcaoHorizontal = 1
}
//Verificar a colisão na direita
if place_meeting(x+3, y,objColisao){
	direcaoHorizontal = -1
}
// Com o objPlayer
if place_meeting(x,y+ velocidade, objPlayer){
	direcaoVertical = 1
}

//Verificar colisão acima 
if place_meeting (x,y - velocidade, objColisao){
	direcaoVertical = -1 
}

//Começo da distruição dos blocos 
/*
Nós queremos que , toda vez que eu acderta um bloco 
Iremos mandar a boli8nha para outro lado e destruiremos o bloco que acertamos 
Mas como até agora nós apenas verificamos com o "tipo" , não importava com qual instancia eu fiz colisão
Só que agora, queremos destruir uma instancia especifica 
Para isto , nós temos que , verificar se aconteceu uma colisão 
E se aconteceu , vamos pegar a identificação daquela instancia e destrui- la 
Para isto, usaremos a função instancia_place()
Descrição a função:
function instance_place(X:Real,obl:Id. TileMapElement OR Asset.GMOBject OR Constant.ALL OR Array)->Id. Instance
With this function you can check a position for a collision with another instance or all instances of an object using the collision mask of the instance that runs the code for the check.
X The x position to check  for instaces.
Y The y position to check for instances.
obj The object  to check for instaces of.

Tradução:
Função instance_place(z:valor real, obj:Id. do elemento do TileMap ou uma imagem do Asset. ou objeto , constante todos os objetos ou um vetor de objetos)retorno é o ID da instacia com esta função , você consegue checar uma posição para uma  



}