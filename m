Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5A9606A336
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 01:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXOGZBNd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsNd76DSDz30WX;
	Sun, 20 Dec 2026 12:11:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797729083;
	cv=none; b=PgwF668feepbiF7dslFharyuNTseTn0Zi0YEFpArOLVZTjM79YLH9A8aQh+n3Qc9g6MfoweXdQH3mLh37hC6p0GqK7Fycj4EPLwfN+boWOrfcDnrBc4gaT6TKSi5tPJQfcMviTo+YuYR01xGVq5rG7lbIcik54lyxOKwMnrDLM+ixIN1yzwxhgtpoKQ8KOKN2s5Vv+z/GaNUdFdhP8YIOMOIllQGgEwXwJ6iBug4ilY9cjItIBSrF+UKHs5mbdX1uAJV9xTqgt0AjoQluq90i+dtDDPAAsMlPH6/z9DwMyrEQAt9araEShdODgftKxKaWLt85pV2cRwzPliePAMVCg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797729083; c=relaxed/relaxed;
	bh=T1yFolX/QWkHBFIDbRUCIzYLCAJcDNch+PlYStrnsVE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=X4LyQ1LGPtNzXNQYFjLzLyvPjD2hItblg8/fgyKUU2Pcplwvkf/SEsJu3+cqz8v8WgV+oRX96xzam3+gd/AkaelrFsq0VjJG/Xfa2agDAgnJ7iIHabqcN732GK2KVIbxt6AFS4dLa2uDstlf5tZnCnanK5SEzHhNfaMRWGIBTf0OdOxmMh+xbUIxwF4C/OFckeOeSrnFCQZNpNVXnoc+T6sFaOxXDnN5DngkTU2PN+P1BnPtCA4vAh+9a4l7N5BfeT63HdbsFm4JGtKrZHnkSiP02FW0szJ1P6lJNO7nhLvAxLyC/YpwqZyMjAIn+x152UKzquk7WkkRPHQXWoT79A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXOGZBNd; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXOGZBNd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsNd71B1jz3cDt
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 12:11:23 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 78C44411F9;
	Sun, 20 Dec 2026 01:11:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C9F991F000D9;
	Sun, 20 Dec 2026 01:11:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729081;
	bh=T1yFolX/QWkHBFIDbRUCIzYLCAJcDNch+PlYStrnsVE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GXOGZBNdwqxVO+2ulfFn1826fXuixLsEY+voNYPIowOERNhm/6DxHy4ac9OqHEjs6
	 TQmgAFKUkU72kT3XGjlzUDJBAdmFI2xhN+DNY5EWbPVb/+oExyqQFj5ctTUhLcJ6Rl
	 QmnRxUN814VIJVnjRtlMzv5PKQ9C1Y21ITqvhIAOgDF9miez8RBkAnmKn+1J6FFDof
	 y9rOSF8Qrb5k/rVpATZSZFMOPskgCdvDUbOnuQPnJFebomfO0iNop/JqUmMFrJNmeh
	 fPCyza4RovcaSKvc2uPTWfXZfriqH80DNbGl8uwH92vwDIx37nKig3DX4iaCky5j7K
	 Eaa19dUYozk2w==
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
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH 09/25] tpm: Look up command attributes once per TPM space command
Date: Sun, 20 Dec 2026 03:10:20 +0200
Message-ID: <20261220011037.1461168-10-jarkko@kernel.org>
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

Validation, command mapping and response mapping each search the same
command table. Look up the attributes once during validation and carry
them through both mapping steps.

Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Cc: linux-integrity@vger.kernel.org
Reviewed-by: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-cmd.c   |  4 +-
 drivers/char/tpm/tpm2-space.c | 73 ++++++++++++++---------------------
 include/linux/tpm.h           |  2 +-
 include/linux/tpm_command.h   |  2 +
 4 files changed, 32 insertions(+), 49 deletions(-)

diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index d58c306f7d93..431f4fa6111b 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -766,12 +766,10 @@ int tpm2_auto_startup(struct tpm_chip *chip)
 
 int tpm2_find_cc(struct tpm_chip *chip, u32 cc)
 {
-	u32 cc_mask;
 	int i;
 
-	cc_mask = 1 << TPM2_CC_ATTR_VENDOR | GENMASK(15, 0);
 	for (i = 0; i < chip->nr_commands; i++)
-		if (cc == (chip->cc_attrs_tbl[i] & cc_mask))
+		if (cc == (chip->cc_attrs_tbl[i] & TPM2_CC_MASK))
 			return i;
 
 	return -1;
diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index 5b0f233db898..a3e893e85462 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -221,19 +221,13 @@ static bool tpm2_map_to_phandle(struct tpm_space *space, void *handle)
 	return true;
 }
 
-static int tpm2_map_command(struct tpm_chip *chip, u32 cc, u8 *cmd)
+static int tpm2_map_command(struct tpm_chip *chip, u32 attrs, u8 *cmd)
 {
 	struct tpm_space *space = &chip->work_space;
 	unsigned int nr_handles;
-	u32 attrs;
 	__be32 *handle;
 	int i;
 
-	i = tpm2_find_cc(chip, cc);
-	if (i < 0)
-		return -EINVAL;
-
-	attrs = chip->cc_attrs_tbl[i];
 	nr_handles = (attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0);
 
 	handle = (__be32 *)&cmd[TPM_HEADER_SIZE];
@@ -247,15 +241,13 @@ static int tpm2_map_command(struct tpm_chip *chip, u32 cc, u8 *cmd)
 	return 0;
 }
 
-static int tpm_find_and_validate_cc(struct tpm_chip *chip,
-				    struct tpm_space *space,
-				    const void *cmd, size_t len)
+static int tpm_find_and_validate_cc(struct tpm_chip *chip, const void *cmd,
+				    size_t len, u32 *cc_attrs)
 {
-	const struct tpm_header *header = (const void *)cmd;
-	int i;
-	u32 cc;
-	u32 attrs;
+	const struct tpm_header *header = cmd;
 	unsigned int nr_handles;
+	u32 cc, attrs;
+	int i;
 
 	if (len < TPM_HEADER_SIZE || !chip->nr_commands)
 		return -EINVAL;
@@ -264,36 +256,35 @@ static int tpm_find_and_validate_cc(struct tpm_chip *chip,
 
 	i = tpm2_find_cc(chip, cc);
 	if (i < 0) {
-		dev_dbg(&chip->dev, "0x%04X is an invalid command\n",
-			cc);
+		dev_dbg(&chip->dev, "0x%04X is an invalid command\n", cc);
 		return -EOPNOTSUPP;
 	}
 
 	attrs = chip->cc_attrs_tbl[i];
 	nr_handles =
 		4 * ((attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0));
-	if (len < TPM_HEADER_SIZE + 4 * nr_handles)
-		goto err_len;
-
-	return cc;
-err_len:
-	dev_dbg(&chip->dev, "%s: insufficient command length %zu", __func__,
-		len);
-	return -EINVAL;
+	if (len < TPM_HEADER_SIZE + 4 * nr_handles) {
+		dev_dbg(&chip->dev, "%s: insufficient command length %zu",
+			__func__, len);
+		return -EINVAL;
+	}
+
+	*cc_attrs = attrs;
+	return 0;
 }
 
 int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
 		       size_t cmdsiz)
 {
+	u32 attrs;
 	int rc;
-	int cc;
 
 	if (!space)
 		return 0;
 
-	cc = tpm_find_and_validate_cc(chip, space, cmd, cmdsiz);
-	if (cc < 0)
-		return cc;
+	rc = tpm_find_and_validate_cc(chip, cmd, cmdsiz, &attrs);
+	if (rc)
+		return rc;
 
 	memcpy(&chip->work_space.context_tbl, &space->context_tbl,
 	       sizeof(space->context_tbl));
@@ -310,13 +301,13 @@ int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
 		return rc;
 	}
 
