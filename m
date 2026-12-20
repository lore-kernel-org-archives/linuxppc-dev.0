Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728F9606A6B6
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 02:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCP+/FiI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsQYQ2Vf3z3c3s;
	Sun, 20 Dec 2026 13:38:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797734298;
	cv=none; b=fW720S32zSPe1pT9BVBsa89PEWIjxLUTzBlQH2OFGFYApObzBYQLy3OhnZTPx6RNd0pncXhE4dYOWnxF22WLAC3rIkeWa0ngxO+nMstKBzsp5r5vlLIAFLBn1ufWludC5i5gvTTFyzND6mY2kWN7FEIJWuySFoQIl04Vs8Fnx1LMQhlE/Na2YLpMA1FrZBCp7lLP6KiVD6S96T94nQ7owtPlgIlO0gWv6RSQf1U9IMGiz+hUSp/6t0A0Ds9plsy5JAEk1YQYroR0KOLGjDeA1kyjCzoSetlrtBQvauYrEbNhrFD1FM7Ez2BB41vAuqBIRIpAEDnVQIY+MzWnaJPyWg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797734298; c=relaxed/relaxed;
	bh=NQ+7/BfE/mJzdl5siDY/MZhExnuY0ugWVT+HoWBRqlM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=SHJiFGsayQCF97Vko+FjTgVknnBYb1k8VEYOS7ceYlVcSnkg/OoU5H4PNl3WR7uQ21zsLO1H2A53ETyRpcgVNOLi556mCnJK+hYcJ48RtqJtXDAJGwNrfD4M2CFC4H0GSDU2BCEk5ouP1Xkx/uKFraf9zRUTKO0EJYQWO7rGXURCx6Q0QUbj9gLBFtEYg4bF7a2yKGtR5Yi+gMr3UTUfkGhGlDrjklRK3YKUE+oRvIOmtFPkt9l2DPXS+jkiSFoZRog5WlC60/uR38t+F5nbR9Oo7rr8IkfFjSB6CrcHBUvYVw962E2/SPgi5s6aTEzA1meAW+7ts036v2BacOxsPw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCP+/FiI; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCP+/FiI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsQYP4SFhz3bVW
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 13:38:17 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 701E942397;
	Sun, 20 Dec 2026 02:38:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C0AAE1F000DB;
	Sun, 20 Dec 2026 02:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734295;
	bh=NQ+7/BfE/mJzdl5siDY/MZhExnuY0ugWVT+HoWBRqlM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MCP+/FiIBbMp3hAiHiAbe5oGvBdyu5ZX2NUg9uDe4NTOnm2MgGRl9sky92cuurIav
	 /w4z0K8wHx5eBL4lMtLetRwz0Pc9A37Ty4grQpwQZ9jU35ONK4ASlprpXwo0lK3eah
	 5a4SvjS62DXb2y1MTDckNtPWnttB33Qr0Lu4jDzSAelMPo2Oh8R4EcmjWO6/KfpNiL
	 FKS/+hfLebTovVFT/czhAkbhqVkUulWDbuHQlD/eB5TZeegUiS6qJZUWfEQGho0xrY
	 EYZmo2r0K3Pii5bbMb4+Kk5vGd8vt/z9CaaPM44Tp5Opc7Lr/7V/x8Fw3rdPMNNxm2
	 peyX6CyjHhCSw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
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
Subject: [PATCH v2 03/25] tpm: Drain callbacks when cdev registration fails
Date: Sun, 20 Dec 2026 04:37:26 +0200
Message-ID: <20261220023749.2382873-4-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220023749.2382873-1-jarkko@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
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


