# MimirTalk AI 角色聊天接入说明

此改造保留原有 WebUI，新增 OpenAI 兼容的聊天接口与本地持久化记忆。默认不预设具体角色；你可以先选择一个联系人进行调试。

## 1\. 配置 API

打开 `mimirtalk\\\_webui/data/ai\\\_config.json`，填写你选择的模型服务商提供的 API Key，并按服务商文档设置 `base\\\_url` 和 `model`。示例默认值指向 DeepSeek 的 OpenAI 兼容接口；API 调用通常需要单独的 API 额度，免费聊天 App 的额度不等于 API 免费额度。

```json
{
  "enabled": true,
  "provider": "OpenAI-compatible",
  "base\\\_url": "https://api.deepseek.com/v1",
  "api\\\_key": "data\\\\ai\\\_config.json",
  "model": "deepseek-chat",
  "temperature": 0.8,
  "max\\\_tokens": 700,
  "timeout\\\_seconds": 90
}
```

请勿把 API Key 发给别人或上传到公开 GitHub 仓库。此版本由本地后端读取密钥，不会把密钥发送到网页前端。

## 2\. 选择要调试的角色

编辑 `mimirtalk\\\_webui/data/ai\\\_characters.json`。角色 ID 可在 `mimirtalk\\\_webui/data/chat\\\_contacts.json` 中查看。为目标角色填写 `system\\\_prompt`，说明性格、说话风格、背景、与用户的关系和回复长度。例如，若目标角色 ID 是 `10170`，可将 `characters` 写成：

```json
{
  "10170": {
    "system\\\_prompt": "你正在扮演《深空之眼》中的某角色。请按官方设定、性格和语气自然聊天；默认使用简体中文，回复简洁，不确定的设定不要编造。"
  }
}
```

没有单独配置的角色会使用通用提示词。

## 3\. 使用

1. 运行原来的 `启动WebUI.cmd`。
2. 打开或创建一个单人角色聊天项目。
3. 确认当前发言者是“管理员”，然后发送文字。
4. 后端请求模型，成功后角色回复会以该角色的头像和气泡加入聊天记录。

## 4\. 长期记忆

对话会按“项目 ID + 角色 ID”保存在 `mimirtalk\\\_webui/data/ai\\\_memory/` 中。关闭并重新启动程序后记录仍会保留。为控制 API 消耗，每次请求只把最近 40 条记忆消息发给模型；更早的记录仍保存在本地，但当前版本不会自动总结全部旧记录，因此它实现的是“跨重启保存 + 最近对话上下文”，还不是可自动提取用户事实的完整长期语义记忆。后续可以再增加自动记忆摘要。删除对应 JSON 文件即可清除该角色在该项目中的 AI 记忆。

## 5\. 注意

* 这是第一版接入，需先配置有效的 API Key 才能真正生成回复。
* 群聊不自动触发 AI 回复，避免多角色逻辑尚未配置时误触发。
* 如果接口报错，先检查 API Key、模型名、Base URL、网络连接和服务商余额/额度。

