# Samuel Captura

Aplicativo Windows para capturar regiões da tela, tela inteira e GIFs, com editor integrado para anotações.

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
dotnet build -c Release
```

Para gerar um executável independente:

```powershell
dotnet publish -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true -o publish
```

O executável será gerado em `publish\SamuelCaptura.exe`.

## Licença
Este projeto mantém a licença MIT do projeto-base Snap-Tool. Consulte [LICENSE](LICENSE).
