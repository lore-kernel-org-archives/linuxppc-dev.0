Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48075606A31C
	for <linuxppc-dev@archiver.kernel.org>; Sat, 28 Nov 2026 21:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4j0j7My
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jcNNS2XMzz2xL4;
	Sun, 29 Nov 2026 08:15:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip=172.105.4.254 arc.chain=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795890709;
	cv=pass; b=PEsN98Vf8IOXOWpmgYF/p0YwWjE4i7bWu0il69bSshGGBy7VocVJYyIPKWOB0JNhbXkMBjd+Kw/u6EQB8ZQtkXr+V840HHXLhIdMrFVYLWzAvGurQ6g1UIcAHaedk+cDeYeY5PAItU8g9O3cQk4nVy7bNK7zxsBmxmvuA5UK4XsRg9hpuCAYlVH8rTUYDr6cf1dFvMWjfh1vUZyo4oalg6Rf5K1m+hHnglfuNJRrPXXxe++QTWmPIgs4EJrJQLUjgaIISafJd1IrPhlzOlLPg9EQL96S5ZVEq0c/QYkoFLEFE19UatCX/4Q76v7DvGg3D9d9H4B9Qw+sU3+xf1lAwg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795890709; c=relaxed/relaxed;
	bh=o1XSm4J5nhqeGBV2G+qWxlAsdEmlCxKoUR4PklRlaSo=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:Cc; b=niKTSHok4jgi00Uj8hy4WuMP1648qqT2u95d2yclnZgc8lUEbRghddqEkHB9LN3XPUP8tyT4hJmerjOVFwBx52y7smbr0sCpUx6b6eMM3mJL+ygOx39GiMiaIRukgLis932hsOudn8pSyGdE4y9O+HiKXOuwPCfZSWN3A1APZUHQvM62aIENW4hO5jBBgEyIfn6ACRSAZe/Br31DjrgZqg7ctjVww5cazzCuv2aFVPI2eeTJq6d2+QorC181vzflwhI6hzpgFoKJbPna0sx8TLxYaQSLtXok8AYkDSLaeVpY1jbO5s1Pziksi8yitv4haiKRAzCagBK+keL5HcVkbA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4j0j7My; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=devnull+dickson.wu.certik.com@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4j0j7My;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=devnull+dickson.wu.certik.com@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jcJll5zwqz2xGw
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 29 Nov 2026 05:31:47 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BC356613A9;
	Sat, 28 Nov 2026 18:31:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795890704;
	b=NNLzSFmHnxNPTybX5bQWBxAsxQLjdLwen2ufi0WOGpRBquBd8TvodoYk/QxeGu/Z1hk+
	 cDvga95y0GSFmt8ntjvb1k602RRITaAjVkQPfumm+T9z5bLjLS4HXmausbdWyVKaw5OrI
	 QymxIZjdeOP0w+sEdfWUWLbz4PKEikK19t+yXFcNdZspXZYRDe7Audk0g9UE0laI83FkR
	 cd7c12RBkQA9A9GUsoUftNZdgZArQTXPY/9gzM2d6mLzWNV9gbWJsvpiqpDMtLrfFjeXy
	 Kediiach5sI/ZyOFDWsTsiQUJOyGwrRj7TGWtcxrJyg52fwUDAWubeyPI213ddaCw6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795890704;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=o1XSm4J5nhqeGBV2G+qWxlAsdEmlCxKoUR4PklRlaSo=;
	b=OQziN7il/SYS3wV98pMJo6gkg+A0A3+t/4+9x7xJ/qRzQAEeRxdkuVN/xNpp/sSRX3hA
	 sKTLAV7z5YUpTfPyXTslhWipB7zAyEhg6vKi+aTK5da7SNx7ZzKDYz7UU7Mxgp8DdWWEa
	 JNi6tIYwkJ5X1g19XPJe1d+dMAfa4HI40ajJkRsA90DaCafrW+slQKNSZ0bwFf3UtTNeB
	 dkXASRGFRbPLi3LD9InC6C6CRtSrbCTYHjhK/lWrlOJk/YEYazgg1CaPxYKtXQHnixCAH
	 Oy8Gj8X1EWwmBPNC3vCi/aUd+eM7tVn/kve49a0+Jsw/U/E8pHBQz7whMmK9+O3Wcgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E60C51F000C1;
	Sat, 28 Nov 2026 18:31:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795890704;
	bh=o1XSm4J5nhqeGBV2G+qWxlAsdEmlCxKoUR4PklRlaSo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=R4j0j7MyA8GmY2z6zLA2e/xm9A5jT2ao5ln5U3lE5vp5/apvtT6/3OGzd9h686k48
	 /x8w93jWigNNL1BaVeXT1j+rp4Hq1MjnyNi9wm0iD4K0j5IgYw0DhDbo0nDwlQMdf3
	 KGWM+t7YuEmN/B/q3Mux9ldjYpopiz9xfWymsbrAMR9lf95FSMtpaTCHaAUEOC4Eqm
	 nUDhdAbETxUmJZqBKB6sjb16pNBfCp0iD491HodFe0IivDUjiw6f74XbLlXKJ+6JeY
	 qGRG5NnLg8QuJS/Ht0G/t4kahHOkxCmk0W1NGXw15/q2w1fypnVJnKJGGd5A3dUdPT
	 nfJ7hEDrwTyCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 71F754E1D4;
	Sat, 28 Nov 2026 18:31:43 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 28 Nov 2026 18:23:46 +0000
