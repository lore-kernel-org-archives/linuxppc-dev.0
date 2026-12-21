Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B34606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 06:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVVWmU/1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt88V1BdQz3bQl;
	Mon, 21 Dec 2026 17:52:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797835962;
	cv=none; b=G0rP+gnFhfI67bMvcoU0ZHrgb27sJ+QlHfhHK4Vfd2+NIi/06tbxo5W997Kb9MO/zoEP5WGx9JjCNupEMU/RlVgCrum1Z3Ql6v2fiGp13AVPNG/jt400GdrtOQfVEaZdHy5BDbT7HeUwYF3nhYgwPwxkGxz3AdbIsjZQkHnQlAoZoZJFpgXhL9UO4AESG8DlGBFpD0pVkHXzdL3CLfV4sA2MDxPt0z1JVdH++G90F8Gblyqd/pFT8djoX/u90SzcMMDFh+W8kcHdAc6IE+XH0/z1hbOYDuBoudIbbB2ilpMPsN8zD0q8u5yPBq4x4I+2DEmmvkeTw10d9mMnfgw2nw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797835962; c=relaxed/relaxed;
	bh=yJZc7MSx+Gsv6nBkP0dmgdw7NCyu5WtQeF8ACHm2QC0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=FLOKCekuAPTzOKFFmIfwnBjeVx5VBABOhZ5j9vmhvhQTrxKlcz7zWUtYgNTvlrY1GPrWpyig3CSwP0+F375aQx+bIMufKKh68xWBFUkAH3X+2K4KCbYCBVrgJMkaTFswdtRc1kXMFc3rAGEhxh8E2Ew1eb4/YX7/X8nHJFGr9YZDdtkLOZ6zrL3qL8ng09QVH24y0hg2CzDgMP7NnMnYYlGcpMMjb6ZDKQRPYT6lqQ4Dmvc+x7Vl/ghDEUI9g/4E4ednGOxiI7ww+KhyDHIteyjYUpyXNPQaoRMf8QHimXQJDxfCi9/R7IPA6oHoJ9/ja2nRaSVJD+pExPd4ihYi9w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVVWmU/1; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVVWmU/1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt88T2zsHz2ybQ
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 17:52:41 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 8B3016187E;
	Mon, 21 Dec 2026 06:52:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8A7751F000D9;
	Mon, 21 Dec 2026 06:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835959;
	bh=yJZc7MSx+Gsv6nBkP0dmgdw7NCyu5WtQeF8ACHm2QC0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AVVWmU/1kQxaGHf9qBspdETDtjlD7vpO6OqdROINMqN11pkqa6Dl+mk6ijjEVywTD
	 E3jo5DN/jGqfANzhv62cdyWdNuVDLyMru7V7nLpvdSeQCXeP7E979hhFSXUVi2NmQN
	 PgyxDaJv7joojvr57VEqUogkFfDaeXSf9jYToG/DKLihOdjNGDpIIiaVMzNot6BqG3
	 Njb6BZPr2tjGkOTpUG+5OlAG/jEJNsiFfuazDMGacFPoPg91l5THIeBiyhjitsXTyI
	 C8eVOOttAPt1Tl9PXlB1Ks9ZMpe3hB0dpLhY97TVGjFBnF27ynp96oVSwrjG7xsj6D
	 FQQ1iT3zKFaDw==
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
Subject: [PATCH v3 09/15] tpm: Use a static parameter body in tpm2_create_primary()
Date: Mon, 21 Dec 2026 08:51:43 +0200
Message-ID: <20261221065150.3010904-10-jarkko@kernel.org>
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

