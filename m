Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4638D606A332
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 01:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVrTzUg+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsNck3S60z3bRp;
	Sun, 20 Dec 2026 12:11:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797729062;
	cv=none; b=bQ4Vli//7EdmGfypDwUq0c2dsFtZEE3pd/DPtWFPUVjCqZBrFecLnFge1fyL5MYiy663umo9QUpakqm5pz2raUxh+TevKo5bYhSdxmL50QpvkUQBBGqVR74cxt7gWymswQ7Tbc9AZs2Vu38BHbK60B3xzfOr83KY04PSoCogr2ZkisAhn37kiQgcsqGj6604eEo5a1Cgbb0gcDtymKSTloiBKu4SnUUW/nTxVLW2LAWX3wz6V59Qj/RFfgLAkaxi+IbOesCwia7ru8Sf2huytkoI5VdMpxk4bQIHN8K3y+Q74c5BNluNczPC+wAd1oX/Df02ezHsFTt3ok5u13mvrA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797729062; c=relaxed/relaxed;
	bh=NQ+7/BfE/mJzdl5siDY/MZhExnuY0ugWVT+HoWBRqlM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Lfq3YYo0BfXJz5ioDaSRzpjJJ+H0PLWds8TUQxS+LX2ia5oOIOOrg8/YAifl9oM/ytiSB1GGrblAkz3a81ZUvT8ZZvtyPcjlG5MbyOmxLSxk/ZxGvQ05P9Ox303bjQwb95qVvFMUO8rYRfgS1LxJbbJvOqnQp+BvPxGZ7ak9vmiWvB4AHKz42Na85QR3xCGOeowsQoqyN3n0rcnW/zjFmFNMY/bkk7NB8aXwr21brU9L5BrFMkQSH3v/q3wpLKxkn+Nd7iwSJRT9/Xn0I4c6sS8HqchmrgM6ZloLNlDRK8mKsDs3m9SNO3KNL3zpVEsYeIwK1ujdKcW1AdPltYDFyA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVrTzUg+; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVrTzUg+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsNcj4vR7z30WX
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 12:11:01 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 435E760CE0;
	Sun, 20 Dec 2026 01:10:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 693F61F000DC;
	Sun, 20 Dec 2026 01:10:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729059;
	bh=NQ+7/BfE/mJzdl5siDY/MZhExnuY0ugWVT+HoWBRqlM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WVrTzUg+d8k1RvT2ZP8Fp//97ZHzlEy9Y2XWZT8DzJXGhR8YCgRkSE6F+JfUHt95P
	 coZqjpDWPG5lLnuowxLM2PzvGnJ2iznFZfpjqVjzbPnlKdHHcUo+Mx2tJkvEcl9/uI
	 JyPB7xVn4IdWK6ArPKztB9OQ5Gd82uz/MP7nHbKr1gGBGNkbm0PAT+HLkTkXK/oJ4m
	 H3R2wlO6133l/r6fZ6/KoO5jn5jkFv0BmKzMVpQmMpT2+4J2ygEGTAg2QgWtdrOxUF
	 LUHEhdtGVNlxBp1nWXwnTQA82ldau7RI4jRgDj2HblPCCiD2WKH5lzQjl2AsUT5Pi/
	 jxu9HK7zDfh3w==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH 03/25] tpm: Drain callbacks when cdev registration fails
Date: Sun, 20 Dec 2026 03:10:14 +0200
Message-ID: <20261220011037.1461168-4-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220011037.1461168-1-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

Removing a cdev after failed registration does not close files that
are already open. TPM callbacks can still run while probe releases
the transport.

Drain callbacks and clear chip->ops before returning the error. Call
tpm_tis_clkrun_enable() directly in the TIS probe unwind so it does not
depend on chip->ops.

Fixes: d972b0523fa9 ("tpm: fix call order in tpm-chip.c")
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-chip.c     | 5 +++++
 drivers/char/tpm/tpm_tis_core.c | 3 +--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index 0be5dbfaa72e..b5cc885c10a3 100644
--- a/drivers/char/tpm/tpm-chip.c
+++ b/drivers/char/tpm/tpm-chip.c
@@ -593,6 +593,11 @@ int tpm_chip_register(struct tpm_chip *chip)
 out_hwrng:
 	if (tpm_is_hwrng_enabled(chip))
 		hwrng_unregister(&chip->hwrng);
+
+	/* A file opened before cdev removal can still hold a chip reference. */
+	down_write(&chip->ops_sem);
+	chip->ops = NULL;
+	up_write(&chip->ops_sem);
 out_ppi:
 	tpm_bios_log_teardown(chip);
 
diff --git a/drivers/char/tpm/tpm_tis_core.c b/drivers/char/tpm/tpm_tis_core.c
index 143ef160820e..1751a0cc283a 100644
--- a/drivers/char/tpm/tpm_tis_core.c
+++ b/drivers/char/tpm/tpm_tis_core.c
@@ -1334,8 +1334,7 @@ int tpm_tis_core_init(struct device *dev, struct tpm_tis_data *priv, int irq,
 	dev_err(dev, "TPM vid 0x%X, did 0x%X init failed with error %d\n",
 		vendor_id, device_id, rc);
 
-	if (chip->ops->clk_enable != NULL)
-		chip->ops->clk_enable(chip, false);
+	tpm_tis_clkrun_enable(chip, false);
 
 	tpm_tis_remove(chip);
 
-- 
2.47.3


