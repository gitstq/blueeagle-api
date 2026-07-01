#!/bin/bash
#
# 蓝鹰AI网关 - cURL 调用示例
# BlueEagle AI Gateway - cURL Usage Example
#
# 官方文档: https://ahg.codes

API_KEY="YOUR_API_KEY"  # 从控制台获取 | Get from dashboard
BASE_URL="https://ahg.codes/v1"

# --------------------------------------------------
# 1. 使用 GPT-4o 进行对话
#    Chat with GPT-4o
# --------------------------------------------------
echo "=== GPT-4o Chat ==="
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "system", "content": "You are a helpful assistant."},
      {"role": "user", "content": "Hello, BlueEagle!"}
    ],
    "temperature": 0.7,
    "max_tokens": 2048
  }' | jq -r '.choices[0].message.content'

echo -e "\n"

# --------------------------------------------------
# 2. 使用 Claude 3.5 Sonnet 进行对话
#    Chat with Claude 3.5 Sonnet
# --------------------------------------------------
echo "=== Claude 3.5 Sonnet Chat ==="
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "claude-3-5-sonnet-20241022",
    "messages": [
      {"role": "user", "content": "Explain quantum computing in simple terms."}
    ],
    "temperature": 0.5,
    "max_tokens": 4096
  }' | jq -r '.choices[0].message.content'

echo -e "\n"

# --------------------------------------------------
# 3. 使用 Gemini 1.5 Pro 进行对话
#    Chat with Gemini 1.5 Pro
# --------------------------------------------------
echo "=== Gemini 1.5 Pro Chat ==="
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gemini-1.5-pro-latest",
    "messages": [
      {"role": "user", "content": "Write a Bash script to backup files."}
    ],
    "temperature": 0.3,
    "max_tokens": 2048
  }' | jq -r '.choices[0].message.content'

echo -e "\n"

# --------------------------------------------------
# 4. 流式输出 (SSE)
#    Streaming response (SSE)
# --------------------------------------------------
echo "=== Streaming Response ==="
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gpt-4o-mini",
    "messages": [
      {"role": "user", "content": "Tell me a short story."}
    ],
    "stream": true,
    "max_tokens": 1024
  }'

echo -e "\n"

# --------------------------------------------------
# 5. 列出可用模型
#    List available models
# --------------------------------------------------
echo "=== Available Models ==="
curl -s "${BASE_URL}/models" \
  -H "Authorization: Bearer ${API_KEY}" | jq -r '.data[].id'
