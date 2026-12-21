Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1439606A682
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 06:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMnHPeVY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt87t5fxKz3bSF;
	Mon, 21 Dec 2026 17:52:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797835930;
	cv=none; b=nrKLjLk0dnKCbr2giwPyjU9Ab03zvTy+3j6sHUuPysSpOilMCV+jGyVUeWQSUZxg9s/usK4YlKnkWLOWf9P+eSFH6cCqj+T8E7IYAoTxM2HcFZYg9B8d6I4HWwbd5tFp84RyEuAM6B69DsjRS9R6A/raE3MuMWfJ7sO3Bf52V7oppm1SSi5nCNfVKHrkM2SkjF9SEDydsZSvWMYRbYejqZcTDpziqrTxAgC6prwavoPVu9TT98XWF5yjgg2JXLs/F9EydomYm7S+cY+rCHa9ziPpektgwVK3P/swooGKZkU0cnW5LlxZxh6d46lJbLw+NxeTtizZrlKvoogBrDUmAg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797835930; c=relaxed/relaxed;
	bh=0RiKBQo+yp47NVWq6FLXD0dmX+kX9fDovqX7PlS0JI8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=PqM79cYn5hM+8kRPZmE44NsHrIpRG7GC9EYuavWXeeCZjHVSt6qjAeK8Py1dD6NuL/bRSpE0O+o+nDOCdLUC0FggiHUu1hOuLVVaD506kD88kJ6ZodNjKvqjuXySdl0ZTqTaPGPFcxUE61qPqYiPMHmWwb2uabIk6DHOh6FC0bVxJ736kMeK37iV16kn8cMj0B+f61j2F/SAuC9sTM6vRwLtPCHgC6exJl8rJgyEl/FXxxcTP8Sdfj/1J+UP968mBI5ejlXoOfMk1AA6TYkAMP7rE/E2kF4CCoW0OWuKTE1AUWZvrhP3DumIppQLZVBE20TrOw4My5Nq2DXw/qlVtQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMnHPeVY; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMnHPeVY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt87t03P5z2ySJ
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 17:52:10 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 1474441317;
	Mon, 21 Dec 2026 06:52:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4D5B51F008B4;
	Mon, 21 Dec 2026 06:52:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835928;
	bh=0RiKBQo+yp47NVWq6FLXD0dmX+kX9fDovqX7PlS0JI8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BMnHPeVYbNMsfZ0QZ1H0sRXI9hE8rLa92VGFW/yhSMdxU/8QJRpp5lUWltudrcskV
	 Kqoa2cgza6fHUXKTI+TpagZKaQceKZVdtHM/MZuGAo0Owt4y5kD34+6Fzqeknmf5v8
	 b5zxVQ3N01J4cAVERRSEgFEf+akDKW0R21aqmDI9wHA0tknZzkuaUw6d0BCr/RJt4U
	 Yh6t9SaKdJmWOgLfnbhAgQOhXlv0RdjJADpwGa0aBdQ0zOP3HGZ7ViF4iRoe86Jjzr
	 Uk37HOzDUHH4BE8pAc0m+jJXax4yXzQ6ZJYwx5Mya2lOuQmXC38AiD1OmpsBU4MO81
	 1jia8y4+08ECw==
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
Subject: [PATCH v3 01/15] tpm: Look up command attributes once per TPM space command
Date: Mon, 21 Dec 2026 08:51:35 +0200
Message-ID: <20261221065150.3010904-2-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221065150.3010904-1-jarkko@kernel.org>
References: <20261221065150.3010904-1-jarkko@kernel.org>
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

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

Validation, command mapping and response mapping each search the same
command table. Look up the attributes once during validation and carry
them through both mapping steps.

Use the same handle count for validation and mapping. Convert it to
bytes once: a command with one handle needs four bytes after the
header, not sixteen. Use the packed handle list to size the reply.

Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Cc: linux-integrity@vger.kernel.org
Reviewed-by: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm.h        |   6 ++
 drivers/char/tpm/tpm2-cmd.c   |   4 +-
 drivers/char/tpm/tpm2-space.c | 169 ++++++++++++----------------------
 include/linux/tpm.h           |   2 +-
 include/linux/tpm_command.h   |   3 +
 5 files changed, 70 insertions(+), 114 deletions(-)

diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 212ca2410c93..2e74efbc652e 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -124,6 +124,12 @@ unsigned long tpm2_calc_ordinal_duration(u32 ordinal);
 int tpm2_probe(struct tpm_chip *chip);
 int tpm2_get_cc_attrs_tbl(struct tpm_chip *chip);
 int tpm2_find_cc(struct tpm_chip *chip, u32 cc);
+
+static inline unsigned int tpm2_cmd_handles(u32 attrs)
+{
+	return (attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0);
+}
+
 int tpm2_init_space(struct tpm_space *space, unsigned int buf_size);
 void tpm2_del_space(struct tpm_chip *chip, struct tpm_space *space);
 void tpm2_flush_space(struct tpm_chip *chip);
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
index 5b0f233db898..8985d44f3f7d 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -206,56 +206,36 @@ static int tpm2_load_space(struct tpm_chip *chip)
 	return 0;
 }
 
