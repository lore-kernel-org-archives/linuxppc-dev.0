Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86786606A339
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 02:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbKTNYmR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsQYG4Q2Kz3bmc;
	Sun, 20 Dec 2026 13:38:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797734290;
	cv=none; b=VM/QAnpvJMnGNBTZVwzVGPlCKzAhZHsfrWXsDVu1xTE5gyi4iwwLmu2k+ovMGXDyaQHcFPErNTt3qM0m/gfzNBz1wLiU3K2+vF2532/V4FBe1z8ZWkxJ5lWD6Dt56/FlIf+5fBN6kI1db6+edcCbWs3dn6Ipz3o86dd4YoXwp/vz3/ougyg1+VNT9ZF0sddDxp6G+PkvNyGJEujxsSkm1g8ocL59zvJbsK3mqE5KKwE280SQc8HzATT1ZFrDnHfiF7XZoBMCvrmxUnZJjz3qNnQRNq+vsNVeUvMCPPoSiYxBqmYmet/Ei+39FoedMcUzM/PIiJYy5fcKM5Hpfea6xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797734290; c=relaxed/relaxed;
	bh=kKVe1c+gtBsJ582AeHo5KgIl5lR94wR6u9LTRxrXLkw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ikQVvvztDOX/F+taQctUtyfop+IgnRIAakO2Y5uMt+nrbPrCbmumP2g5XshIMT8QkEK9eUzKLsNFID6zoF2KILfDUXTKfh4+pjaU+NSUPz9YgnW5Yg12X+CDh7o2EYdnv2GAyRZ32hpcmyGvbSFMT2/h7nUo0unODhvEj619S88PkKySM/rsBNAcrtMQv3Lb3Qtdgst5wt0MWJMPbA9IG9E9/JHJ9ufCu1Zmwv/algTgs9bktscqPGhuVO7YvBbir5vUJJ3lgAGq60ZLdEDkW7A+5JHDTGSIZoBGGlbMGTzGTV579aqMg9vaUsUvx8BI70YfbQ+kBpAcR153inD13Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbKTNYmR; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbKTNYmR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsQYF5pd9z3bVW
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 13:38:09 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 5D3A943AF6;
	Sun, 20 Dec 2026 02:38:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B2F001F000DB;
	Sun, 20 Dec 2026 02:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734287;
	bh=kKVe1c+gtBsJ582AeHo5KgIl5lR94wR6u9LTRxrXLkw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RbKTNYmRidLOG/QZSVgohq33jPo+Uc721x5DeXjnAc1/waV9rAaqFRqFzoVdTqApq
	 hp/liRbNaGcqh3uUUmL+GqbtSK/0rUlVLivT4ixkCHtVrNByFKm3QyhRbfBYfuEuL+
	 1W9tsGmK670fh8gxVrALa7z6KYbytPxt/iC5mh6Yg0beUODS9/OGT4chg44b3528+x
	 DRb8m7ZVXafuGirWUpgcwxJvwfpiSo2x5kK0s85Mq89SB7eno14Mw4LvoMCFJVqSNb
	 oUIjl5kzpMeBMkZ4fFQFRXlgfVSx9oRLjGYffJPjGjxX+LPgriYd0o5OqK40AJloMl
	 tUn6Y4YNychdg==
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
	Stefan Berger <stefanb@linux.vnet.ibm.com>
Subject: [PATCH v2 01/25] tpm: vtpm_proxy: Allow the emulator to retry reads and writes
Date: Sun, 20 Dec 2026 04:37:24 +0200
Message-ID: <20261220023749.2382873-2-jarkko@kernel.org>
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

vtpm_proxy_fops_read() erases the TPM command even if copy_to_user()
fails. vtpm_proxy_fops_write() clears STATE_WAIT_RESPONSE_FLAG before
copy_from_user(), so a second write fails with -EIO.

Erase the command only after copying it to the emulator. Clear
STATE_WAIT_RESPONSE_FLAG only after copying the response from it.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index b81fd2a537df..d5f6fb50e2be 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -74,7 +74,7 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 {
 	struct proxy_dev *proxy_dev = filp->private_data;
 	size_t len;
-	int sig, rc;
+	int sig;
 
 	sig = wait_event_interruptible(proxy_dev->wq,
 		proxy_dev->req_len != 0 ||
@@ -98,18 +98,17 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 		return -EIO;
 	}
 
-	rc = copy_to_user(buf, proxy_dev->buffer, len);
+	if (copy_to_user(buf, proxy_dev->buffer, len)) {
+		mutex_unlock(&proxy_dev->buf_lock);
+		return -EFAULT;
+	}
+
 	memset(proxy_dev->buffer, 0, len);
 	proxy_dev->req_len = 0;
-
-	if (!rc)
-		proxy_dev->state |= STATE_WAIT_RESPONSE_FLAG;
+	proxy_dev->state |= STATE_WAIT_RESPONSE_FLAG;
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
-	if (rc)
-		return -EFAULT;
-
 	return len;
 }
 
@@ -142,15 +141,13 @@ static ssize_t vtpm_proxy_fops_write(struct file *filp, const char __user *buf,
 		return -EIO;
 	}
 
-	proxy_dev->state &= ~STATE_WAIT_RESPONSE_FLAG;
-
-	proxy_dev->req_len = 0;
-
 	if (copy_from_user(proxy_dev->buffer, buf, count)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EFAULT;
 	}
 
+	proxy_dev->state &= ~STATE_WAIT_RESPONSE_FLAG;
+	proxy_dev->req_len = 0;
 	proxy_dev->resp_len = count;
 
 	mutex_unlock(&proxy_dev->buf_lock);
-- 
2.47.3


