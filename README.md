# todo_list_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


Projeto 1: Aplicativo de Lista de Tarefas (To-Do List) em Flutter
Este documento detalha o processo de criação de um aplicativo de lista de tarefas simples, mas completo, utilizando Flutter. O objetivo é servir como um guia de estudo e um projeto base para futuras aplicações, cobrindo conceitos fundamentais de estrutura de projeto, gerenciamento de estado e interatividade do usuário.

1. Criação e Configuração do Projeto
Assumindo um ambiente com Flutter já configurado, o processo inicia-se no terminal.

1.1. Comandos Iniciais (Git Bash)
Primeiro, criamos a pasta do projeto e, dentro dela, o projeto Flutter.

Bash

# Navega até a pasta onde seus projetos ficarão (ex: C:\dev)
# mkdir Flutter && cd Flutter  # (Caso a pasta "Flutter" não exista)
cd C:/dev/

# Cria o projeto Flutter com o nome 'todo_list_app'
flutter create todo_list_app

# Entra na pasta do projeto recém-criado
cd todo_list_app
1.2. Limpeza do Projeto Padrão
O projeto inicial do Flutter vem com um aplicativo de exemplo. O primeiro passo é limpá-lo para começarmos do zero.

Ação: Substituímos todo o conteúdo de lib/main.dart por uma estrutura mínima, contendo apenas o MaterialApp e um Scaffold básico.

1.3. Estrutura de Pastas
Para uma boa organização, criamos uma estrutura de pastas dentro de lib:

lib/

screens/: Para abrigar as telas completas da aplicação.

main.dart: O ponto de entrada da aplicação.

Dentro de screens/, criamos o arquivo home_screen.dart, que conterá toda a lógica e a interface da nossa lista de tarefas.

2. Anatomia do Código
O código foi construído em etapas, adicionando complexidade gradualmente.

Ficheiro: lib/main.dart
Este é o ponto de entrada da aplicação.

Dart

import 'package:flutter/material.dart';
// Importa a nossa tela principal para que possa ser usada aqui.
import 'package:todo_list_app/screens/home_screen.dart';

// A função 'main' é onde tudo começa.
void main() {
  // 'runApp' inicia o Flutter e exibe o widget principal na tela.
  runApp(const MyApp());
}

// MyApp é o widget raiz da aplicação.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp é o widget que configura a base da aplicação,
    // permitindo navegação, temas e outras funcionalidades essenciais.
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Remove o banner "Debug".
      title: 'Lista de Tarefas',
      theme: ThemeData( // Define o tema visual do app.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      // 'home' define qual será a primeira tela a ser exibida.
      home: const HomeScreen(),
    );
  }
}
Ficheiro: lib/screens/home_screen.dart
Esta é a tela principal e o coração da nossa aplicação.

Estrutura e Estado
class Task: Criámos um modelo de dados. Em vez de usar apenas texto (String), criámos uma classe para representar uma tarefa. Isto torna o código mais claro e fácil de expandir (poderíamos adicionar uma DateTime para um prazo, por exemplo).

name: O nome da tarefa.

isDone: Um booleano (true/false) para controlar se a tarefa foi concluída.

HomeScreen extends StatefulWidget: A nossa tela é um StatefulWidget porque o seu conteúdo precisa de mudar (a lista de tarefas aumenta, diminui e os itens mudam de estado). Um widget "com estado" tem uma classe de Estado (_HomeScreenState) associada a ele.

class _HomeScreenState: Esta classe armazena os dados que podem mudar (o estado) e reconstrói a interface quando eles mudam.

final List<Task> _tasks: A variável mais importante. É a lista que armazena todos os nossos objetos Task. É o "cérebro" da aplicação.

final TextEditingController _textFieldController: Um objeto que nos permite ler e controlar o texto dentro de um campo de texto (TextField).

Funções (A Lógica da Aplicação)
void _addTask(String taskName):

O quê: Adiciona uma nova tarefa à lista.

Como: Recebe o nome da tarefa, cria um novo objeto Task e o adiciona à lista _tasks.

Ponto-chave: A chamada a setState(() { ... }); é crucial. Ela notifica o Flutter que o estado mudou e que a interface precisa de ser redesenhada para refletir essa mudança. Sem setState, a lista seria atualizada na memória, mas o utilizador não veria a nova tarefa.

void _deleteTask(int index):

O quê: Remove uma tarefa existente.

Como: Usa o index (posição na lista) para remover o item correto da lista _tasks e chama setState para atualizar a UI.

void _toggleTaskCompletion(int index):

O quê: Marca ou desmarca uma tarefa como concluída.

Como: Acede à tarefa pelo seu index e inverte o valor booleano de isDone (de true para false e vice-versa). Também chama setState para que a mudança (o risco no texto) seja visível.

Future<void> _displayAddTaskDialog():

O quê: Exibe uma caixa de diálogo para o utilizador inserir uma nova tarefa.

Como: Usa a função showDialog do Flutter, que apresenta um widget AlertDialog. Este diálogo contém um TextField (ligado ao nosso _textFieldController) e os botões "Cancelar" e "Adicionar".

Interface do Utilizador (O Método build)
Scaffold: Fornece a estrutura visual básica da tela (barra de topo, corpo, botão flutuante).

body: _tasks.isEmpty ? ... : ...: Uma condição que verifica se a lista _tasks está vazia.

Se sim (true), exibe um Center com um ícone e uma mensagem amigável.

Se não (false), exibe o ListView.builder.

ListView.builder: A forma mais eficiente de construir listas no Flutter. Ele constrói apenas os itens que são visíveis na tela, poupando memória.

itemCount: Diz ao ListView quantos itens ele precisa de construir (o tamanho da nossa lista).

itemBuilder: É uma função que é chamada para cada item. Ela recebe o index do item e retorna o widget que o representa.

ListTile: Um widget perfeito para linhas de uma lista. Usamo-lo para exibir cada tarefa, com:

leading: Um Checkbox que mostra e altera o estado isDone.

title: O Text com o nome da tarefa, que é riscado se isDone for true.

trailing: Um IconButton com o ícone de lixeira que chama a função _deleteTask.

FloatingActionButton: O botão + que, quando pressionado (onPressed), chama a nossa função _displayAddTaskDialog.

Este projeto serve como uma base sólida. A partir daqui, podemos evoluir para aplicações mais complexas, como faremos com o projeto PIX, aplicando estes mesmos conceitos de estado, interface reativa e organização de código.

Vamos para o projeto PIX!
