# Samuel Captura

Aplicativo Windows para capturar regiões da tela, tela inteira e GIFs, com editor integrado para anotações.

## Instalação no Windows
1. Baixe o pacote **Samuel-Captura-Windows-x64.zip** na seção Artifacts da compilação.
2. Extraia todos os arquivos para uma pasta.
3. Execute `Instalar.bat`.
4. O instalador copia o programa para `%LOCALAPPDATA%\Programs\Samuel Captura`, cria atalhos no menu Iniciar e registra o desinstalador em Aplicativos instalados do Windows.

## Desinstalação
- Abra **Desinstalar Samuel Captura** no menu Iniciar; ou
- Execute `Desinstalar.bat` na pasta extraída do pacote.

O desinstalador remove o aplicativo, atalhos e registro de desinstalação. Capturas e configurações pessoais são preservadas.

## Recursos
- Captura de região, tela inteira e gravação de região em GIF.
- Atalhos globais configuráveis.
- Seleção inteligente de janelas e controles ou seleção livre.
- Editor com retângulo, elipse, linha, seta, marca-texto, caneta e texto.
- Histórico de capturas com seleção múltipla.
- Cópia para a área de transferência e salvamento de imagens.
- Execução na bandeja do sistema.

## Atalhos padrão
| Ação | Atalho |
|---|---|
| Capturar região | `Ctrl+Shift+S` |
| Capturar tela inteira | `Ctrl+Shift+F` |
| Gravar GIF | `Ctrl+Shift+G` |

Os atalhos podem ser alterados nas configurações.

## Compilar
Requer o [.NET 8 SDK](https://dotnet.microsoft.com/download/dotnet/8.0) em Windows.

```powershell
dotnet build SnapTool.csproj -c Release
dotnet publish SnapTool.csproj -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true -o publish
```

## Licença
Este projeto mantém a licença MIT do projeto-base Snap-Tool. Consulte [LICENSE](LICENSE).
