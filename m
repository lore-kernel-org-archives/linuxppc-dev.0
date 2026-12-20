Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFB2606A692
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 02:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uj8FNSjH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsQYM1301z3c00;
	Sun, 20 Dec 2026 13:38:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797734295;
	cv=none; b=ijXqe+tTf8zxopr1WWbS9OZiFOtCp9LQAgNKxEq5uGLb37AyZZVhYKfz9rTcsApUUvkPl8r1pY05POatult0pJMMCdpkdtpA4UUn1W785qDPLoielShNXZVJP7ajxP1gkFidoyj/pf42Kwa/nnXXpShtIl4LaqRiuOrBD+PLX/BqgKIkassGxE+EDtv/hXvlQRJBmDGks2sjM2dz2m+nk1p+RqElVGGQUiQAkXxOna2urkfg8UCpbEZM7H5bsNNkD7IkJH+f8yT9R62tbo/g5hLTej+uydSeo1RFx+NhdMFoVWrWDaQNe/yQfoZ68l2bFE7aEL4pnXPcnmsSP2nlJA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797734295; c=relaxed/relaxed;
	bh=j7DT1OBDHJFr8DWJjl4YU/G4CI5ICo4u7Ul9NvBwYec=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=UkeNeo7grhk8n8FMPEgdC0kfFyUpniFv+wdWizBBZDoEk+Za2GD6tzXKSt32JhjOoaWLGyNl81jN+7RmAR3HSTkV5P22sPQWUqNOxZWsX+OQLgd+VgXmDiS/pPl84TPGkEFKpivt8WpSg7T7EIgIPDUcTAmYayz5+mI2dpidpE+qMCyM/kHzlBQJPsxSxuApgisRQ2tWQ619/UsR4XHhY3gTqUoNqIdH8GXbCSH9dRjse7N6v/qtL4l+huUdUvC7iMMPLkSUkvSgel16evLjm+FAzLgSsuAgwH0aSnSLGaPsnHxHTGvm9BdoKuwHi3MKadE8HuU7DK/eB7g1u2jQ2w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uj8FNSjH; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uj8FNSjH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsQYL2H0lz3bVW
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 13:38:14 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 97E4461831;
	Sun, 20 Dec 2026 02:38:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BF6101F000D9;
	Sun, 20 Dec 2026 02:38:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734291;
	bh=j7DT1OBDHJFr8DWJjl4YU/G4CI5ICo4u7Ul9NvBwYec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uj8FNSjHmoHOOHjglJU+rTy0LLc+bGIPn5s327YncxoaU0ftfokwasgytLem6P0zy
	 z2HwqPX/2r9hlQYIJA/g5LuqISWD5nHiGhQb4jyElY6ojOMRHT33ave4hZGPf71zg8
	 H4MRBTsTMHNvjr8bUyle70rMhZ7tyrZ0s/6dneMQmWCt8DoCegwH8M7vnGaTttHQCW
	 LpbyG1lf/3GH/Sab6WwgsKBQQIOJG/pfsbHSqoCEk+uotmRYMzOnAaGOJ0nR/90fbu
	 Pyi8E9zinH+VEQRcY5+GvSWP4pJzzyab7nUJ0zPD86vqHLFC/H/R4mzGvhvo0FHt0m
	 NFRCms6D6+WhA==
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
Subject: [PATCH v2 02/25] tpm: vtpm_proxy: Honor O_NONBLOCK on reads
Date: Sun, 20 Dec 2026 04:37:25 +0200
Message-ID: <20261220023749.2382873-3-jarkko@kernel.org>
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

vtpm_proxy_fops_read() waits for a TPM command even when the emulator
sets O_NONBLOCK. If two readers wake up for the same command, the
second can return zero bytes because the first already cleared req_len.

Check req_len under buf_lock. If no command is available, return
-EAGAIN for O_NONBLOCK. Otherwise, wait and check req_len again after
acquiring buf_lock.

The wait condition and the status callback run without buf_lock. Use
atomic bit operations for the flags and pair the lockless reads of the
request and response lengths with WRITE_ONCE().

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 88 ++++++++++++++++++-------------
 1 file changed, 50 insertions(+), 38 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index d5f6fb50e2be..18343560d1cc 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -11,6 +11,7 @@
  */
 
 #include <linux/types.h>
