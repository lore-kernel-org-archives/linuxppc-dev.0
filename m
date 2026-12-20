Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5DF606A33F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 02:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUf1yYuR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsQYp5CTpz3cFw;
	Sun, 20 Dec 2026 13:38:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797734318;
	cv=none; b=gTHhzX34rAhGZR+1yCOzmzgY/L/a2sm75DvjKRoZIpxfz6T0433/k0W820T4KrYPFCRYWWA6iZNXWaCDlmP5oMl5n4clqd45yFvryNTy+cpNjZ0AKSRn2NJiU8ex2NYMtaB/mV1V44kwqEpAb3xHaj7SZTlzOKLU+UL3miqUZCKC1K/TRXixUvU0nY8lx21k+1Zhc2XfWeAuEwZPI2DB95MGWM2QfKIJylIaLBgDr45stN+0uWgLdLpN41c32vIRHJoWz+CK8kUhv5JDQXO73Oil1i+M5Kz4JTCE6q9oLCUeUxjv16BVWooQqt24SFY0yVxbOuEh1wbqnxc/uUImWg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797734318; c=relaxed/relaxed;
	bh=1LU4IPLcnVzDe9orQpJ15BeWlbifqVX4hSvkZtq5I8s=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=k8S65lBwpZtSBWINOHGmdbhsQw9Yo24H3xLn1Z9nVkjtTeBXYQ7GygfEJtieQ3GD4MCBBENEF9N1tEJyVBn9lB2ko2VbZKrITZnFOvrURMCH34A4D5LhZ3sHUxEGIAeKf6KaEm8WQwYZKuTjwsr1PPuSCDPmGv/tkg2Dy0ukad8fQa082tSuwYdifE3waRVnirdGHz6tfubbq8FBd/hNw2buOhiEjjRL3gBQnA+sz3Jc0VhMjClxttwsr1NJftr7OEYlJEN7PC6Kmwf8WX5FRNnGhk6Lgf1qQGMldTtRt3Nakxt4Djw0TYGsWx20E6flsGAYJMz3CZqXiKtFHHIqmA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUf1yYuR; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUf1yYuR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsQYn6kFQz3bbY
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 13:38:37 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 0D85F61852;
	Sun, 20 Dec 2026 02:38:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 370311F000D9;
	Sun, 20 Dec 2026 02:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734315;
	bh=1LU4IPLcnVzDe9orQpJ15BeWlbifqVX4hSvkZtq5I8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DUf1yYuRcMMm9yLjMzSlGVZkBxakkzG8VX03fevVNxw0fYudaE0zAq57SkSH/JPKv
	 496+NMxEDVL+iladYgzrtWKYPqi9m3bYL64g6D4XJ0JstnAT/KcaC+P+4s54/zVJ22
	 TKWebAc0RneBZu6li5OmJoqwDxHFcW34GdR3PsLSyc/2F4o9TcYVJI/EQ4gVGwU1Dp
	 v5GxzHt4POLsIKM+J3iFrFMYkF8uwZo1IbZB+63Neya9lhylUe3v5lWGMhit8pGZkC
	 ZURUZchRkizMV9/LwX6X62AjiyNWgrvtu/8fT5mUW5BW8DPb5LI4dn7SabXvX0kpPA
	 nbsYNKPw2C3Lg==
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
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH v2 08/25] tpm: tpm_tis: Defer the relinquish settling period
Date: Sun, 20 Dec 2026 04:37:31 +0200
Message-ID: <20261220023749.2382873-9-jarkko@kernel.org>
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

Record the relinquish time and settle only when requesting a locality
again. This removes the unnecessary wait latency from the process.

Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Cc: linux-integrity@vger.kernel.org
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm_tis_core.c | 10 +++++++++-
 drivers/char/tpm/tpm_tis_core.h |  1 +
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/char/tpm/tpm_tis_core.c b/drivers/char/tpm/tpm_tis_core.c
index 1eeee9327be3..e0abe352e8f1 100644
--- a/drivers/char/tpm/tpm_tis_core.c
+++ b/drivers/char/tpm/tpm_tis_core.c
@@ -167,7 +167,7 @@ static int __tpm_tis_relinquish_locality(struct tpm_tis_data *priv, int l)
 	tpm_tis_write8(priv, TPM_ACCESS(l), TPM_ACCESS_ACTIVE_LOCALITY);
 
 	if (test_bit(TPM_TIS_SETTLE_AFTER_RELINQUISH, &priv->flags))
-		tpm_msleep(TPM_TIMEOUT);
+		priv->relinquish_time = ktime_get();
 
 	return 0;
 }
@@ -191,6 +191,14 @@ static int __tpm_tis_request_locality(struct tpm_chip *chip, int l)
 	unsigned long stop, timeout;
 	long rc;
 
+	if (priv->relinquish_time) {
+		s64 remaining = TPM_TIMEOUT * USEC_PER_MSEC;
+
+		remaining -= ktime_us_delta(ktime_get(), priv->relinquish_time);
+		if (remaining > TPM_TIMEOUT_RANGE_US)
+			usleep_range(remaining - TPM_TIMEOUT_RANGE_US, remaining);
+	}
+
 	if (check_locality(chip, l))
 		return l;
 
diff --git a/drivers/char/tpm/tpm_tis_core.h b/drivers/char/tpm/tpm_tis_core.h
index 741130056876..8612f4d85bf1 100644
--- a/drivers/char/tpm/tpm_tis_core.h
+++ b/drivers/char/tpm/tpm_tis_core.h
@@ -35,6 +35,7 @@ struct tpm_tis_data {
 	struct tpm_chip *chip;
 	u32 did_vid;
 	struct mutex locality_count_mutex;
+	ktime_t relinquish_time;
 	unsigned int locality_count;
 	int locality;
 	int irq;
-- 
2.47.3


