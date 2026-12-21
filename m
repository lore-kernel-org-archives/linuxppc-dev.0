Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579A4606A334
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 07:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3VvJ9gY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt99p3NWSz3bSw;
	Mon, 21 Dec 2026 18:38:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797838734;
	cv=none; b=OD29zMjGDbQi8ferwkLdFx7V08+unmHMqnho1z1iioaoN6m2EgUP2sI9uKW2ysF7aAMZ0w0ekNThKmKqNNWLGF2E3y638AINnaRPThNpq0XCn+44h/k4UzTPZC3h7fw0Q4P3EdPSE7BLpjCFTgJU2hRJiv1d8WNS7zu/GlvO56qtoL7DiLQAjzs8S42u8y0RrQcEVZDcLXZIvJxzFbfKYM4oAeLJtJ/Adf3MY/bG7gLaaRPEpzNOu6n32qEoucvr0dz6FdhQpezPaxvVv7GOx2S6aLISTuD8SpjaLI+9PX3YLy/SBsCxbeGDEMmKaxbAzNEJpqtIv6FCTU42LndO9A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797838734; c=relaxed/relaxed;
	bh=1DlJvbd4JvXWUn/1FC4pQz2SoJEBGthpIqTevHRPOxw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=iyivqi3ciSnHAYT3R/y2UfABZHICXR7HhM9D+Ow4CqGuqZ1A0QHBhkrnX7cz1YKvBZt8BQ7eixhkfZORqS17V7ZZKY5uWMXBJrfkV0Xj6fxYSSfdB/ww41RlSAUvHTFqZQQYhf9+TacJA5FJr0PY29GOzy6vTzOHeDHzD+JCNZVTkhbgU/pR+Bb4MmhUQ5ZvjwuYf64L2RxDfP3grWyJxNA0mhcmh4or7oB7OiJIy1JNM2C44uQ/XZ6x8srGZw6pTBARfJdbSCzdteKcGMKosijhHYWphfOhthfXdXuIaSGtUcoyy/tmaeE0Ecgr8y/PNXtK4o42WFQoPLhLu2EuPQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3VvJ9gY; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3VvJ9gY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt99n6ffLz2yb9
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 18:38:53 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id A0BA7613AB;
	Mon, 21 Dec 2026 07:38:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CF5621F000DE;
	Mon, 21 Dec 2026 07:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838731;
	bh=1DlJvbd4JvXWUn/1FC4pQz2SoJEBGthpIqTevHRPOxw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K3VvJ9gYutrr4GNGPD4+OIGejHz2VGw3Ri8Cj8KEAQU0fjm1diPEAH0/h8YKPEHQh
	 Niwc0gC4j2R0NIF0jLMXJzSR+K7vZhLtlOTwzIitnPglDCnvyg+tbyNev1rBu1jgY5
	 716HsTTvxSpnH9NohjlvXfVeaMVakYDRfm7YCYM+Z6xLAEb0na3d10bdOM/7kfGUBu
	 eBuUwjvDZdUUwgHuqI0fb5E/hdVGxlm5a4BJhCbd2/tF5oZNnlwcIa1KJxqjtem2SH
	 N/26HcpMUWz0H4r5IUPZyij06agbNGSFBaD35bPL4XAKQiW0ok8XvtlFEyBEW3R10b
	 2wv787Fel88NA==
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
	stable@vger.kernel.org
Subject: [PATCH v4 01/17] tpm: Skip missing sessions when loading a TPM space
Date: Mon, 21 Dec 2026 09:38:24 +0200
Message-ID: <20261221073841.3407880-2-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221073841.3407880-1-jarkko@kernel.org>
References: <20261221073841.3407880-1-jarkko@kernel.org>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If ContextLoad returns -ENOENT for a saved session, tpm2_load_context()
leaves the offset at the rejected blob. The next session slot then
tries to load the same blob and can lose a session that is still valid.

Advance the offset past the rejected blob. Clear the missing session's
slot and proceed to the next one without checking its returned handle.

Cc: stable@vger.kernel.org
Fixes: 8c81c24758ff ("tpm: fix use after free in tpm2_load_context()")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm2-space.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index 5b0f233db898..dd37182727c7 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -91,6 +91,7 @@ int tpm2_load_context(struct tpm_chip *chip, u8 *buf,
 		 * flushed outside the space
 		 */
 		*handle = 0;
+		*offset += body_size;
 		return -ENOENT;
 	} else if (tpm2_rc_value(rc) == TPM2_RC_INTEGRITY) {
 		return -EINVAL;
@@ -190,9 +191,10 @@ static int tpm2_load_space(struct tpm_chip *chip)
 		rc = tpm2_load_context(chip, space->session_buf,
 				       &offset, &handle);
 		if (rc == -ENOENT) {
-			/* load failed, just forget session */
 			space->session_tbl[i] = 0;
-		} else if (rc) {
+			continue;
+		}
+		if (rc) {
 			tpm2_flush_space(chip);
 			return rc;
 		}
-- 
2.47.3


