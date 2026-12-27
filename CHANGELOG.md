## 1.0.4

* Android: the native library is now built from unmodified Tailcat sources.
  Android hides the network interfaces from apps, and this package used to
  patch in a replacement so that connections could go direct instead of staying
  relayed. Tailscale's own fallback now covers this, so the patch is gone.
* The Tailcat version is the same as in 1.0.3
  ([`99a157626aa2`](https://github.com/tailscale/tailcat/commit/99a157626aa205966c71d416d581069b551a178e)),
  and nothing changes on the other platforms.
* No API changes.

## 1.0.3

* The native library is built from Tailcat's main branch at
  [`99a157626aa2`](https://github.com/tailscale/tailcat/commit/99a157626aa205966c71d416d581069b551a178e),
  [12 commits after v0.8.0](https://github.com/tailscale/tailcat/compare/b9491c13c63925af4119aca70bd21b1691ff3d5b...99a157626aa205966c71d416d581069b551a178e),
  for fixes that are not in a tagged Tailcat release yet. It still uses
  Go 1.27.4, and the C ABI is unchanged.
* A client that restarted with the same `privateKey` could take about
  5 seconds to reconnect. Fixed when both the client and the server use this
  version; it still works with older ones, with the old delay.
* A long-running server kept about 16 KB for every client it had ever seen.
  It now sets aside clients that have had no connection for 15 minutes and
  takes them back when they return.
* On a server with thousands of recent clients, new connections could fail
  because each new client made the server send a message to all the others.
  The server also does less work per packet when it has many clients.
* Behavior change: a server checks its allowlist again when a client it set
  aside returns. A client that connected before the first key was added with
  `TailcatServer.allowClient`, and is not on the list, is now refused at that
  point; before, it stayed admitted until the server closed.
* Updated Tailscale, wireguard-go, gVisor and Go cryptography libraries.
* No API changes.

## 1.0.2

* The native library is built from [Tailcat v0.8.0](https://github.com/tailscale/tailcat/releases/tag/v0.8.0)
  (upstream commit `b9491c13c639`) with Go 1.27.4. The C ABI is unchanged.
* `TailcatServer.close` and `TailcatClient.close` could hang after a few
  hundred recent short connections. Closed TCP connections now linger for
  5 seconds instead of 60, so new connections that reuse a recent port also
  stall far less often.
* A DERP map from `derpMapUrl` with a `null` region or node crashed the
  library; such entries are now ignored.
* A server's address could carry fewer than two relays, or none, when a
  region's node list started with STUN-only nodes.
* No API changes.

## 1.0.1

* Windows: a listener waiting a second or more for a connection, or a socket
  waiting as long for data, could fail with a `TailcatTimeoutException`; the
  listener closed and the socket stopped reading or writing. Fixed.
* No API changes.

## 1.0.0

First release: Dart bindings for [Tailcat](https://github.com/tailscale/tailcat)
through its C library, built from upstream commit `e00cdde6ff78` (C ABI
version 1).

* `TailcatServer` and `TailcatClient`: point-to-point WireGuard tunnels over
  Tailscale's relays and NAT traversal, with no account and no control plane.
* `TailcatSocket` and `TailcatServerSocket` implement `dart:io`'s `Socket` and
  `ServerSocket`, so `HttpServer.listenOn`, `HttpClient.connectionFactory` and
  WebSockets work over a tunnel.
* `TailcatDatagramSocket` and `TailcatDatagramListener` for UDP flows.
* `TailcatKeys` for persistent identities; servers can admit only listed
  client keys (`allowedClients`, `allowClient`).
* `TailcatClient.ping` measures relay latency; `discoPing` reports whether
  the path is direct or relayed.
* Addresses and keys are redacting `TailcatSecret`s; failures are a sealed
  `TailcatException` hierarchy.
* The native library is a code asset: downloaded and verified by the build
  hook by default, or supplied or built from source through user-defines.
* macOS, Linux, Windows, Android and iOS.
