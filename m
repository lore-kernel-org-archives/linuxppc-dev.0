Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92D160A260A
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 02:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COXUUe7D
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsQYj51zYz3cCr;
	Sun, 20 Dec 2026 13:38:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797734313;
	cv=none; b=bZDjRbUWgD7JI61ZItgBYHMHwaRlxYkGKMt9MJT+DKbB3sTq8rPXvcny71xIdmzZUlMrz1U+YMMmKgdaeKmm3z5ikRvGcFVed/ilq1r+RYFwcLsIFa7cVjxnOgj0pCfdI6WePi6fxAa/C1QiBQ9nyQsqPc8zleIikr8J85rJof1I6CGviEWn2OXbJjRc0RbsnohqpOngUZ6790iE/ul7U7mbjYeQHmzCWOAjyEoeaig/Vov/BSgsLAusTKtkaq73FvbgqRXwfYxGbqOCdZka5dgiey4ay8uqTxoNm2Ao/g20dREeMuKODOVtuKobmiX0J3w1iX1i/D8tnjNAwZU9qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797734313; c=relaxed/relaxed;
	bh=jBrDycwvqYvtfrYUo6Yxzl+AsYsUz82wD7zUZhECviY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=bc6k5ZJd7JxfaeoGC4gQVhiv0EDw3gHsX1e4/MclV/lGpDDzR5hjAbXi3dCkzMannMrw1+fop5dHF5r7aR3iuRFcUxWjx6Rit81tu2y4KONSt/lNujxZTxtg4OEoeRAwrg4LTFpCchRWcGcm2Dbj8pStvc4o76x1gW/KftRnpEVxy72KWxPipnjB5ist/O41iHuAgZE5ccgTDgxEOu6lo2whinaTnzejJk+w/euyXv9ixtzGGaN0k+27QN3/CcTgdQxCel9vYTrP9CnqXkE/8nbmT9FFHC0GD9ofj8/Xdg0GokjMeIvroGmuJEZ757iDIOn1L6PXwDCOVQnL6UFd9w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COXUUe7D; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COXUUe7D;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsQYj0Bt4z3bbY
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 13:38:33 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 84BA6419C3;
	Sun, 20 Dec 2026 02:38:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D2B6E1F000DD;
	Sun, 20 Dec 2026 02:38:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734311;
	bh=jBrDycwvqYvtfrYUo6Yxzl+AsYsUz82wD7zUZhECviY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=COXUUe7DOvkbib9BsYlTU4reZrE8eFwSPKJ+KebZRXAHemi+1VzziftoVt+YriNrF
	 hWLvoHpR7Ocn67vtf7p54Vgjqp/c7FIh7NhX8VBZ4cjNV9r0mS/wZWVyCLVZoHBUK4
	 xybhJyvMF909O99Gg9bLO74J8IU+9JxTD7XNOCdm22mHmrKtWwGpe5pllK2MfGXJ/U
	 sFNPh+KcjZOzDnXY9so4jJDp1qPPrikIyOdsAVFMP8TBzoUfdmVthi/RPlydTnN+aK
	 dJmKM1WJlMm2Lr3q41qM1g5efde+5FcUq/fzaAbylkZHoVXiaw4PS2lp+xuSiW+Yno
	 pOUX41BLbp4NQ==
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
Subject: [PATCH v2 07/25] tpm: tpm_tis: Avoid redundant TPM_STS reads after waiting for VALID
Date: Sun, 20 Dec 2026 04:37:30 +0200
Message-ID: <20261220023749.2382873-8-jarkko@kernel.org>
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

After waiting for TPM_STS_VALID, the TIS driver reads TPM_STS again to
check DATA_EXPECT during command writes or DATA_AVAIL at the end of a
response.

Return the status byte that satisfied the wait and use it for both
checks. Fold the IRQ wait condition into wait_for_tpm_stat() to keep
the status byte available on the interrupt path.

The latency decrease is minimal (measurable but irrelevant in practice),
Unnecessary I/O tapping is overall bad behavior, and bad for stability.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm_tis_core.c | 50 +++++++++++++--------------------
 1 file changed, 19 insertions(+), 31 deletions(-)

diff --git a/drivers/char/tpm/tpm_tis_core.c b/drivers/char/tpm/tpm_tis_core.c
index 1751a0cc283a..1eeee9327be3 100644
--- a/drivers/char/tpm/tpm_tis_core.c
+++ b/drivers/char/tpm/tpm_tis_core.c
@@ -32,21 +32,6 @@
 
 static void tpm_tis_clkrun_enable(struct tpm_chip *chip, bool value);
 