-static bool tpm2_map_to_phandle(struct tpm_space *space, void *handle)
+static int tpm2_map_command(struct tpm_chip *chip, u32 attrs, u8 *cmd)
 {
-	u32 vhandle = be32_to_cpup((__be32 *)handle);
-	u32 phandle;
-	int i;
-
-	i = 0xFFFFFF - (vhandle & 0xFFFFFF);
-	if (i >= ARRAY_SIZE(space->context_tbl) || !space->context_tbl[i])
-		return false;
-
-	phandle = space->context_tbl[i];
-	*((__be32 *)handle) = cpu_to_be32(phandle);
-	return true;
-}
-
-static int tpm2_map_command(struct tpm_chip *chip, u32 cc, u8 *cmd)
-{
-	struct tpm_space *space = &chip->work_space;
-	unsigned int nr_handles;
-	u32 attrs;
-	__be32 *handle;
-	int i;
+	const struct tpm_space *space = &chip->work_space;
+	unsigned int nr_handles = tpm2_cmd_handles(attrs);
+	u8 *p = cmd + TPM_HEADER_SIZE;
+	unsigned int i;
 
-	i = tpm2_find_cc(chip, cc);
-	if (i < 0)
-		return -EINVAL;
+	for (i = 0; i < nr_handles; i++, p += sizeof(u32)) {
+		u32 handle = get_unaligned_be32(p);
+		u32 slot;
 
-	attrs = chip->cc_attrs_tbl[i];
-	nr_handles = (attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0);
+		if (tpm2_handle_mso(handle) != TPM2_MSO_VOLATILE)
+			continue;
 
-	handle = (__be32 *)&cmd[TPM_HEADER_SIZE];
-	for (i = 0; i < nr_handles; i++, handle++) {
-		if ((be32_to_cpu(*handle) & 0xFF000000) == TPM2_HT_TRANSIENT) {
-			if (!tpm2_map_to_phandle(space, handle))
-				return -EINVAL;
-		}
+		slot = 0xFFFFFF - (handle & 0xFFFFFF);
+		if (slot >= ARRAY_SIZE(space->context_tbl) || !space->context_tbl[slot])
+			return -EINVAL;
+		put_unaligned_be32(space->context_tbl[slot], p);
 	}
 
 	return 0;
 }
 
-static int tpm_find_and_validate_cc(struct tpm_chip *chip,
-				    struct tpm_space *space,
-				    const void *cmd, size_t len)
+static int tpm_find_and_validate_cc(struct tpm_chip *chip, const void *cmd,
+				    size_t len, u32 *cc_attrs)
 {
-	const struct tpm_header *header = (const void *)cmd;
+	const struct tpm_header *header = cmd;
+	size_t handle_bytes;
+	u32 cc, attrs;
 	int i;
-	u32 cc;
-	u32 attrs;
-	unsigned int nr_handles;
 
 	if (len < TPM_HEADER_SIZE || !chip->nr_commands)
 		return -EINVAL;
@@ -264,36 +244,34 @@ static int tpm_find_and_validate_cc(struct tpm_chip *chip,
 
 	i = tpm2_find_cc(chip, cc);
 	if (i < 0) {
-		dev_dbg(&chip->dev, "0x%04X is an invalid command\n",
-			cc);
+		dev_dbg(&chip->dev, "0x%04X is an invalid command\n", cc);
 		return -EOPNOTSUPP;
 	}
 
 	attrs = chip->cc_attrs_tbl[i];
-	nr_handles =
-		4 * ((attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0));
-	if (len < TPM_HEADER_SIZE + 4 * nr_handles)
-		goto err_len;
-
-	return cc;
-err_len:
-	dev_dbg(&chip->dev, "%s: insufficient command length %zu", __func__,
-		len);
-	return -EINVAL;
+	handle_bytes = sizeof(u32) * tpm2_cmd_handles(attrs);
+	if (len < TPM_HEADER_SIZE + handle_bytes) {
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
@@ -310,13 +288,13 @@ int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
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
 
@@ -356,42 +334,30 @@ static u32 tpm2_map_to_vhandle(struct tpm_space *space, u32 phandle, bool alloc)
 	return TPM2_HT_TRANSIENT | (0xFFFFFF - i);
 }
 
-static int tpm2_map_response_header(struct tpm_chip *chip, u32 cc, u8 *rsp,
-				    size_t len)
+static int tpm2_map_response_header(struct tpm_chip *chip, u8 *rsp)
 {
 	struct tpm_space *space = &chip->work_space;
 	struct tpm_header *header = (struct tpm_header *)rsp;
 	u32 phandle;
-	u32 phandle_type;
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
 
-	phandle = be32_to_cpup((__be32 *)&rsp[TPM_HEADER_SIZE]);
-	phandle_type = phandle & 0xFF000000;
-
-	switch (phandle_type) {
-	case TPM2_HT_TRANSIENT:
+	phandle = get_unaligned_be32(rsp + TPM_HEADER_SIZE);
+	switch (tpm2_handle_mso(phandle)) {
+	case TPM2_MSO_VOLATILE:
 		vhandle = tpm2_map_to_vhandle(space, phandle, true);
 		if (!vhandle)
 			goto out_no_slots;
 
-		*(__be32 *)&rsp[TPM_HEADER_SIZE] = cpu_to_be32(vhandle);
+		put_unaligned_be32(vhandle, rsp + TPM_HEADER_SIZE);
 		break;
-	case TPM2_HT_HMAC_SESSION:
-	case TPM2_HT_POLICY_SESSION:
+	case TPM2_MSO_SESSION:
+	case TPM2_MSO_POLICY:
 		if (!tpm2_add_session(chip, phandle))
 			goto out_no_slots;
 		break;
@@ -416,59 +382,42 @@ struct tpm2_cap_handles {
 	__be32 handles[];
 } __packed;
 
-static int tpm2_map_response_body(struct tpm_chip *chip, u32 cc, u8 *rsp,
-				  size_t len)
+static int tpm2_map_response_body(struct tpm_chip *chip, u8 *rsp, size_t len)
 {
 	struct tpm_space *space = &chip->work_space;
 	struct tpm_header *header = (struct tpm_header *)rsp;
 	struct tpm2_cap_handles *data;
-	u32 phandle;
-	u32 phandle_type;
-	u32 vhandle;
-	int i;
-	int j;
+	u32 cc, count, i, j;
 
+	cc = chip->last_cc_attrs & TPM2_CC_MASK;
 	if (cc != TPM2_CC_GET_CAPABILITY ||
 	    be32_to_cpu(header->return_code) != TPM2_RC_SUCCESS) {
 		return 0;
 	}
 
-	if (len < TPM_HEADER_SIZE + 9)
+	if (len < TPM_HEADER_SIZE + sizeof(*data))
 		return -EFAULT;
 
 	data = (void *)&rsp[TPM_HEADER_SIZE];
 	if (be32_to_cpu(data->capability) != TPM2_CAP_HANDLES)
 		return 0;
 
-	if (be32_to_cpu(data->count) > (UINT_MAX - TPM_HEADER_SIZE - 9) / 4)
+	count = be32_to_cpu(data->count);
+	if (len - TPM_HEADER_SIZE != struct_size(data, handles, count))
 		return -EFAULT;
 
-	if (len != TPM_HEADER_SIZE + 9 + 4 * be32_to_cpu(data->count))
-		return -EFAULT;
-
-	for (i = 0, j = 0; i < be32_to_cpu(data->count); i++) {
-		phandle = be32_to_cpup((__be32 *)&data->handles[i]);
-		phandle_type = phandle & 0xFF000000;
-
-		switch (phandle_type) {
-		case TPM2_HT_TRANSIENT:
-			vhandle = tpm2_map_to_vhandle(space, phandle, false);
-			if (!vhandle)
-				break;
-
-			data->handles[j] = cpu_to_be32(vhandle);
-			j++;
-			break;
+	for (i = 0, j = 0; i < count; i++) {
+		u32 handle = be32_to_cpu(data->handles[i]);
 
-		default:
-			data->handles[j] = cpu_to_be32(phandle);
-			j++;
-			break;
+		if (tpm2_handle_mso(handle) == TPM2_MSO_VOLATILE) {
+			handle = tpm2_map_to_vhandle(space, handle, false);
+			if (!handle)
+				continue;
 		}
-
+		data->handles[j++] = cpu_to_be32(handle);
 	}
 
-	header->length = cpu_to_be32(TPM_HEADER_SIZE + 9 + 4 * j);
+	header->length = cpu_to_be32(TPM_HEADER_SIZE + struct_size(data, handles, j));
 	data->count = cpu_to_be32(j);
 	return 0;
 }
@@ -525,13 +474,13 @@ int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space,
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
index 9ea1ee3cbef1..5f8cc0feb5f8 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -3,6 +3,7 @@
 #define __LINUX_TPM_COMMAND_H__
 
 #include <crypto/sha2.h>
+#include <linux/bits.h>
 
 /*
  * == TPM 1 Family Chips ==
@@ -258,6 +259,8 @@ enum tpm2_cc_attrs {
 	TPM2_CC_ATTR_VENDOR	= 29,
 };
 
+#define TPM2_CC_MASK (BIT(TPM2_CC_ATTR_VENDOR) | GENMASK(15, 0))
+
 enum tpm2_permanent_handles {
 	TPM2_RH_NULL		= 0x40000007,
 	TPM2_RS_PW		= 0x40000009,
-- 
2.47.3


