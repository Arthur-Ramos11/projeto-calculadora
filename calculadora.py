def calculadora():
    print("=== Calculadora ===")

    try:
        numero1 = float(input("Digite o primeiro número: ").replace(",", "."))
        numero2 = float(input("Digite o segundo número: ").replace(",", "."))
    except ValueError:
        print("Erro: digite valores numéricos válidos.")
        return

    print("\nOperações disponíveis:")
    print("+  Adição")
    print("-  Subtração")
    print("*  Multiplicação")
    print("/  Divisão")

    operacao = input("Escolha a operação (+, -, *, /): ").strip()

    if operacao == "+":
        resultado = numero1 + numero2
    elif operacao == "-":
        resultado = numero1 - numero2
    elif operacao == "*":
        resultado = numero1 * numero2
    elif operacao == "/":
        if numero2 == 0:
            print("Erro: não é possível dividir por zero.")
            return
        resultado = numero1 / numero2
    else:
        print("Erro: operação inválida.")
        return

    print(f"Resultado: {resultado:g}")


if __name__ == "__main__":
    calculadora()
