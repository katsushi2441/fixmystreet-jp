FixMyStreet を公開URL <https://…> で使えるようにしてください。
conf/general.yml-jp の BASE_URL と EMAIL_DOMAIN・CONTACT_EMAIL を書き換え、STAGING_SITE を 0 にし（1 のままだと通報のメールが担当部署に行かない）、docker compose restart fixmystreet nginx を実行し、公開URLでトップページと /report/new が日本語で開くことを確認してください。HTTPS は Caddy のリバースプロキシで用意し、設定ファイルも残してください。
