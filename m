Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7160A606A68B
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 06:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmAYAq7r
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt7Jz0hzYz3btZ;
	Mon, 21 Dec 2026 17:14:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797833699;
	cv=none; b=exMmBE2b6f2ZV+ziUlltKRLLkUk1jaAJkXPMtsvBQgro8n1bTV5s06xqr9uKC4CuKOaDq+3Mr3FLDRV11u6pYsTKJ9xjr76biWmO3XL99qtR3985xmL0W6T2+04Fz9cXD22WSXJonT8W/YI4tOCgg/DDbNBMB7ZkwW41YNBs0RLl4+5OgE6eyRGq2cEpk+hebU1uUqw6H+0d4brPzg1QEUWCesJSMrQdylIchXK+WIYSQ59mQv8bL/xV6aAdPn/VEfC9/OBSFMATElo8fdt8mOWE9u8cHywaiMzhaN7tCZve5+MPCfUxNCbpC+tLJ8D3B5KRmUeKuSD4Ys2ELajavg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797833699; c=relaxed/relaxed;
	bh=TFR6THJI+nWplQ5UFsV4jgFjPta6pdwxETqYBO81po0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=h052o4B0/qrL/Rv9myvVJq/yrwU4N5SZgu88nkhYkekJSgOcF2dlWorJwEzAOEneNIPcn/uG1x24+QtKQubJkyGv4fZJGRQ9wpG/TexD/C2/5+XVItwmAJ9PLxjtiBoQYOHiqhZyMjasILGWcBlp+i3YXaPWPyAW0d8IPOHpahjaDZKTZlp8BObHOZWKyd7vD3m2AVosSW6RPsQF+9WHp3u1pZEi5bAoBbloFYOaL9SPwNxsquY/xO9NmsmVL2kY8K3xQt7ChTdYYRORR77m1wh7XAKtpJLd1AXgmzogZEoKe23j17WzYdf9u7OM096IaoSbThN1NLLeopUzvXxAUQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmAYAq7r; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmAYAq7r;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt7Jy2M6Cz2y1Y
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 17:14:58 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 21706612AC;
	Mon, 21 Dec 2026 06:14:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4942E1F000DE;
	Mon, 21 Dec 2026 06:14:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797833695;
	bh=TFR6THJI+nWplQ5UFsV4jgFjPta6pdwxETqYBO81po0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LmAYAq7rztx58cW8R1r496h9o2tg39OlCr++CFLYZgCsN+FxXLy/wqh80OznKq5um
	 pqxVIm2s+Qb/WgtwhGYGiG0KZ4GmxVX9j7uWWkdlemOsIEW0iDf9Te4lNRISLiauny
	 snmx5th0AyJcRp9u9SmE4zC95UBjBaWwhSiu4hPTXU9g/KZbUA7Yg0QWjlv5Yo/6oR
	 FtXlS3kT2ZjWGNJg8GWsYZIsbkq+pZY7yKIA3B2iFQ9Wx90j1ZVPCJzK8CIFXs0mSk
	 x/1cMqK1B/1GqGjbBrpdmFG0OwqIUpKsZX+vlYGo3u2SZ/7+WIxkt/01tmTtBhF1cE
	 dgpEd7al9eyJg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	Arun Menon <armenon@redhat.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH 3/7] tpm: Validate the primary before returning its handle
Date: Mon, 21 Dec 2026 08:14:18 +0200
Message-ID: <20261221061422.2218551-4-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221061422.2218551-1-jarkko@kernel.org>
References: <20261221061422.2218551-1-jarkko@kernel.org>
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

A malformed TPM2_CreatePrimary reply can leave a transient key loaded
and expose a partially parsed result to the caller.

Check the parameter and coordinate lengths and compare the returned
Name with the hash of the public area. Publish the handle and point only
on success. Flush the handle on failure.

