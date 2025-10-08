//Duas barras para comentar em linha
/*
Barra, asterisco, asterisco, barra para comentar em bloco
*/

/*
Vamos uma variavel para a velocidade do nosso player
Ela vai se chamar velocidade e vai rceber o valor de 3
Pois quero que o player pixes por clique
*/

velocidade = 4.5

/*
Mas agora eu quero criar uma variavel que armazene -
 - a quantidade de pontos e vida
Os problemas são que: 1 eu quero que esta variável, -
 - seja acessivel para todos os objetos -
 - (Para mostrar a quantidade de vida e de pontos)
Para isso, usaremos o objeto globa
Só que se criarmos a variavel do memso jeito - 
 -  do que a variavel velocidade
Toda vez que o objeto - player for criado
Ele vai substituir o valor que estava anteriormente
Exemplo: caso a quantidade de vida atual - 
 - for 1 e recriarmos o player, a quantidade vai para 3
Para isto teremos que usar uma função que verifica -
 - a existencia de uma variávbel global
Então usaremos a função variable_global_exists()
Mas vamos ver a descrição dela
Para vermos as descrições das variaveis é só deixar -
 - o mouse da função 
Descrição da função:
function variable_global_exists(name: String) -> Bool
With this function you can check whether  -
 -a global scope variable exists or not.
name The name of the global variable to check - 
for (as a string)

Tradução
A função variable_global_exists(nome da variável, -
 - unico parametro: valor do tipo String) -
 retorno booleano (true ou false)
Com esta função voce consegue checar se a variavel -
 - global existe no escopo ou não
 nome: representa o nome da variavel a qual você -
 - deseja checar (como um texto)
 
 Mas, só queremos checar se ela não existe
 E como vamos usar a função if, ela apenas funciona
 se a condição ou o valor for verdadeira
 Como o retorno que queremos da função é o false
 Teremos que usar algo que mude false para true  -
  e vice-versa
 Como podemos fazer isto? è só colocar um sinal de !
 Antes do valor/condição, então como que ficaria -
 -  a estrura do if?
*/
if ! variable_global_exists("vidas"){
	//É agora criamos a variavel
	global.vidas = 3
}

//Vamos fazer a mesma coisa para a quantidade de pontos
if ! variable_global_exists("pontos"){
	global.pontos = 0
}

/*
Lembrando que este só ira funcionar quando uma -
 -  nova instancia for criada
 */