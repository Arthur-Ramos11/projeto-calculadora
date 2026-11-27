#!/usr/bin/env bash

# Calculadora simples em Bash: adição, subtração, multiplicação e divisão.

echo "=== Calculadora em Bash ==="
read -r -p "Digite o primeiro número: " numero1
read -r -p "Digite o segundo número: " numero2

# Aceita números inteiros ou decimais, com ponto ou vírgula.
numero1=${numero1//,/\.}
numero2=${numero2//,/\.}
padrao='^-?([0-9]+([.][0-9]*)?|[.][0-9]+)$'

if [[ ! $numero1 =~ $padrao || ! $numero2 =~ $padrao ]]; then
    echo "Erro: digite valores numéricos válidos."
    exit 1
fi

echo
echo "Operações disponíveis:"
echo "+  Adição"
echo "-  Subtração"
echo "*  Multiplicação"
echo "/  Divisão"
read -r -p "Escolha a operação (+, -, *, /): " operacao

case "$operacao" in
    "+")
        resultado=$(awk -v a="$numero1" -v b="$numero2" 'BEGIN { printf "%.10g", a + b }')
        ;;
    "-")
        resultado=$(awk -v a="$numero1" -v b="$numero2" 'BEGIN { printf "%.10g", a - b }')
        ;;
    "*")
        resultado=$(awk -v a="$numero1" -v b="$numero2" 'BEGIN { printf "%.10g", a * b }')
        ;;
    "/")
        if awk -v b="$numero2" 'BEGIN { exit !(b == 0) }'; then
            echo "Erro: não é possível dividir por zero."
            exit 1
        fi
        resultado=$(awk -v a="$numero1" -v b="$numero2" 'BEGIN { printf "%.10g", a / b }')
        ;;
    *)
        echo "Erro: operação inválida."
        exit 1
        ;;
esac

echo "Resultado: $resultado"