+#include <linux/bitops.h>
 #include <linux/spinlock.h>
 #include <linux/uaccess.h>
 #include <linux/wait.h>
@@ -25,6 +26,13 @@
 
 #define VTPM_PROXY_REQ_COMPLETE_FLAG  BIT(0)
 
+enum {
+	STATE_OPENED_FLAG,
+	STATE_WAIT_RESPONSE_FLAG,	/* waiting for emulator response */
+	STATE_REGISTERED_FLAG,
+	STATE_DRIVER_COMMAND,		/* sending a driver specific command */
+};
+
 struct proxy_dev {
 	struct tpm_chip *chip;
 
@@ -34,11 +42,7 @@ struct proxy_dev {
 
 	struct mutex buf_lock;       /* protect buffer and flags */
 
-	long state;                  /* internal state */
-#define STATE_OPENED_FLAG        BIT(0)
-#define STATE_WAIT_RESPONSE_FLAG BIT(1)  /* waiting for emulator response */
-#define STATE_REGISTERED_FLAG	 BIT(2)
-#define STATE_DRIVER_COMMAND     BIT(3)  /* sending a driver specific command */
+	unsigned long state;
 
 	size_t req_len;              /* length of queued TPM request */
 	size_t resp_len;             /* length of queued TPM response */
@@ -76,21 +80,29 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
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
+		if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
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
+					       !test_bit(STATE_OPENED_FLAG, &proxy_dev->state));
+		if (sig)
+			return -EINTR;
 	}
 
-	len = proxy_dev->req_len;
-
 	if (count < len || len > sizeof(proxy_dev->buffer)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		pr_debug("Invalid size in recv: count=%zd, req_len=%zd\n",
@@ -104,8 +116,8 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 	}
 
 	memset(proxy_dev->buffer, 0, len);
-	proxy_dev->req_len = 0;
-	proxy_dev->state |= STATE_WAIT_RESPONSE_FLAG;
+	WRITE_ONCE(proxy_dev->req_len, 0);
+	set_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
@@ -130,13 +142,13 @@ static ssize_t vtpm_proxy_fops_write(struct file *filp, const char __user *buf,
 
 	mutex_lock(&proxy_dev->buf_lock);
 
-	if (!(proxy_dev->state & STATE_OPENED_FLAG)) {
+	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EPIPE;
 	}
 
 	if (count > sizeof(proxy_dev->buffer) ||
-	    !(proxy_dev->state & STATE_WAIT_RESPONSE_FLAG)) {
+	    !test_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EIO;
 	}
@@ -146,9 +158,9 @@ static ssize_t vtpm_proxy_fops_write(struct file *filp, const char __user *buf,
 		return -EFAULT;
 	}
 
-	proxy_dev->state &= ~STATE_WAIT_RESPONSE_FLAG;
-	proxy_dev->req_len = 0;
-	proxy_dev->resp_len = count;
+	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
+	WRITE_ONCE(proxy_dev->req_len, 0);
+	WRITE_ONCE(proxy_dev->resp_len, count);
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
@@ -179,7 +191,7 @@ static __poll_t vtpm_proxy_fops_poll(struct file *filp, poll_table *wait)
 	if (proxy_dev->req_len)
 		ret |= EPOLLIN | EPOLLRDNORM;
 
-	if (!(proxy_dev->state & STATE_OPENED_FLAG))
+	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state))
 		ret |= EPOLLHUP;
 
 	mutex_unlock(&proxy_dev->buf_lock);
@@ -198,7 +210,7 @@ static void vtpm_proxy_fops_open(struct file *filp)
 {
 	struct proxy_dev *proxy_dev = filp->private_data;
 
-	proxy_dev->state |= STATE_OPENED_FLAG;
+	set_bit(STATE_OPENED_FLAG, &proxy_dev->state);
 }
 
 /**
@@ -211,7 +223,7 @@ static void vtpm_proxy_fops_undo_open(struct proxy_dev *proxy_dev)
 {
 	mutex_lock(&proxy_dev->buf_lock);
 
-	proxy_dev->state &= ~STATE_OPENED_FLAG;
+	clear_bit(STATE_OPENED_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
@@ -268,7 +280,7 @@ static int vtpm_proxy_tpm_op_recv(struct tpm_chip *chip, u8 *buf, size_t count)
 	/* process gone ? */
 	mutex_lock(&proxy_dev->buf_lock);
 
