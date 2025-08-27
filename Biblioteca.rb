$biblioteca = [


]

#CRIANDO AS FUNCOES DO SISTEMA

def esperar_imput_usuario
  puts "Pressione ENTER para voltar ao menu"
  gets 
end 
def listar_opcoes_do_menu
  puts "=== Biblioteca Ruby ==="
  puts "1 - Cadastrar livro"
  puts "2 - Listar livros disponíveis"
  puts "3 - Buscar livro"
  puts "4 - Emprestar livro"
  puts "5 - Devolver livro"
  puts "6 - Sair"
  print "Escolha uma opção: "
  gets.chomp.to_i
end


def cadastrar_livro 
puts   " === Cadastro de Livro === "
puts "Digite o título do livro: " 
titulo = gets.chomp.to_s 
puts "Digite o autor: " 
autor = gets.chomp.to_s 
puts  "Digite o ano de publicação: " 
ano = gets.chomp.to_i

novo_livro = { 
  titulo:titulo,
  autor:autor,
  ano:ano,
  status:"disponivel"
}

$biblioteca << novo_livro

puts "Livro cadastrado com sucesso!"
end 



def listar_livros
puts "==== Lista de livros disponiveis ===="
livros_disponiveis = $biblioteca.select {|livro|livro[:status]== "disponivel"}

if livros_disponiveis.empty?
  puts "Nenhum livro disponivel na biblioteca."
else 
  livros_disponiveis.each_with_index do |livro, indice|
    puts " #{indice + 1} - Titulo: #{livro[:titulo]} - Autor: #{livro[:autor]} - Ano: #{livro[:ano]} "
end 
end 
puts "------------------------------"
end 



def buscar_livro
  puts "===== Buscar Livro ===== "
  puts "Digite o titulo ou autor."
  termo_busca = gets.chomp.downcase

  resultados = $biblioteca.select do |livro|
    livro[:titulo].downcase.include?(termo_busca) || livro[:autor].downcase.include?(termo_busca)
  end 
  if resultados.empty?
    puts "Nenhum livro encontrado com esse titulo ou autor"
  else 
    puts "Resultado da busca: "
    resultados.each_with_index do |livro, indice|
    puts " #{indice + 1} - Titulo: #{livro[:titulo]} - Autor: #{livro[:autor]} - Ano: #{livro[:ano]} "
    end
  end 
  puts "---------------------------"
end 

def emprestar_livro
  puts "===== EMprestar Livro ====="
  puts "Digite o tirulo do livro: "
  titulo_livro = gets.chomp
  livro = $biblioteca.find { |t| t[:titulo].downcase == titulo_livro.downcase }

  if livro
    if livro [:status] == "disponivel"
    [:status] == "emprestado"
    puts "Livro emprestado com sucesso"
  else 
    puts "Ops! Este livros já emprestado."
  end 
  else 
  puts "Livro nao encontrado."
end 
end 

def devolver_livro
  puts "===== Devolver Livro ===="
  puts "Digite o titulo do livro: "
  titulo_livro = gets.chomp
  livro = $biblioteca.find { |t|t[:titulo].downcase == titulo_livro.downcase}

  if livro 
    if livro [:status] == "emprestado"
      livro [:status] = "disponivel"
      puts "Livro devolvido com sucesso!"
    else 
      puts "Este livro já está disponivrl na biblioteca"
    end 
  else 
    puts "Livro nao econtrado"
  end
end 

def sair_do_sistema
  puts "Saindo do sistema. Até a proxima!"
end 

loop do 
 opcao = listar_opcoes_do_menu
  case opcao 
  when 1
    cadastrar_livro
  when 2
    listar_livros
  when 3
    buscar_livro
  when 4
    emprestar_livro
  when 5
    devolver_livro
  when 6
    sair_do_sistema
    break 
  else 
    puts "Opcao invalida. Por favor , escolha de 1 a 6"
  end 

  esperar_imput_usuario unless opcao == 6
end 
    