# Changelog

## [1.0.8](https://github.com/kidager/telegram-bot-api/compare/v1.0.7...v1.0.8) (2026-12-31)


### Dependencies

* bump kidager/actions/token ([755215f](https://github.com/kidager/telegram-bot-api/commit/755215f1e88b53a0640336c832c0ce519dc4ef8f))


### Continuous Integration

* **dependabot:** monthly updates on the fourth Sunday ([1968f48](https://github.com/kidager/telegram-bot-api/commit/1968f480b7a35e21caf2537d0f4aae7eca3c5629))

## [1.0.7](https://github.com/kidager/telegram-bot-api/compare/v1.0.6...v1.0.7) (2026-12-21)


### Dependencies

* bump alpine from 3.24.3 to 3.25.1 in the minor-versions group ([e4cf40f](https://github.com/kidager/telegram-bot-api/commit/e4cf40f972fb09adff79cd74639c92f257ea2fb6))
* bump docker/login-action ([a0f8ae9](https://github.com/kidager/telegram-bot-api/commit/a0f8ae9833a1cc432b6767a09cb8c083cc23e601))

## [1.0.6](https://github.com/kidager/telegram-bot-api/compare/v1.0.5...v1.0.6) (2026-12-20)


### Dependencies

* **bot-api:** update telegram-bot-api to Bot API 10.5 ([7d347c7](https://github.com/kidager/telegram-bot-api/commit/7d347c763a081e2f5c456f367b13c62fa7070fd2))
* bump alpine from 3.24.2 to 3.24.3 in the minor-versions group ([#15](https://github.com/kidager/telegram-bot-api/issues/15)) ([d7fb6f4](https://github.com/kidager/telegram-bot-api/commit/d7fb6f4509c1a6789a711d6c57f378c7e365f563))
* bump docker/login-action ([7fd2655](https://github.com/kidager/telegram-bot-api/commit/7fd2655e6898c7f65f27dc66c6595a6e1af28565))


### Continuous Integration

* **build:** start the server and check it answers HTTP ([086b341](https://github.com/kidager/telegram-bot-api/commit/086b341844ec68cd1fcc3ec4ac853b2da2cbfd26))
* **deps:** weekly PR to the newest Bot API version ([d342832](https://github.com/kidager/telegram-bot-api/commit/d342832bff8021a97c14f469a14a294385b6fd40))

## [1.0.5](https://github.com/kidager/telegram-bot-api/compare/v1.0.4...v1.0.5) (2026-10-12)


### Continuous Integration

* **release:** release through kidager-bot ([1609b5b](https://github.com/kidager/telegram-bot-api/commit/1609b5ba97da3f6cd1c47a9b927a64b859d02b3b))

## [1.0.4](https://github.com/kidager/telegram-bot-api/compare/v1.0.3...v1.0.4) (2026-09-27)


### Miscellaneous Chores

* **release:** drop last-release-sha now that v1.0.3 exists ([75ea384](https://github.com/kidager/telegram-bot-api/commit/75ea3846f249dac1868046ea18f8704ffe4f58e1))


### Continuous Integration

* **build:** only build when the image inputs change ([f7eb865](https://github.com/kidager/telegram-bot-api/commit/f7eb8656c1b0945e219cb0709774c8e8399a23a0))
* move runners to ubuntu-26.04 ([109b7e5](https://github.com/kidager/telegram-bot-api/commit/109b7e5c17f9630c4ae30ec4557daadcb082a80f))
* **release:** pin runners to ubuntu-24.04 ([95f1128](https://github.com/kidager/telegram-bot-api/commit/95f11283105b24358f537362bdb2dd206a626484))
* skip redundant builds, move to ubuntu-26.04, drop last-release-sha ([8f88805](https://github.com/kidager/telegram-bot-api/commit/8f88805bcb9d72866d801e7b1c51c9d1a86a24bd))

## [1.0.3](https://github.com/kidager/telegram-bot-api/compare/v1.0.2...v1.0.3) (2026-09-27)


### Bug Fixes

* **ci:** read the version from stderr in the smoke test ([2ffb5ea](https://github.com/kidager/telegram-bot-api/commit/2ffb5eabf642a3424e937a2539c64725a3abaec4))


### Performance Improvements

* **ci:** fast native multi-arch builds and release-please ([a6969a5](https://github.com/kidager/telegram-bot-api/commit/a6969a5da29c8891749b9985064f4be6a27c6a66))
* **docker:** build with clang and ccache, pin alpine by digest ([8fafd8c](https://github.com/kidager/telegram-bot-api/commit/8fafd8c2d183dac549667127c430b41979023b79))


### Continuous Integration

* **build:** add native multi-arch PR build with caches and weekly clean build ([b2c1c7d](https://github.com/kidager/telegram-bot-api/commit/b2c1c7d6c0b9c22ce2110b5fa0fe0b8a8354cd44))
* **build:** drop the weekly clean build, rely on dependabot PRs ([b88a77f](https://github.com/kidager/telegram-bot-api/commit/b88a77f1d634c3c45c5c489b28cb3490399e1632))
* **deploy:** build each arch on a native runner and merge the manifest ([b8b761c](https://github.com/kidager/telegram-bot-api/commit/b8b761ca8dedb4d6d01f4ab8d33df0a27d162601))
* **release:** add release-please ([bd29dec](https://github.com/kidager/telegram-bot-api/commit/bd29dec7e5929a15247b3f7d158302c3f52874a5))
* **release:** publish images from the release-please workflow without a PAT ([2f55664](https://github.com/kidager/telegram-bot-api/commit/2f55664cae114b73c35cfc0c0e5fdd174ca0a5da))