-	rc = tpm2_map_command(chip, cc, cmd);
+	rc = tpm2_map_command(chip, attrs, cmd);
 	if (rc) {
 		tpm2_flush_space(chip);
 		return rc;
 	}
 
-	chip->last_cc = cc;
+	chip->last_cc_attrs = attrs;
 	return 0;
 }
 
@@ -356,27 +347,18 @@ static u32 tpm2_map_to_vhandle(struct tpm_space *space, u32 phandle, bool alloc)
 	return TPM2_HT_TRANSIENT | (0xFFFFFF - i);
 }
 
-static int tpm2_map_response_header(struct tpm_chip *chip, u32 cc, u8 *rsp,
-				    size_t len)
+static int tpm2_map_response_header(struct tpm_chip *chip, u8 *rsp)
 {
 	struct tpm_space *space = &chip->work_space;
 	struct tpm_header *header = (struct tpm_header *)rsp;
 	u32 phandle;
 	u32 phandle_type;
 	u32 vhandle;
-	u32 attrs;
-	int i;
 
 	if (be32_to_cpu(header->return_code) != TPM2_RC_SUCCESS)
 		return 0;
 
-	i = tpm2_find_cc(chip, cc);
-	/* sanity check, should never happen */
-	if (i < 0)
-		return -EFAULT;
-
-	attrs = chip->cc_attrs_tbl[i];
-	if (!((attrs >> TPM2_CC_ATTR_RHANDLE) & 1))
+	if (!(chip->last_cc_attrs & BIT(TPM2_CC_ATTR_RHANDLE)))
 		return 0;
 
 	phandle = be32_to_cpup((__be32 *)&rsp[TPM_HEADER_SIZE]);
@@ -416,18 +398,19 @@ struct tpm2_cap_handles {
 	__be32 handles[];
 } __packed;
 
-static int tpm2_map_response_body(struct tpm_chip *chip, u32 cc, u8 *rsp,
-				  size_t len)
+static int tpm2_map_response_body(struct tpm_chip *chip, u8 *rsp, size_t len)
 {
 	struct tpm_space *space = &chip->work_space;
 	struct tpm_header *header = (struct tpm_header *)rsp;
 	struct tpm2_cap_handles *data;
+	u32 cc;
 	u32 phandle;
 	u32 phandle_type;
 	u32 vhandle;
 	int i;
 	int j;
 
+	cc = chip->last_cc_attrs & TPM2_CC_MASK;
 	if (cc != TPM2_CC_GET_CAPABILITY ||
 	    be32_to_cpu(header->return_code) != TPM2_RC_SUCCESS) {
 		return 0;
@@ -525,13 +508,13 @@ int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space,
 	if (!space)
 		return 0;
 
-	rc = tpm2_map_response_header(chip, chip->last_cc, buf, *bufsiz);
+	rc = tpm2_map_response_header(chip, buf);
 	if (rc) {
 		tpm2_flush_space(chip);
 		goto out;
 	}
 
-	rc = tpm2_map_response_body(chip, chip->last_cc, buf, *bufsiz);
+	rc = tpm2_map_response_body(chip, buf, *bufsiz);
 	if (rc) {
 		tpm2_flush_space(chip);
 		goto out;
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index 0f97abc82846..be042af1135d 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -153,7 +153,7 @@ struct tpm_chip {
 #endif /* CONFIG_ACPI */
 
 	struct tpm_space work_space;
-	u32 last_cc;
+	u32 last_cc_attrs;
 	u32 nr_commands;
 	u32 *cc_attrs_tbl;
 
diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index 9ea1ee3cbef1..900bb30482a2 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -258,6 +258,8 @@ enum tpm2_cc_attrs {
 	TPM2_CC_ATTR_VENDOR	= 29,
 };
 
+#define TPM2_CC_MASK (BIT(TPM2_CC_ATTR_VENDOR) | GENMASK(15, 0))
+
 enum tpm2_permanent_handles {
 	TPM2_RH_NULL		= 0x40000007,
 	TPM2_RS_PW		= 0x40000009,
-- 
2.47.3


