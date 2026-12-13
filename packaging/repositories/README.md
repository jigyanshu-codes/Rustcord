# RustCord package repositories

Download signed or unsigned build assets from [RustCord Releases](https://github.com/jigyanshu-codes/Rustcord/releases). The Release workflow does not require or publish a package mirror.

The optional Package repositories workflow can generate a repository from a RustCord release. Deploy it only after configuring GitHub Pages, the repository signing key and the RPM/pacman/APT settings for your mirror. Use the GitHub Actions artifact to inspect the generated site before deploying. Never use an upstream project's signing key or repository URL for RustCord.

Set `RUSTCORD_FINGERPRINT` to the independently verified RustCord signing key fingerprint before running the optional repository setup script.
