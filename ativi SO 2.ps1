$escolha = 0

while ($escolha -ne 7) {

    Clear-Host

    Write-Host "==============================================" -ForegroundColor Yellow
    Write-Host "[1] Série de Fibonacci"
    Write-Host "[2] Ordem crescente ou decrescente"
    Write-Host "[3] Tabuada aleatória de 1 a 20"
    Write-Host "[4] Cálculos matemáticos"
    Write-Host "[5] Pedra, papel ou tesoura"
    Write-Host "[6] Sorteio de número entre 50 e 100"
    Write-Host "[7] Sair"
    Write-Host "==============================================" -ForegroundColor Yellow

    $escolha = Read-Host "Escolha alguma opção acima ☝️ (1-7)"

    switch ($escolha) {

        1 {

            $qtd = [int](Read-Host "`nDigite a quantidade de termos")

            $a = 0
            $b = 1

            Write-Host "`nSequência de Fibonacci:" -ForegroundColor Blue

            for ($i = 0; $i -lt $qtd; $i++) {

                Write-Host $a

                $temp = $a + $b
                $a = $b
                $b = $temp
            }

            Read-Host "`nPressione Enter para retornar ao menu"
        }

        2 {

            $inicio = [int](Read-Host "`nDigite o número inicial")
            $fim = [int](Read-Host "Digite o número final")

            $ordem = Read-Host "É crescente ou decrescente?"

            if ($ordem -eq "crescente") {

                for ($i = $inicio; $i -le $fim; $i++) {

                    Write-Host $i
                }

            }
            elseif ($ordem -eq "decrescente") {

                for ($i = $fim; $i -ge $inicio; $i--) {

                    Write-Host $i
                }

            }
            else {

                Write-Host "Opção inválida ❌" -ForegroundColor Red
            }

            Read-Host "`nPressione Enter para retornar ao menu"
        }

        3 {

            $numero = Get-Random -Minimum 1 -Maximum 21

            Write-Host "`nTabuada do número $numero" -ForegroundColor Cyan

            for ($i = 1; $i -le 10; $i++) {

                $resultado = $numero * $i

                Write-Host "$numero x $i = $resultado"
            }

            Read-Host "`nPressione Enter para retornar ao menu"
        }

        4 {

            $acertos = 0

            do {

                $n1 = Get-Random -Minimum 2 -Maximum 101
                $n2 = Get-Random -Minimum 2 -Maximum 101

                $operacoes = "+", "-", "*"
                $op = Get-Random $operacoes

                switch ($op) {

                    "+" { $resultado = $n1 + $n2 }
                    "-" { $resultado = $n1 - $n2 }
                    "*" { $resultado = $n1 * $n2 }
                }

                $resposta = Read-Host "`nQuanto é $n1 $op $n2 ?"

                if ($resposta -eq $resultado) {

                    Write-Host "Acertou ✅" -ForegroundColor Green
                    $acertos++

                }
                else {

                    Write-Host "Errou ❌" -ForegroundColor Red
                    Write-Host "Quantidade de acertos: $acertos"
                    write-host "resposta certa: $resultado " -foregroundcolor Darkgreen
                    $continuar = Read-Host "Deseja recomeçar? (s/n)"

                    if ($continuar -eq "s") {

                        $acertos = 0

                    }
                    else {

                        break
                    }
                }

            } while ($true)

            Read-Host "`nPressione Enter para retornar ao menu"
        }

        5 {

            do {

                $opcoes = "Pedra", "Papel", "Tesoura"

                $usuario = Read-Host "`nEscolha Pedra, Papel ou Tesoura"

                $maquina = Get-Random $opcoes

                Write-Host "Máquina escolheu: $maquina"

                if ($usuario -eq $maquina) {

                    Write-Host "Empatou 🤝" -foregroundcolor yellow

                }
                elseif (

                    ($usuario -eq "Pedra" -and $maquina -eq "Tesoura") -or
                    ($usuario -eq "Tesoura" -and $maquina -eq "Papel") -or
                    ($usuario -eq "Papel" -and $maquina -eq "Pedra")

                ) {

                    Write-Host "Você venceu 🎉" -ForegroundColor Green

                }
                else {

                    Write-Host "Você perdeu 😭" -ForegroundColor Red
                }

                $continuar = Read-Host "Deseja continuar? (s/n)"

            } while ($continuar -eq "s")

            Read-Host "`nPressione Enter para retornar ao menu"
        }

        6 {

            do {

                $numero = Get-Random -Minimum 50 -Maximum 101

                $tentativas = 6
                $acertou = $false

                for ($i = 1; $i -le $tentativas; $i++) {

                    $palpite = [int](Read-Host "`nDigite um número")

                    if ($palpite -lt $numero) {

                        Write-Host "Digite um número maior"

                    }
                    elseif ($palpite -gt $numero) {

                        Write-Host "Digite um número menor"

                    }
                    else {

                        Write-Host "Parabéns você acertou o número: $numero 🎉" -ForegroundColor Green

                        $acertou = $true
                        break
                    }
                }

                if (-not $acertou) {

                    Write-Host "Você perdeu 😭 O número era: $numero" -ForegroundColor Red
                }

                $novamente = Read-Host "Deseja jogar novamente? (s/n)"

            } while ($novamente -eq "s")

            Read-Host "`nPressione Enter para retornar ao menu"
        }

        7 {

            Write-Host "`nSaindo do programa..." -ForegroundColor Yellow
        }

        Default {

            Write-Host "`nOpção inválida ❌" -ForegroundColor Red
            Start-Sleep 2
        }
    }
}