Subject: [PATCH 6.12.y] crypto: nx - fix nx_crypto_ctx_exit argument
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-nx-612-v1-1-7610a67512f3@certik.com>
X-B4-Tracking: v=1; b=H4sIADEcC2sC/yWMQQrCMBAAv1L27Faz6lb8inhI0tVGJJFslUrp3
 03scYZhZlDJQRTOzQxZPkFDigXMpgE/2HgXDH1hoB2xMXTCOCEbQhahjln2x0MHJX5luYXpP7o
 At4baL1xXr2/3ED/WSy2dVUGXbfRDVSqxH1N6YvXb9Q7L8gORPdlmmQAAAA==
X-Change-ID: 20261128-nx-612-6ee2766e3547
To: stable@vger.kernel.org
Cc: Sam James <sam@gentoo.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
 Eric Biggers <ebiggers@kernel.org>, leitao@debian.org, 
 Nayna Jain <nayna@linux.ibm.com>, 
 Paulo Flabiano Smorigo <pfsmorigo@gmail.com>, linux-crypto@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795890225; l=3358;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=aB4HR+znA9D6EQ8XLQLZ4whL3VZ/EVrQCTXfZ2ow9oc=;
 b=P640s0WQ+DNkyjd7te2JL8BcjfeBU5hCvfXQ9A5yBTz3enPCx7ZTLjTzhXk5blYaJa8wZNTZe
 gi2JUsneFSiCJjsSkyLQgBvdWUM0Y6sxFGIzhC9JACWfzcin90VNiM+
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sam James <sam@gentoo.org>

commit 4e67f504ee9ded15e256b64f4fde150e917381d7 upstream.

nx_crypto_ctx_shash_exit calls nx_crypto_ctx_exit with crypto_shash_ctx(...)
but crypto_shash_ctx gives a nx_crypto_ctx *, not a crypto_tfm *.

Fix the type in nx_crypto_ctx_exit and drop the bogus crypto_tfm_ctx
call.

This fixes the following oops:

  BUG: Unable to handle kernel data access at 0xc0403effffffffc8
  Faulting instruction address: 0xc000000000396cb4
  Oops: Kernel access of bad area, sig: 11 [#15]
  Call Trace:
   nx_crypto_ctx_shash_exit+0x24/0x60
   crypto_shash_exit_tfm+0x28/0x40
   crypto_destroy_tfm+0x98/0x140
   crypto_exit_ahash_using_shash+0x20/0x40
   crypto_destroy_tfm+0x98/0x140
   hash_release+0x1c/0x30
   alg_sock_destruct+0x38/0x60
   __sk_destruct+0x48/0x2b0
   af_alg_release+0x58/0xb0
   __sock_release+0x68/0x150
   sock_close+0x20/0x40
   __fput+0x110/0x3a0
   sys_close+0x48/0xa0
   system_call_exception+0x140/0x2d0
   system_call_common+0xf4/0x258

.. which came from hardlink(1) opportunistically using AF_ALG.

The same problem exists with nx_crypto_ctx_skcipher_exit getting a context
it wasn't expecting, but apparently nobody hit that for years.

Cc: Eric Biggers <ebiggers@kernel.org>
Cc: stable@vger.kernel.org
Fixes: bfd9efddf990 ("crypto: nx - convert AES-ECB to skcipher API")
Fixes: 9420e628e7d8 ("crypto: nx - Use API partial block handling")
Acked-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Eric Biggers <ebiggers@kernel.org>
Reported-by: Calvin Buckley <calvin@cmpct.info>
Tested-by: Calvin Buckley <calvin@cmpct.info>
Suggested-by: Brad Spengler <brad.spengler@opensrcsec.com>
Signed-off-by: Sam James <sam@gentoo.org>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
[ adapted to 6.12.y: pass the skcipher tfm to the legacy exit helper ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
This one never made it to 6.12.y. The shash half of the upstream fix
doesn't apply here, since 6.12 predates 9420e628e7d8, but the skcipher
half does: nx_crypto_ctx_skcipher_exit() still passes the skcipher ctx
where nx_crypto_ctx_exit() expects a crypto_tfm. The backport passes
crypto_skcipher_tfm(tfm), so the exit finds the same nx_crypto_ctx
that the aes_*_init() helpers set up through crypto_skcipher_ctx().

Tested on 6.12 (e2e4b92c2b2a): big-endian ppc64 pSeries W=1
cross-build of drivers/crypto/nx, base vs patched, no new warnings.
Build-only - I don't have NX hardware, so nothing ran.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 drivers/crypto/nx/nx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/nx/nx.c b/drivers/crypto/nx/nx.c
index 010e87d9da36..e9186ff33945 100644
--- a/drivers/crypto/nx/nx.c
+++ b/drivers/crypto/nx/nx.c
@@ -756,7 +756,7 @@ void nx_crypto_ctx_exit(struct crypto_tfm *tfm)
 
 void nx_crypto_ctx_skcipher_exit(struct crypto_skcipher *tfm)
 {
-	nx_crypto_ctx_exit(crypto_skcipher_ctx(tfm));
+	nx_crypto_ctx_exit(crypto_skcipher_tfm(tfm));
 }
 
 void nx_crypto_ctx_aead_exit(struct crypto_aead *tfm)

---
base-commit: e2e4b92c2b2a3ae78423cb343951cb5d2241b405
change-id: 20261128-nx-612-6ee2766e3547

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>



