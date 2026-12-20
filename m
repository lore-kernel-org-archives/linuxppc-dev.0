Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2BF606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 01:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vp5FxisK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsNcb3dj5z3bgw;
	Sun, 20 Dec 2026 12:10:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797729055;
	cv=none; b=RQra9D8Zqh7qtVezSFiaQCoZcBQ+yzn73/1eArQD6trfSlTKTKVKEksgRrd6VuIllQQIgPBcikG01s3Kxm8mCFyFALhAA/gXhOuQFL1dEQ/yLOrw3IQVa8F+MdFPrNMM1Zrz1D7JWZMLpFe4X9XxxYNFQMPVDGSVs5RUwYLMEw6DackYajyBGQALFB7z5avKRM2kIIL+T6sMgJFaMxjsMHFK1uQXGhaiVOBLQrmpFxOTkTFhbf/iTyrwT9EIbdg71UzZ6Vsz8BOWe1nDQhkxUuK4HnwdXX0tz69KJi5ivOuxy4eInbqGHTkzOZc7eH4CNNgezATVsRZ9C7TAYEv+Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797729055; c=relaxed/relaxed;
	bh=kKVe1c+gtBsJ582AeHo5KgIl5lR94wR6u9LTRxrXLkw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=U+X92Zqf0lVsIyWO1F/z2b9tkp9sXzgqdyhvQgIxKyMauKouAQSJPtyKIkA+K96u5ORQd2r/fMj+r3GZ9LYSczEF35rMrOei8f5Qc2xKaziXIxCHrpjL7UB12GbO9y/2ZPoqcQfy0QzS/vdfNtwVGCDWxD4qDSJhdU8YIU314PTMNan49n6xZOi1iR55K0BdykCVysw78MFfzXgbW0IGc2Beff84KBe0W65gkW4q7CJgrvuCQF8kzhOITdIvJCvXljerIiFgPmNO6w/Zaq7IjjyymudvtnlF5/nVPjtXbMt7f6VR245zBovEqSkk1EuO5977D4Xvc0IZp9QGtZHgGw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vp5FxisK; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vp5FxisK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsNcZ44rlz3bRp
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 12:10:54 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id C7A616053D;
	Sun, 20 Dec 2026 01:10:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E51231F000D9;
	Sun, 20 Dec 2026 01:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729051;
	bh=kKVe1c+gtBsJ582AeHo5KgIl5lR94wR6u9LTRxrXLkw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vp5FxisKl4DVzOe1jmOj8u+cKX96P6HeN/TN11XInZzMnyTW3009/EJpgeS5ObOT2
	 X5Rssg8iD68uTHN9JozSqeDGvXFFwmVvWbU6aoCmIh6hWLDBJ1X9+zJnQQbHIAy934
	 YaOmFpuEuyWjkh9LxGcMlrxRl2OtOz7MFjKSFD45fikaN6v7UmD2gqUk2a8Nk3zfhh
	 ysCuvE2uNcRdOSi/UsmNEs/w9olDs8WkLeG3KKBLC2VBe0XTEnBDdbDU9p/NkbLDRN
	 8bbjainQR1iXyVMphl7nC+qSHevrO3memzEKLh2bbN9rEdMZGOFirMDLJpqvvJQka8
	 7/Tz2EJR9DseQ==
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
	Stefan Berger <stefanb@linux.vnet.ibm.com>
Subject: [PATCH 01/25] tpm: vtpm_proxy: Allow the emulator to retry reads and writes
Date: Sun, 20 Dec 2026 03:10:12 +0200
Message-ID: <20261220011037.1461168-2-jarkko@kernel.org>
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


