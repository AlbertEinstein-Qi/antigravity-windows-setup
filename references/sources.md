# 资料与验证边界

官方资料核查日期：2026-12-07。后续应重新查看官方文档，不将此日期的名单永久硬编码为规则。

- Google Antigravity 官方下载：https://antigravity.google/download/
- Google Antigravity FAQ（账号类型、年龄、地区、支持）：https://antigravity.google/docs/faq/
- Google 账号服务条款地区：https://policies.google.com/terms
- Google 账号真实地区更正申请：https://policies.google.com/country-association-form
- Google 第三方授权管理（如确需重新授权，由本人操作）：https://myaccount.google.com/connections
- Google AI 开发者论坛：https://discuss.ai.google.dev/
- 地区错误参考（论坛个案，不代表普遍原因）：https://discuss.ai.google.dev/t/antigravity-2-33-0-on-windows-returns-location-not-eligible-403/202524
- IP 地理位置纠错：https://support.google.com/websearch/workflow/9308722
- Agent Skills 格式：https://agentskills.io/specification
- Codex 技能目录参考：https://developers.openai.com/api/reference/cli

## 实测经验（已匿名化）

原案例使用 Windows 11、v2rayN mixed 10808、Antigravity App 2.35.1/2.38.0。普通系统代理下 OAuth 请求超时；开启 TUN 曾使登录可进行。单独 HTTP_PROXY/HTTPS_PROXY 仍出现加载模型超时；组合环境变量和 --proxy-server 后，错误转变为地区资格拒绝。curl 经代理访问 OAuth endpoint 收到 HTTP 404，确认该接口网络可达。后来在另一网络出口条件下，原账号在 TUN 关闭时实际收到模型回复。这证明该组合在原案例中曾有效，但无法单凭该案例证明每项参数都必要，也不能证明所有代理节点均可用或服务地区限制可以消除。香港在官方名单中，不代表所有标称香港的 IP 均被正确判定。遇到误判应联系官方支持。

本 Skill 在 Linux 制作环境中完成内容、脚本与归档静态检查；新快捷方式脚本尚未在 Windows COM 环境真实执行验证。Agent 应在用户电脑上按照验收清单逐项验证，不得把静态检查当成 Windows 实测。
