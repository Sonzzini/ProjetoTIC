# App Diário

## Funcionalidades:

Permite o registro da emoção do dia, em que é utilizado o FoundationModels para gerar 3 emojis que representam a descrição do dia fornecido pelo usuário.

Nisto cada registro é persistido via SwiftData.

Além disso, o usuário pode visualizar um destes registros, encontrando o texto de descrição original fornecido e os emojis gerados.

Também, é possível realizar a deleção de um registro.

## Código:

A arquitetura do app está organizada via MVVM (Model-View-ViewModel), utilizando um Design System para padronizar os elementos visuais.

É utilizado, também, extensions para melhor organização das Views e por conveniência.

## Planos futuros:

Finalizar o envio de feedback sobre a geração dos emojis para o meu email.
