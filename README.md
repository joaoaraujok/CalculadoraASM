# Calculadora em Assembly MIPS (MARS)

Calculadora interativa em linha de comando desenvolvida em Assembly MIPS para o simulador **MARS 4.5**. O menu principal e a estrutura base já estão prontos para receber todas as operações, com a multiplicação implementada.

## Operações

| Opção | Operação | Rótulo | Status |
| :---: | :--- | :--- | :--- |
| `1` | Soma de dois números | `soma` | Pendente |
| `2` | Subtração de dois números | `subtracao` | Pendente |
| `3` | Multiplicação de dois números | `multiplicacao` | Implementada |
| `4` | Divisão entre dois números | `divisao` | Pendente |
| `5` | Radiciação | `radiciacao` | Pendente |
| `0` | Sair | `sair` | Implementada |

## Pré-requisitos

- **Java (JRE ou JDK):** necessário para executar o simulador MARS. No Windows, pode ser instalado via `winget`:
  ```powershell
  winget install --id EclipseAdoptium.Temurin.21.JRE --exact
  ```
- **MARS 4.5 (`Mars4_5.jar`):** baixe na [página oficial do MARS](https://dpetersanderson.github.io/download.html) e coloque o arquivo na raiz do projeto (ignorado pelo Git via `.gitignore`).

## Como executar

Na pasta raiz do repositório:

- **Interface gráfica do MARS:**
  ```powershell
  java -jar Mars4_5.jar
  ```
  No simulador, abra `calculadora.asm`, pressione `F3` (*Assemble*) e `F5` (*Run*).

- **Direto pelo terminal:**
  ```powershell
  java -jar Mars4_5.jar nc calculadora.asm
  ```

## Como implementar as demais operações

1. Abra `calculadora.asm` e localize o rótulo da operação desejada (`soma`, `subtracao`, `divisao` ou `radiciacao`).
2. Substitua o bloco marcado com `# TODO` pela leitura dos operandos (`syscall 5`), cálculo e exibição do resultado (`syscall 1` ou equivalente).
3. Mantenha `j menu` ao final do bloco para retornar ao menu principal.
4. Use apenas caracteres ASCII nas strings `.asciiz` para evitar problemas de codificação no console do MARS.

## Estrutura do projeto

- `calculadora.asm` — código-fonte MIPS Assembly da calculadora
- `README.md` — documentação do projeto
- `.gitignore` — exclusão de binários (`.jar`), temporários e configurações locais
- `.gitattributes` — normalização de fim de linha (`LF` para `.asm` e `.md`)
