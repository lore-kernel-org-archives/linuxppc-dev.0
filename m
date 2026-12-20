Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19978606A332
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 02:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCDcRTrq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsQZP0Z9wz3cZk;
	Sun, 20 Dec 2026 13:39:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797734349;
	cv=none; b=V7kSYF6y396QHy9PNPnpKqO/c2uukt7fn4EsfazyOLz+O47RC++K6n1PrW+dqd4NoFKSwpcGYcAhzBfvM7Clz61/DkBl/qJ2CV2hcsbwciv/XJ3pyWuM2DmGjvCQBniLlFJZOOKmzRXmB9MORyTK2skkMmLMxAtMU9s+++oqbsF51A3tiYllg7Xk9eEXR5qTaWk1yE6H5O3t526/fCGTMhw3HcH7c0GHxm6HECta8lBUSeOEXf9YvA59uge3+EsXSlJqJd8beICYoTKoXFL4/fuc0RZlfAYIzF0BdyGe4irjF8vmqCCs2EJOtDX/CX3m4aDGrdpU6DaXEKEusIYtmw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797734349; c=relaxed/relaxed;
	bh=MgQgqOBJO7V3EaZjWfeieLwbJb+1/0VxOLO0aTWPoKs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=BAYq19plfjo7fRVo9Wzw3I3CwfKk6zSQcGu+QtCarIGrO9nvfcPmFovKdYUwwLwEZtgj7A2DtfTDQJcjtmxEkHpT3F2+smIw91inMLTT9CFABLSy/SVVpKnlUcJZ1kC0hntv2L5yJbX21Flv+hqCN/BRZpmRjAJpoZ6oSXNf70OdBDPJFMgP+sGNDql/AjVpDT8Nm1n+hEx1ehIbISBhnEyACOm7Q7mDa4ulySHeqNRSKTFuVdDTiRdyOyD9a1nuq/qgDtSqpbXc0S3z6eOBd4YCXrvjpgpAwoHfeAigoXO50BhtMm0oh4bsNEKPRIBpJXwvpkl6NOUemEXzZk/88A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCDcRTrq; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCDcRTrq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsQZN2nd0z3cds
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 13:39:08 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id BCF754181C;
	Sun, 20 Dec 2026 02:39:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 13A611F000DB;
	Sun, 20 Dec 2026 02:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734346;
	bh=MgQgqOBJO7V3EaZjWfeieLwbJb+1/0VxOLO0aTWPoKs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SCDcRTrqvmlzGgge5uddcu9ALAd728KNwUGBosPcjgS9fGD7YvCviBj6/oQGhc5BY
	 wwOsKeNvxlhCwT8cBRjexTzFDnu1lfM4C2xd8CLYBPTwgPjO+E+J8mZHd8RJON2kE2
	 vjtdExxEbuuNkJF2UrWzaXmxdvEl0tsIqAxA7GRyuR8nIYxvzJOQqA9gZ6CJ0Zrvrk
	 ej9+02BHOeBfHPg64i5h1ZqCTQq1DvqKC7rL96y/mvTv9k/BobWo2sIaXHDCi+nvVh
	 WIMexb2fOJJpwxQwblnXK9NBwTVUVv8pWV0tVTpe70v1WqVNC1skjWq49/98QmXEY9
	 s12jmt3lLRymw==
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
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH v2 16/25] tpm2-sessions: Drop TPM2_NAME_SIZE
Date: Sun, 20 Dec 2026 04:37:39 +0200
Message-ID: <20261220023749.2382873-17-jarkko@kernel.org>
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

TPM2_NAME_SIZE conflates the size of the NULL primary's name with the
maximum size of an object name. Use TPM2_NULL_NAME_SIZE for the former and
TPM2_MAX_NAME_SIZE for the name buffers in struct tpm2_auth.

Reviewed-by: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-sysfs.c |  9 ++++-----
 include/linux/tpm.h          |  8 +-------
 include/linux/tpm_command.h  | 14 +++-----------
 3 files changed, 8 insertions(+), 23 deletions(-)

diff --git a/drivers/char/tpm/tpm-sysfs.c b/drivers/char/tpm/tpm-sysfs.c
index e6fbbe573d7b..1606f6d85ea3 100644
--- a/drivers/char/tpm/tpm-sysfs.c
+++ b/drivers/char/tpm/tpm-sysfs.c
@@ -305,12 +305,11 @@ static ssize_t null_name_show(struct device *dev, struct device_attribute *attr,
 			      char *buf)
 {
 	struct tpm_chip *chip = to_tpm_chip(dev);
-	int size = TPM2_NAME_SIZE;
+	char *end;
 
-	bin2hex(buf, chip->null_key_name, size);
-	size *= 2;
-	buf[size++] = '\n';
-	return size;
+	end = bin2hex(buf, chip->null_key_name, sizeof(chip->null_key_name));
+	*end++ = '\n';
+	return end - buf;
 }
 static DEVICE_ATTR_RO(null_name);
 #endif
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index fb60d7d6ed96..e309cd52c59b 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -94,12 +94,6 @@ struct tpm_chip_seqops {
 /* Fixed define for the curve we use which is NIST_P256 */
 #define EC_PT_SZ	32
 
-/*
- * fixed define for the size of a name.  This is actually HASHALG size
- * plus 2, so 32 for SHA256
- */
-#define TPM2_NAME_SIZE	34
-
 /*
  * The maximum size for an object context
  */
@@ -167,7 +161,7 @@ struct tpm_chip {
 	/* saved context for NULL seed */
 	u8 null_key_context[TPM2_MAX_CONTEXT_SIZE];
 	 /* name of NULL seed */
-	u8 null_key_name[TPM2_NAME_SIZE];
+	u8 null_key_name[TPM2_NULL_NAME_SIZE];
 	u8 null_ec_key_x[EC_PT_SZ];
 	u8 null_ec_key_y[EC_PT_SZ];
 	struct tpm2_auth *auth;
diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index b52f03442418..01fcf591f9c7 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -435,17 +435,9 @@ struct tpm2_context {
  */
 #define TPM2_MAX_DIGEST_SIZE	SHA512_DIGEST_SIZE
 
-/*
- * A TPM name digest i.e., TPMT_HA, is a concatenation of TPM_ALG_ID of the
- * name algorithm and hash of TPMT_PUBLIC.
- */
-#define TPM2_MAX_NAME_SIZE	(TPM2_MAX_DIGEST_SIZE + 2)
-
-/*
- * Fixed define for the size of a name.  This is actually HASHALG size
- * plus 2, so 32 for SHA256
- */
-#define TPM2_NULL_NAME_SIZE	34
+/* An object Name contains the algorithm ID followed by the public area digest. */
+#define TPM2_MAX_NAME_SIZE	(sizeof(u16) + TPM2_MAX_DIGEST_SIZE)
+#define TPM2_NULL_NAME_SIZE	(sizeof(u16) + SHA256_DIGEST_SIZE)
 
 /*
  * The maximum number of PCR banks.
-- 
2.47.3


