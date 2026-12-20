Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FB2606A68B
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 01:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxWYpPRn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsNcf57ZPz3bs2;
	Sun, 20 Dec 2026 12:10:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797729058;
	cv=none; b=YDmkiaH5D9/RKACJqb3C1FQ76nkf+G+PL7mkJI0fwDYCukXxQnhl6gUXI7dARZq+4/Wq1rp3yPtXmvRIXhvFg2fPwgmy9rqHSagI0LggjWQA1MQ9yV8SadMZeccLt14OXlF8hQA97Y3OuYLa/AaKXqorNieDr5d/Poe1sv9W/UJZk4gwxmmVeTe9/1E6OkrcMcJs2/61t7yLWa/8nrYmDNPYOYzJDqlQ1elGWkJ495n4mnR4MbfG8JRs3ZRHVqwfOpuH54y3cTplLH6Zz7+NqzgDY9YrF4PFwH/+uXB/q8Ne168xLnceF3YeB55phddBhIp7CyU50pzumn1jEiSMCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797729058; c=relaxed/relaxed;
	bh=1RClBAnAq4HEzHId8d59WKcXeYw6OVmq09OuhNi4UtY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=HrM+kSFraArRTWKNdry07HH2/yI/SPctYDgwR8diOW1TudMm0+Wu/hmQ0RzfUIYaZLBctnlCdMuuN546hwqRtDC5QS20GOaWMVs+VstGlaW7fSsvGHKurKuZM1AATve2dK0IVwcS/jB/Wrv0vEnydrYvMBYcNIS0UUkjQkiNxUw1/1PoCFB6U17F+k92Of2mSAH/ffxB5c26fZkuOZa0xq3pizgDiXyV9OTWf/pSg80q8zR4oOUX+H9hNIJeScU+3e6LaKzac1A4ZKv1cepbSswZctqZ39G1NmK+cdGxPsVs0uWU93pksnJTg4ieCGPf5SaxcmcE5nd6wy+kx6Eh/Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxWYpPRn; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxWYpPRn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsNcd6zlgz3bRp
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 12:10:57 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 5B13740507;
	Sun, 20 Dec 2026 01:10:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A71B61F000E7;
	Sun, 20 Dec 2026 01:10:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729055;
	bh=1RClBAnAq4HEzHId8d59WKcXeYw6OVmq09OuhNi4UtY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FxWYpPRnXdP83PnSU0QbnEKPt6Re53stLW2U+n7OW+YorqYkPec/MDeiFljLIlQRc
	 RCrEkOz228W+l9gIfSc9Fuu6q3cFObo2TCkR0hENQoNO8OU40B5pz8E9xwPc2ZWFvS
	 hp2Th9r0OisRSGGrRPBMeyI5Z0jxhHIzBj1V47vYw+qJEjsNTwF+1Six7ZUE9crXlG
	 Wu+RJ2/Aw5LwQP6gUuESbWwFTcKqYgrG7cJcENNDGC1ddd8rzF1uiYMi9xJYC9/54F
	 nHyfa12fiM+EB7cp4pPmAYhB3lEeS+aQLewhdNCwpCfZh2fY602YqZmmBjyFiwxCgE
	 2pRGEYok8c0Gg==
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
Subject: [PATCH 02/25] tpm: vtpm_proxy: Honor O_NONBLOCK on reads
Date: Sun, 20 Dec 2026 03:10:13 +0200
Message-ID: <20261220011037.1461168-3-jarkko@kernel.org>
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

vtpm_proxy_fops_read() waits for a TPM command even when the emulator
sets O_NONBLOCK. If two readers wake up for the same command, the
second can return zero bytes because the first already cleared req_len.

Check req_len under buf_lock. If no command is available, return
-EAGAIN for O_NONBLOCK. Otherwise, wait and check req_len again after
acquiring buf_lock.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index d5f6fb50e2be..4b21106b2fd4 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -76,21 +76,29 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 	size_t len;
 	int sig;
 
-	sig = wait_event_interruptible(proxy_dev->wq,
-		proxy_dev->req_len != 0 ||
-		!(proxy_dev->state & STATE_OPENED_FLAG));
-	if (sig)
-		return -EINTR;
+	for (;;) {
+		mutex_lock(&proxy_dev->buf_lock);
 
-	mutex_lock(&proxy_dev->buf_lock);
+		if (!(proxy_dev->state & STATE_OPENED_FLAG)) {
+			mutex_unlock(&proxy_dev->buf_lock);
+			return -EPIPE;
+		}
+
+		len = proxy_dev->req_len;
+		if (len)
+			break;
 
-	if (!(proxy_dev->state & STATE_OPENED_FLAG)) {
 		mutex_unlock(&proxy_dev->buf_lock);
-		return -EPIPE;
+		if (filp->f_flags & O_NONBLOCK)
+			return -EAGAIN;
+
+		sig = wait_event_interruptible(proxy_dev->wq,
+					       READ_ONCE(proxy_dev->req_len) != 0 ||
+					       !(READ_ONCE(proxy_dev->state) & STATE_OPENED_FLAG));
+		if (sig)
+			return -EINTR;
 	}
 
-	len = proxy_dev->req_len;
-
 	if (count < len || len > sizeof(proxy_dev->buffer)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		pr_debug("Invalid size in recv: count=%zd, req_len=%zd\n",
-- 
2.47.3