Fixes: d2add27cf2b8 ("tpm: Add NULL primary creation")
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-sessions.c | 113 +++++++++++++++++--------------
 1 file changed, 61 insertions(+), 52 deletions(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 9608e545602c..0ac7386e7d42 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -1110,17 +1110,20 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 {
 	struct tpm_header *head = (struct tpm_header *)buf->data;
 	off_t offset_r = TPM_HEADER_SIZE, offset_t;
-	u16 len = TPM_HEADER_SIZE;
 	u32 total_len = be32_to_cpu(head->length);
+	u8 resp_name[TPM2_NULL_NAME_SIZE];
 	u32 val, param_len, keyhandle;
+	const u8 *ec_x, *ec_y;
+	u16 len;
 
+	if (tpm_buf_length(buf) < TPM_HEADER_SIZE + 4)
+		return -EIO;
 	keyhandle = tpm_buf_read_u32(buf, &offset_r);
-	if (handle)
-		*handle = keyhandle;
-	else
-		tpm2_flush_context(chip, keyhandle);
-
+	if (total_len < TPM_HEADER_SIZE + 8 || total_len > tpm_buf_length(buf))
+		goto err_inval;
 	param_len = tpm_buf_read_u32(buf, &offset_r);
+	if (param_len > total_len - TPM_HEADER_SIZE - 8)
+		goto err_inval;
 	/*
 	 * param_len doesn't include the header, but all the other
 	 * lengths and offsets do, so add it to parm len to make
@@ -1128,140 +1131,146 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	 */
 	param_len += TPM_HEADER_SIZE;
 
-	if (param_len + 8 > total_len)
-		return -EINVAL;
 	len = tpm_buf_read_u16(buf, &offset_r);
 	offset_t = offset_r;
-	if (offset_r + len > tpm_buf_length(buf))
-		return -EINVAL;
-	if (name) {
-		/*
-		 * now we have the public area, compute the name of
-		 * the object
-		 */
-		put_unaligned_be16(TPM_ALG_SHA256, name);
-		sha256(&buf->data[offset_r], len, name + 2);
-	}
+	offset_r += len;
+	if (offset_r > param_len || offset_r > tpm_buf_length(buf))
+		goto err_inval;
+
+	put_unaligned_be16(TPM_ALG_SHA256, resp_name);
+	sha256(&buf->data[offset_t], len, resp_name + 2);
 
 	/* validate the public key */
 	val = tpm_buf_read_u16(buf, &offset_t);
 
 	/* key type (must be what we asked for) */
 	if (val != TPM_ALG_ECC)
-		return -EINVAL;
+		goto err_inval;
 	val = tpm_buf_read_u16(buf, &offset_t);
 
 	/* name algorithm */
 	if (val != TPM_ALG_SHA256)
-		return -EINVAL;
+		goto err_inval;
 	val = tpm_buf_read_u32(buf, &offset_t);
 
 	/* object properties */
 	if (val != TPM2_OA_NULL_KEY)
-		return -EINVAL;
+		goto err_inval;
 
 	/* auth policy (empty) */
 	val = tpm_buf_read_u16(buf, &offset_t);
 	if (val != 0)
-		return -EINVAL;
+		goto err_inval;
 
 	/* symmetric key parameters */
 	val = tpm_buf_read_u16(buf, &offset_t);
 	if (val != TPM_ALG_AES)
-		return -EINVAL;
+		goto err_inval;
 
 	/* symmetric key length */
 	val = tpm_buf_read_u16(buf, &offset_t);
 	if (val != AES_KEY_BITS)
-		return -EINVAL;
+		goto err_inval;
 
 	/* symmetric encryption scheme */
 	val = tpm_buf_read_u16(buf, &offset_t);
 	if (val != TPM_ALG_CFB)
-		return -EINVAL;
+		goto err_inval;
 
 	/* signing scheme */
 	val = tpm_buf_read_u16(buf, &offset_t);
 	if (val != TPM_ALG_NULL)
-		return -EINVAL;
+		goto err_inval;
 
 	/* ECC Curve */
 	val = tpm_buf_read_u16(buf, &offset_t);
 	if (val != TPM2_ECC_NIST_P256)
-		return -EINVAL;
+		goto err_inval;
 
 	/* KDF Scheme */
 	val = tpm_buf_read_u16(buf, &offset_t);
 	if (val != TPM_ALG_NULL)
-		return -EINVAL;
+		goto err_inval;
 
 	/* extract public key (x and y points) */
 	val = tpm_buf_read_u16(buf, &offset_t);
-	if (val != EC_PT_SZ)
-		return -EINVAL;
-	memcpy(chip->null_ec_key_x, &buf->data[offset_t], val);
+	if (val != EC_PT_SZ || offset_t + val > offset_r)
+		goto err_inval;
+	ec_x = &buf->data[offset_t];
 	offset_t += val;
 	val = tpm_buf_read_u16(buf, &offset_t);
-	if (val != EC_PT_SZ)
-		return -EINVAL;
-	memcpy(chip->null_ec_key_y, &buf->data[offset_t], val);
+	if (val != EC_PT_SZ || offset_t + val > offset_r)
+		goto err_inval;
+	ec_y = &buf->data[offset_t];
 	offset_t += val;
 
-	/* original length of the whole TPM2B */
-	offset_r += len;
-
 	/* should have exactly consumed the TPM2B public structure */
 	if (offset_t != offset_r)
-		return -EINVAL;
-	if (offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/* creation data (skip) */
 	len = tpm_buf_read_u16(buf, &offset_r);
 	offset_r += len;
 	if (offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/* creation digest (must be sha256) */
 	len = tpm_buf_read_u16(buf, &offset_r);
 	offset_r += len;
 	if (len != SHA256_DIGEST_SIZE || offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/* TPMT_TK_CREATION follows */
 	/* tag, must be TPM_ST_CREATION (0x8021) */
 	val = tpm_buf_read_u16(buf, &offset_r);
 	if (val != TPM2_ST_CREATION || offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/* hierarchy */
 	val = tpm_buf_read_u32(buf, &offset_r);
 	if (val != hierarchy || offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/* the ticket digest HMAC (might not be sha256) */
 	len = tpm_buf_read_u16(buf, &offset_r);
 	offset_r += len;
 	if (offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/*
 	 * finally we have the name, which is a sha256 digest plus a 2
 	 * byte algorithm type
 	 */
 	len = tpm_buf_read_u16(buf, &offset_r);
-	if (offset_r + len != param_len + 8)
-		return -EINVAL;
-	if (len != SHA256_DIGEST_SIZE + 2)
-		return -EINVAL;
+	if (offset_r + len != param_len + 8 || len != sizeof(resp_name))
+		goto err_inval;
 
-	if (memcmp(chip->null_key_name, &buf->data[offset_r],
-		   SHA256_DIGEST_SIZE + 2) != 0) {
+	if (memcmp(resp_name, &buf->data[offset_r], sizeof(resp_name)) != 0) {
+		dev_err(&chip->dev, "primary key name comparison failed\n");
+		goto err_inval;
+	}
+
+	if (name == chip->null_key_name) {
+		memcpy(chip->null_ec_key_x, ec_x, EC_PT_SZ);
+		memcpy(chip->null_ec_key_y, ec_y, EC_PT_SZ);
+	} else if (memcmp(chip->null_key_name, resp_name, sizeof(resp_name)) != 0) {
 		dev_err(&chip->dev, "NULL Seed name comparison failed\n");
-		return -EINVAL;
+		goto err_inval;
 	}
 
+	if (name)
+		memcpy(name, resp_name, sizeof(resp_name));
+
+	if (handle)
+		*handle = keyhandle;
+	else
+		tpm2_flush_context(chip, keyhandle);
+
 	return 0;
+
+err_inval:
+	tpm2_flush_context(chip, keyhandle);
+	return -EINVAL;
 }
 
 /**
-- 
2.47.3