-static bool wait_for_tpm_stat_cond(struct tpm_chip *chip, u8 mask,
-					bool check_cancel, bool *canceled)
-{
-	u8 status = chip->ops->status(chip);
-
-	*canceled = false;
-	if ((status & mask) == mask)
-		return true;
-	if (check_cancel && chip->ops->req_canceled(chip, status)) {
-		*canceled = true;
-		return true;
-	}
-	return false;
-}
-
 static u8 tpm_tis_filter_sts_mask(u8 int_mask, u8 sts_mask)
 {
 	if (!(int_mask & TPM_INTF_STS_VALID_INT))
@@ -69,14 +54,13 @@ static int wait_for_tpm_stat(struct tpm_chip *chip, u8 mask,
 	DEFINE_WAIT_FUNC(wait, woken_wake_function);
 	unsigned long stop;
 	u8 status;
-	bool canceled = false;
 	u8 sts_mask;
 	int ret = 0;
 
 	/* check current status */
 	status = chip->ops->status(chip);
 	if ((status & mask) == mask)
-		return 0;
+		return status;
 
 	sts_mask = mask & (TPM_STS_VALID | TPM_STS_DATA_AVAIL |
 			   TPM_STS_COMMAND_READY);
@@ -89,9 +73,13 @@ static int wait_for_tpm_stat(struct tpm_chip *chip, u8 mask,
 		ret = -ETIME;
 		add_wait_queue(queue, &wait);
 again:
-		if (wait_for_tpm_stat_cond(chip, sts_mask, check_cancel,
-					   &canceled)) {
-			ret = canceled ? -ECANCELED : 0;
+		status = chip->ops->status(chip);
+		if ((status & sts_mask) == sts_mask) {
+			ret = 0;
+			goto out;
+		}
+		if (check_cancel && chip->ops->req_canceled(chip, status)) {
+			ret = -ECANCELED;
 			goto out;
 		}
 
@@ -118,13 +106,13 @@ static int wait_for_tpm_stat(struct tpm_chip *chip, u8 mask,
 
 	mask &= ~sts_mask;
 	if (!mask) /* all done */
-		return 0;
+		return status;
 	/* process status changes without irq support */
 	do {
 		usleep_range(priv->timeout_min, priv->timeout_max);
 		status = chip->ops->status(chip);
 		if ((status & mask) == mask)
-			return 0;
+			return status;
 	} while (time_before(jiffies, stop));
 	return -ETIME;
 }
@@ -382,12 +370,12 @@ static int tpm_tis_try_recv(struct tpm_chip *chip, u8 *buf, size_t count)
 		goto out;
 	}
 
-	if (wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
-				&priv->int_queue, false) < 0) {
+	status = wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
+				   &priv->int_queue, false);
+	if (status < 0) {
 		size = -ETIME;
 		goto out;
 	}
-	status = tpm_tis_status(chip);
 	if (status & TPM_STS_DATA_AVAIL) {
 		dev_err(&chip->dev, "Error left over data\n");
 		size = -EIO;
@@ -470,15 +458,15 @@ static int tpm_tis_send_data(struct tpm_chip *chip, const u8 *buf, size_t len)
 
 		count += burstcnt;
 
-		if (wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
-					&priv->int_queue, false) < 0) {
+		status = wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
+					   &priv->int_queue, false);
+		if (status < 0) {
 			if (test_bit(TPM_TIS_STATUS_VALID_RETRY, &priv->flags))
 				rc = -EAGAIN;
 			else
 				rc = -ETIME;
 			goto out_err;
 		}
-		status = tpm_tis_status(chip);
 		if (!itpm && (status & TPM_STS_DATA_EXPECT) == 0) {
 			rc = -EIO;
 			dev_err(&chip->dev, "TPM_STS_DATA_EXPECT should be set. sts = 0x%08x\n",
@@ -492,15 +480,15 @@ static int tpm_tis_send_data(struct tpm_chip *chip, const u8 *buf, size_t len)
 	if (rc < 0)
 		goto out_err;
 
-	if (wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
-				&priv->int_queue, false) < 0) {
+	status = wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
+				   &priv->int_queue, false);
+	if (status < 0) {
 		if (test_bit(TPM_TIS_STATUS_VALID_RETRY, &priv->flags))
 			rc = -EAGAIN;
 		else
 			rc = -ETIME;
 		goto out_err;
 	}
-	status = tpm_tis_status(chip);
 	if (!itpm && (status & TPM_STS_DATA_EXPECT) != 0) {
 		rc = -EIO;
 		dev_err(&chip->dev, "TPM_STS_DATA_EXPECT should be unset. sts = 0x%08x\n",
-- 
2.47.3


