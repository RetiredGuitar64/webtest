require "kemal"

get "/" do |env|
    <<-HTML
  <!DOCTYPE html>
  <html lang="zh-CN">
  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>啊哈哈哈</title>
    <style>
      body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: #f5f7fb;
        color: #222;
      }

      .container {
        max-width: 800px;
        margin: 60px auto;
        background: white;
        padding: 40px;
        border-radius: 16px;
        box-shadow: 0 8px 24px rgba(0,0,0,0.08);
        text-align: center;
      }

      h1 {
        margin-bottom: 12px;
        color: #2c3e50;
      }

      p {
        color: #666;
        line-height: 1.7;
        margin-bottom: 24px;
      }

      img {
        width: 220px;
        border-radius: 12px;
        margin-bottom: 24px;
      }

      .btn {
        display: inline-block;
        padding: 12px 24px;
        background: #4f46e5;
        color: white;
        text-decoration: none;
        border-radius: 10px;
        transition: 0.2s;
      }

      .btn:hover {
        background: #4338ca;
      }
    </style>
  </head>
  <body>
    <div class="container">
      <h1>Hello there</h1>
      <p>
        我可以猜到屏幕前的你是谁<br>
      </p>

      <div>
      <a class="btn" href="/whoisthis" target="_blank">克隆自己</a>
      </div>
    </div>
  </body>
  </html>
  HTML
end

get "/whoisthis" do |env|
  send_file env, "/home/ecs-user/project/web/public/solo.jpg"
end

Kemal.run
