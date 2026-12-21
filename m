Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E045606A335
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 07:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RpqIDyzX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt99s6k9cz3blv;
	Mon, 21 Dec 2026 18:38:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797838737;
	cv=none; b=T9EHYFzP4Ve6cpQG2DnJEpO8K2pYdTVSzoHJuwVOgQdqKkUQKSZwUU35YruulXO/3vmOOPdCIzq2KM8twS6luv9MneO/bTkPH5+lwoH68i+B9w8ngTZU72bGGlhPGDgkrV7C331Hvm5818y4r+LTKhK+OQ6qQCGPshgf9qsbyO3h+33EQFis2t+d+d1i8XM/EMxQBp0oLC5vv2V5XnT43m0TldR4SxhPZ79AhjUoo3LIRlmCcw7QrR9imy4xDzcGDQv07Gc2JLnITBEGHLtgLiU4rHqv+92w2oM3pJ/u+LRwQqCInIwi+syDYDVR2YsvBBmmvoZyE6fBrI53AWpW2A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797838737; c=relaxed/relaxed;
	bh=8sEVAOfFX5uC9WqxXrgteUe047OXIZ9NYwMpSySGUsI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=TPFKs5gQQVbXyZp/YY3hxylkD3tUinN3XNHpunUopbMV86SaFBgbu+l1cFWp5NTC8Vtox+DB71EoP64Tk1zH54t5LEjNWlyJpee6M7b1OCT3vgnn7UzWeW/mYFvHZPxXf52LFJtoMqfwqb7vacpxaeUzpSxzIKq6g3cWYz2KZ7CrMItTS3GOuWEj3ii8R4uULiUoUvd682y4ppvxRRcHqOm5LWA32zxSiEIvSdkByvEVtABWMqVmlrqQFn0NgBxsh7PlVPo/qRL1M47Z/ORCuF2xz833erT8Jt3wef2kP5NwDe4gwwOIJfO/pqzPFPzrkPWWfI0A2E0wpzQGXycZPw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RpqIDyzX; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RpqIDyzX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt99s1bVxz2yb9
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 18:38:57 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 21DDC4499E;
	Mon, 21 Dec 2026 07:38:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 79B371F000DA;
	Mon, 21 Dec 2026 07:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838735;
	bh=8sEVAOfFX5uC9WqxXrgteUe047OXIZ9NYwMpSySGUsI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RpqIDyzXipAHiezGNJvdjPJZuDFJmjUHZtGeKgwGwkYOGQFf6jpxvfl0kn/Ws2J3v
	 iWAUzrQ8oITrsdUy/yCGyJp7Bc5LWN6QmVdBL6D0yRdOQiopTRlGxlIGA+yJb+InOQ
	 gvwWNpDcz4qi3ZTtgdEe68XMZAneZjbk7+REf31uFyBPf2ueh18sexjVoolQlSabTm
	 QmjAwtwjbWjB4cp4GNMpWrKicl9kptIwaY7omKqz9WwVHInXOr7hsdOFTuHufjpeQE
	 wdxcuwvxlqrN2sqE9rlhCpi5X7DRVu+qS2cif6dQZl9NL0vtLAVg/IIN8r2jqlnSLf
	 jL+WbyuTAr8og==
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
Subject: [PATCH v4 02/17] tpm: Flush each handle once on TPM space errors
Date: Mon, 21 Dec 2026 09:38:25 +0200
Message-ID: <20261221073841.3407880-3-jarkko@kernel.org>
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

The session load and save loops flush the workspace on errors, and
tpm2_prepare_space() and tpm2_commit_space() flush it again. If a
session loads under an unexpected handle, neither flush covers it
unless the handle is already in the session table.

Leave workspace cleanup to the callers. On a handle mismatch, keep
the original handle in the table and flush the returned handle only
if it is not already tracked there.

Cc: stable@vger.kernel.org
Fixes: 4d57856a21ed ("tpm2: add session handle context saving and restoring to the space code")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm2-space.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index dd37182727c7..3ad0ae7a4363 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -194,13 +194,17 @@ static int tpm2_load_space(struct tpm_chip *chip)
 			space->session_tbl[i] = 0;
 			continue;
 		}
-		if (rc) {
-			tpm2_flush_space(chip);
+		if (rc)
 			return rc;
-		}
 		if (handle != space->session_tbl[i]) {
+			unsigned int j;
+
 			dev_warn(&chip->dev, "session restored to wrong handle\n");
-			tpm2_flush_space(chip);
+			for (j = 0; j < ARRAY_SIZE(space->session_tbl); j++)
+				if (space->session_tbl[j] == handle)
+					break;
+			if (j == ARRAY_SIZE(space->session_tbl))
+				tpm2_flush_context(chip, handle);
 			return -EFAULT;
 		}
 	}
@@ -506,13 +510,10 @@ static int tpm2_save_space(struct tpm_chip *chip)
 		rc = tpm2_save_context(chip, space->session_tbl[i],
 				       space->session_buf, space->buf_size,
 				       &offset);
-		if (rc == -ENOENT) {
-			/* handle error saving session, just forget it */
+		if (rc == -ENOENT)
 			space->session_tbl[i] = 0;
-		} else if (rc < 0) {
-			tpm2_flush_space(chip);
+		else if (rc)
 			return rc;
-		}
 	}
 
 	return 0;
-- 
2.47.3


