# Install On Apple Watch

## Requirements

- Private Mac with current Xcode
- iPhone paired with the target Apple Watch
- Apple Watch unlocked
- iPhone unlocked
- Same private WLAN for Mac, iPhone, and Watch
- No VPN or network filter blocking Bonjour/mDNS
- Developer Mode enabled on iPhone and Watch

## Xcode Setup

1. Open `AppleSeilspringzaehler.xcodeproj`.
2. Open `Xcode > Settings > Accounts`.
3. Add the private Apple ID.
4. Select target `AppleSeilspringzaehler Watch App`.
5. Open `Signing & Capabilities`.
6. Enable `Automatically manage signing`.
7. Select `Armen Mnatsakanyan (Personal Team)`.

The project currently contains:

```text
DEVELOPMENT_TEAM = KLH7J9Q4L1
```

If another account/team is used, update the team in Xcode.

## Device Setup

1. Connect iPhone via cable.
2. Trust the Mac on iPhone.
3. Keep iPhone unlocked.
4. Unlock Apple Watch.
5. Keep Apple Watch nearby or on charger.
6. Confirm Developer Mode prompts on both devices.

## Run

1. Select `Apple Watch von Armen` as Xcode destination.
2. Press Run.
3. Allow Xcode to register devices/create profiles if prompted.
4. Allow Keychain access if prompted.

## Developer Mode

On iPhone:

```text
Settings > Privacy & Security > Developer Mode
```

On Apple Watch:

```text
Settings > Privacy & Security > Developer Mode
```

If Developer Mode is not visible on Watch, attempt one Xcode run first, then check again.

## Troubleshooting

If Xcode reports:

```text
Transport error
Control channel connection timed out while in state preparing
```

then Xcode can see the Watch in its device list but cannot open the remote control channel.

Check:

```sh
xcrun devicectl list devices
ping AppleWatch-von-Armen.coredevice.local
ping iPhone-von-Armen-Mnatsakanyan-2.coredevice.local
```

If the `.coredevice.local` hostnames do not resolve:

1. Disable VPN.
2. Disable firewall temporarily.
3. Avoid guest/corporate WLAN.
4. Restart Bonjour:

```sh
sudo killall -HUP mDNSResponder
```

5. Quit and reopen Xcode.
6. Retry in `Window > Devices and Simulators`.

On the corporate Mac this failed because `.coredevice.local` did not resolve. Continue on a private Mac/private WLAN.