TPM2_CreatePrimary allocates an 8 KiB scratch buffer for 40 bytes of
constant parameters. Append a packed big-endian structure instead.
Derive both TPM2B lengths from their contents and check the total size
at build time.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-sessions.c | 139 ++++++++++++++-----------------
 1 file changed, 62 insertions(+), 77 deletions(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 5b6cb8e258d7..714bd40f2c1a 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -1212,93 +1212,78 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
 			       u32 *handle, u8 *name)
 {
-	struct tpm_buf *template __free(kfree) = NULL;
+	/*
+	 * User space must be able to recreate and certify the NULL primary.
+	 * Follow TCG TPM v2.0 Provisioning Guidance for the SRK ECC key H
+	 * template (H has zero size unique points).
+	 */
+	static const struct {
+		struct {
+			__be16 size;
+			struct {
+				__be16 user_auth_size;
+				__be16 data_size;
+			} __packed sensitive;
+		} __packed in_sensitive;
+		struct {
+			__be16 size;
+			struct {
+				__be16 object_type;
+				__be16 name_alg;
+				__be32 object_attributes;
+				__be16 auth_policy_size;
+				struct {
+					struct {
+						__be16 algorithm;
+						__be16 key_bits;
+						__be16 mode;
+					} __packed symmetric;
+					__be16 scheme;
+					__be16 curve_id;
+					__be16 kdf;
+				} __packed parameters;
+				struct {
+					__be16 x_size;
+					__be16 y_size;
+				} __packed unique;
+			} __packed public_area;
+		} __packed in_public;
+		__be16 outside_info_size;
+		__be32 creation_pcr_count;
+	} __packed body = {
+		.in_sensitive.size = cpu_to_be16(sizeof(body.in_sensitive.sensitive)),
+		.in_public.size = cpu_to_be16(sizeof(body.in_public.public_area)),
+		.in_public.public_area = {
+			.object_type = cpu_to_be16(TPM_ALG_ECC),
+			.name_alg = cpu_to_be16(TPM_ALG_SHA256),
+			.object_attributes = cpu_to_be32(TPM2_OA_NULL_KEY),
+			.parameters = {
+				.symmetric = {
+					.algorithm = cpu_to_be16(TPM_ALG_AES),
+					.key_bits = cpu_to_be16(AES_KEY_BITS),
+					.mode = cpu_to_be16(TPM_ALG_CFB),
+				},
+				.scheme = cpu_to_be16(TPM_ALG_NULL),
+				.curve_id = cpu_to_be16(TPM2_ECC_NIST_P256),
+				.kdf = cpu_to_be16(TPM_ALG_NULL),
+			},
+		},
+	};
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	int rc;
 
-	template = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!template)
-		return -ENOMEM;
+	static_assert(sizeof(body) == 40);
 
 	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_CREATE_PRIMARY);
-	tpm_buf_init_sized(template);
-
-	/*
-	 * create the template.  Note: in order for userspace to
-	 * verify the security of the system, it will have to create
-	 * and certify this NULL primary, meaning all the template
-	 * parameters will have to be identical, so conform exactly to
-	 * the TCG TPM v2.0 Provisioning Guidance for the SRK ECC
-	 * key H template (H has zero size unique points)
-	 */
-
-	/* key type */
-	tpm_buf_append_u16(template, TPM_ALG_ECC);
-
-	/* name algorithm */
-	tpm_buf_append_u16(template, TPM_ALG_SHA256);
-
-	/* object properties */
-	tpm_buf_append_u32(template, TPM2_OA_NULL_KEY);
-
-	/* sauth policy (empty) */
-	tpm_buf_append_u16(template, 0);
-
-	/* BEGIN parameters: key specific; for ECC*/
-
-	/* symmetric algorithm */
-	tpm_buf_append_u16(template, TPM_ALG_AES);
-
-	/* bits for symmetric algorithm */
-	tpm_buf_append_u16(template, AES_KEY_BITS);
-
-	/* algorithm mode (must be CFB) */
-	tpm_buf_append_u16(template, TPM_ALG_CFB);
-
-	/* scheme (NULL means any scheme) */
-	tpm_buf_append_u16(template, TPM_ALG_NULL);
-
-	/* ECC Curve ID */
-	tpm_buf_append_u16(template, TPM2_ECC_NIST_P256);
-
-	/* KDF Scheme */
-	tpm_buf_append_u16(template, TPM_ALG_NULL);
-
-	/* unique: key specific; for ECC it is two zero size points */
-	tpm_buf_append_u16(template, 0);
-	tpm_buf_append_u16(template, 0);
-
-	/* END parameters */
-
-	/* primary handle */
 	tpm_buf_append_u32(buf, hierarchy);
 	tpm_buf_append_empty_auth(buf, TPM2_RS_PW);
-
-	/* sensitive create size is 4 for two empty buffers */
-	tpm_buf_append_u16(buf, 4);
-
-	/* sensitive create auth data (empty) */
-	tpm_buf_append_u16(buf, 0);
-
-	/* sensitive create sensitive data (empty) */
-	tpm_buf_append_u16(buf, 0);
-
-	/* the public template */
-	tpm_buf_append(buf, template->data, template->length);
-
-	/* outside info (empty) */
-	tpm_buf_append_u16(buf, 0);
-
-	/* creation PCR (none) */
-	tpm_buf_append_u32(buf, 0);
+	tpm_buf_append(buf, &body, sizeof(body));
 
 	rc = tpm_transmit_cmd(chip, 0, "TPM2_CreatePrimary");
+	if (rc)
+		return rc;
 
-	if (rc == TPM2_RC_SUCCESS)
-		rc = tpm2_parse_create_primary(chip, buf, handle, hierarchy,
-					       name);
-
-	return rc;
+	return tpm2_parse_create_primary(chip, buf, handle, hierarchy, name);
 }
 
 static int tpm2_create_null_primary(struct tpm_chip *chip)
-- 
2.47.3


