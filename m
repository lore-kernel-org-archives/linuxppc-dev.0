Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80F0606A334
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 07:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CY9xuQoY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt9BV3N7Pz3bTf;
	Mon, 21 Dec 2026 18:39:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797838770;
	cv=none; b=XQe/mcxxBp8ja6Bhb27pjh98ztqFX+7BPdSqojMJ4Vnpoq99jqTmQ5A4Y6Sdw/zXLFk4yleuOcFiHupbArR5usxw/7ifISpMsLF7514bw3qR+C1ZHgccXqfGhRmvdVs1htSIvqS5H4tl07o9MHeQuWJlNwvMONOVFy6RelJqYAr+ZYA1yZHg4Im2A9Nm8BrbAPCI/Kcz2yLY8NJ7TyBHNIrtaOPYQsFzpNjaN6Pe8gxAjBap41wyLY2cGh93h3vwqrfFxnans5KzRqEw6N/7L51FvPnyniuUNslTrYbX9Sx9oyCrwbVnVyaqFlOPOn62UB15ls6InpV78lKptppD9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797838770; c=relaxed/relaxed;
	bh=yJZc7MSx+Gsv6nBkP0dmgdw7NCyu5WtQeF8ACHm2QC0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=oP49uB6JLA91Eymp73b3roEHcatim94J5PJ0C5tnmJQSEPeLyEpEt3Eu8JD+RqZ8mJA5TNZO/8AAZJsITlr9f6Yjbl9SuFWR4K631IiiIyZ6gAsz0xb09joE0/Je6lFXkFBCoyuMjEkn28e13fzf8v8H6BQcP9jldLm6Z3AotK873QIn0oMsPuLpQOrMLdD9X8GlcacPiLeAk3fKk2gqCDG88xJXLSQBNWDpwhfvscyuXsAg8BCIYfaU6aUWWVDVzmiqWAfNaos2y1iFTi3dSfK5pHRHbJg0PXqQUQPM2QxX4Z1hiZMQFZQyvAxSea8tnwvMqshGQnjwielS+lnoNQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CY9xuQoY; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CY9xuQoY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt9BT5jxXz30Wh
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 18:39:29 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 4D30644D78;
	Mon, 21 Dec 2026 07:39:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9A1ED1F000DA;
	Mon, 21 Dec 2026 07:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838768;
	bh=yJZc7MSx+Gsv6nBkP0dmgdw7NCyu5WtQeF8ACHm2QC0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CY9xuQoYhW8/TAitvOx/jQvK/GQRcTKSYBaV3DkR85JMaX3DnpoUac5SUbFEeT4Eh
	 4m3l+Hb/Gi1LxbaXOciSgjTg8Zg/taTTN7fHiLUBwSzSf0FnoW//S/6ZmJ3wcB4/+B
	 veIYpFyJnp2aZ6B4A01L6pFcgiKZ1E3HkHVNo4QLJjrU+Df9KyNvwcNXSQ4TgYrvNA
	 DUlCEMvujQXgCoPJn3OIjP9+udyVqUakwiWylWMtp3u/5NdK8swIiteXOenNJH419b
	 ieefXwgV3GQzKOzNRBdxF7ZarGs6oQbY21grysiPo0U80v/B78qIgWnAbVPzujQDcV
	 d80uuolORe0tA==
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
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v4 11/17] tpm: Use a static parameter body in tpm2_create_primary()
Date: Mon, 21 Dec 2026 09:38:34 +0200
Message-ID: <20261221073841.3407880-12-jarkko@kernel.org>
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


