# FAQ

**Why email login instead of QR?**  
Standalone Quest cannot scan the TV QR with a phone. Proton Pass on Quest uses email/password (+ SSO) with the virtual keyboard; this project mirrors that. QR only works if the headset is mirrored to a TV.

**Why a from-source build?**  
Official Proton APK disables `MainActivity` and exposes a `RoutingActivity` alias. Horizon OS rejects that alias target. The Quest patch enables a real `MainActivity` and forces `IsTvCheck` false on Oculus/Quest. The packaging flavor installs as `ch.protonvpn.android.quest` (not the Play Store id).

**Same Proton account?**  
Yes — email/password or SSO for your Proton VPN account.

**What license is this under?**  
GPL-3.0-or-later — same family as Proton VPN Android and Proton Pass. Packaging, patches, and the companion launcher stay GPL; you cannot relicense the combined Quest build as MIT/Apache. See [LICENSE](../LICENSE) and [NOTICE](../NOTICE).

**Does SSO work on Quest?**  
Partially. Email/password is the reliable path. Org SSO uses the same `LoginSsoActivity` as phone Android, but Custom Tabs / WebView IdP handoff and the `protonvpn://…/sso/login` deep-link return often fail or need Quest Link + keyboard assist. Details: [sso-horizon.md](sso-horizon.md).

**Can I download a CI-built Quest APK?**  
Yes, optionally — run the **CI** workflow manually (or push a `v*` tag) and download the `ProtonVPN-quest-debug` artifact. Local `./scripts/install-quest.sh` and GitHub Releases stay the supported primary path. Details: [ci-apk.md](ci-apk.md).
