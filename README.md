## Gemfile に書くこと

`Gemfile` には以下が入ってることを確認してください。

```ruby
gem "dotenv"
gem "ruby-openai"
```

インストール：

```bash
bundle install
```

---

## .env に書くこと

プロジェクト直下に `.env` を作って、これを書いてください。

```env
OPENAI_API_KEY=sk-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

---

## ルーティング（動作イメージ）

* `GET /` ：入力フォーム表示（index）
* `POST /chat` ：prompt を送って AI の返答を受け取り、結果ページ表示（result）

---