-	if (!(proxy_dev->state & STATE_OPENED_FLAG)) {
+	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EPIPE;
 	}
@@ -283,7 +295,7 @@ static int vtpm_proxy_tpm_op_recv(struct tpm_chip *chip, u8 *buf, size_t count)
 	}
 
 	memcpy(buf, proxy_dev->buffer, len);
-	proxy_dev->resp_len = 0;
+	WRITE_ONCE(proxy_dev->resp_len, 0);
 
 out:
 	mutex_unlock(&proxy_dev->buf_lock);
@@ -336,23 +348,23 @@ static int vtpm_proxy_tpm_op_send(struct tpm_chip *chip, u8 *buf, size_t bufsiz,
 		return -EIO;
 	}
 
-	if (!(proxy_dev->state & STATE_DRIVER_COMMAND) &&
+	if (!test_bit(STATE_DRIVER_COMMAND, &proxy_dev->state) &&
 	    vtpm_proxy_is_driver_command(chip, buf, count))
 		return -EFAULT;
 
 	mutex_lock(&proxy_dev->buf_lock);
 
-	if (!(proxy_dev->state & STATE_OPENED_FLAG)) {
+	if (!test_bit(STATE_OPENED_FLAG, &proxy_dev->state)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EPIPE;
 	}
 
-	proxy_dev->resp_len = 0;
+	WRITE_ONCE(proxy_dev->resp_len, 0);
 
-	proxy_dev->req_len = count;
+	WRITE_ONCE(proxy_dev->req_len, count);
 	memcpy(proxy_dev->buffer, buf, count);
 
-	proxy_dev->state &= ~STATE_WAIT_RESPONSE_FLAG;
+	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
@@ -370,7 +382,7 @@ static u8 vtpm_proxy_tpm_op_status(struct tpm_chip *chip)
 {
 	struct proxy_dev *proxy_dev = dev_get_drvdata(&chip->dev);
 
-	if (proxy_dev->resp_len)
+	if (READ_ONCE(proxy_dev->resp_len))
 		return VTPM_PROXY_REQ_COMPLETE_FLAG;
 
 	return 0;
@@ -383,7 +395,7 @@ static bool vtpm_proxy_tpm_req_canceled(struct tpm_chip  *chip, u8 status)
 
 	mutex_lock(&proxy_dev->buf_lock);
 
-	ret = !(proxy_dev->state & STATE_OPENED_FLAG);
+	ret = !test_bit(STATE_OPENED_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
@@ -408,11 +420,11 @@ static int vtpm_proxy_request_locality(struct tpm_chip *chip, int locality)
 
 	tpm_buf_append_u8(buf, locality);
 
-	proxy_dev->state |= STATE_DRIVER_COMMAND;
+	set_bit(STATE_DRIVER_COMMAND, &proxy_dev->state);
 
 	rc = tpm_transmit_cmd(chip, buf, 0, "attempting to set locality");
 
-	proxy_dev->state &= ~STATE_DRIVER_COMMAND;
+	clear_bit(STATE_DRIVER_COMMAND, &proxy_dev->state);
 
 	if (rc < 0)
 		return rc;
@@ -452,7 +464,7 @@ static void vtpm_proxy_work(struct work_struct *work)
 	if (rc)
 		vtpm_proxy_fops_undo_open(proxy_dev);
 	else
-		proxy_dev->state |= STATE_REGISTERED_FLAG;
+		set_bit(STATE_REGISTERED_FLAG, &proxy_dev->state);
 }
 
 /*
@@ -593,7 +605,7 @@ static void vtpm_proxy_delete_device(struct proxy_dev *proxy_dev)
 	 */
 	vtpm_proxy_fops_undo_open(proxy_dev);
 
-	if (proxy_dev->state & STATE_REGISTERED_FLAG)
+	if (test_bit(STATE_REGISTERED_FLAG, &proxy_dev->state))
 		tpm_chip_unregister(proxy_dev->chip);
 
 	vtpm_proxy_delete_proxy_dev(proxy_dev);
-- 
2.47.3


