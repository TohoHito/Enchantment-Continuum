# Enchantment Continuum (Minecraft 26.4)  
Minecraft Datapack
> [!IMPORTANT]
> **Minecraft: Java Edition 専用です。**
> Bedrock Edition（統合版）では**使用できません。**  
# About  
公式要素としてありそうでないエンチャントや、世界観を大幅に損なわない(主観)エンチャントを100個以上集めたデータパックです。  
- バニラのエンチャントシステムがそのまま使えます。
- データパックでありがちなブン投げエンチャントはしなくてOK。
- マルチプレイにも対応。
# Caution
**このプロジェクトは現在α版です。大事なワールドに導入するときは必ずバックアップを取ってください。**  
ワールドにおかしな影響を与える可能性や、今後のアップデートで仕様が大きく変更され、以前のバージョンとの互換性が失われる可能性があります。
# Installation  
## 対応環境
**Minecraft: Java Edition**  
対応バージョンは、Releasesを参照してください。  
## ファイルのダウンロード  
1. [Releases](https://github.com/TohoHito/Enchantment-Continuum/releases)から最新版のファイルをダウンロード  
2. ファイルをわかりやすい場所に移動する。展開は不要。
## 新規ワールドにインストールする場合  
1. 「シングルプレイ」メニューの中で、「ワールド新規作成」をクリック  
2. 右上の「その他の設定」をクリック  
![その他の設定の場所を案内](assets/README/その他の設定.png)  
3. 「データパック」をクリック  
4. エクスプローラーなどのファイルマネージャーから、ダウンロードしたzipファイルを**そのまま**Minecraftの画面にドラッグ&ドロップ  
5. 「次のパックをMinecraftに追加しますか?」と表示されるので、「はい」をクリック  
6. 「利用可能」にこのデータパックが表示されるので、カーソルを合わせると出現する右矢印をクリックして、「選択中」に移動  
7. 「完了」を選択  
8. あとは、いつもどおりワールドを作成するのみ。
## 既存ワールドにインストールする場合  
1. 「シングルプレイ」メニューの中で、導入するワールドを選択して、左下の「編集」をクリック  
![編集の場所を案内](assets/README/編集.png)  
2. 「ワールドフォルダーを開く」をクリックする。  
「バックアップフォルダーを開く」**ではない。**  
![ワールドフォルダーを開くを案内](assets/README/ワールドフォルダーを開く.png)
3. エクスプローラー等ファイルマネージャーが開くので、開いたワールドフォルダーに、ダウンロードしたzipファイルを**そのまま**コピーする  
4. Minecraftの画面に戻って、「保存」をクリック  
先ほど開いたファイルマネージャーは閉じてよい。  
5. 導入完了。あとは遊ぶだけです。  
# Known Limitaions  
## **データパックの削除には対応していません。**  
- カスタムエンチャントが付与されたアイテムを含むワールドから本データパックを削除すると、ワールドの読み込みに失敗する可能性があります。  
- 一度導入したワールドでは、原則としてデータパックを有効なまま使用してください。
<details>
<summary>技術的詳細</summary>
Minecraftの仕様上、カスタムエンチャントを使用したデータパックは、削除するとワールドを読み込めなくなってしまうことがある。
</details>  

## ワールドに入るとき、毎回バックアップを取るか確認されます。  
- カスタムエンチャント機能は、Minecraftでは試験的な機能として扱われています。  
- そのため、ワールドに入る際にバックアップを促す警告が表示されます。  
- 安定版リリース以降、バックアップは必須ではありませんが、万一に備えて作成しておくことを推奨します。  
~~おいMojang何年本実装から逃げる気だ~~  
## ゲームのアップデートで、データパックが読み込めなくなったり、うまく動かなくなることがあります。  
- データパックの実装は、Minecraft本体の仕様に大きく依存しています。  
- そのため、ゲームをアップデートすると、データパックを導入したワールドが読み込めなくなってしまうことがあります。  
- なので、ゲームバージョンは固定して遊ぶことを推奨します。  
# Usage  
- 本データパックの追加エンチャントは、バニラのエンチャントと同じように扱うことができます。  
- つまり、基本的にエンチャントテーブルや金床で付与し、砥石で剥がすことができます。  
- バニラと同様、エンチャントテーブルでは入手できないエンチャントも存在します。  
- また、一部には特殊な条件下で手に入るものも。あなたの持ち歩いている新品の本が、いつの間にかエンチャントの本に変化しているかも。  
# Enchantment List  
> [!IMPORTANT]
> このセクションにはネタバレを含みます。  

現在、エンチャント一覧は準備中です。  
# For Developers  
## JP  
「Enchantment Continuum」は、個人によって開発され、オープンソースとして公開されているプロジェクトです。

バグ修正や互換性の向上といったコントリビューションは歓迎しますが、本プロジェクトはボランティアベースで運営されています。そのため、継続的なメンテナンスやサポート、および提供されたコントリビューションの受け入れが保証されているわけではありません。

詳細については、[CONTRIBUTING.md](CONTRIBUTING.md)を参照してください。
## EN  
Enchantment Continuum is an independently developed project released as open source.

While contributions such as bug fixes and compatibility improvements are welcome, this project is maintained on a voluntary basis. Ongoing maintenance, support, and acceptance of contributions are not guaranteed.

For more details, please refer to [CONTRIBUTING.md](CONTRIBUTING.md).  
# License  
## JP  
このプロジェクトはMITでライセンスされています。詳細は、[LICENSE](LICENSE)を参照してください。
## EN  
This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.  
# Credits
## 開発ツール
- Visual Studio Code
- Minecraft Java Edition  
- Datapack Helper Plus by Spyglass  
## 使用AIツール  
- ChatGPT  
- Claude  
- Gemini
## 資料
- [Minecraft Wiki](https://minecraft.wiki/)

