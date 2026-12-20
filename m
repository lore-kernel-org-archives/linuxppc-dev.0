Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95180606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 01:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gthqruA1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsNdf5W47z3cZ2;
	Sun, 20 Dec 2026 12:11:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797729110;
	cv=none; b=oAvYWaWwLPntgx9o1pNaEvVNX15PwIEtBiBbW/OTZnJGm/cWFMiuYjnEAP31Ax7+JtcyoUkf5iLTdO+P3LTpgYnxrfnX+o4xLXJo1pWVYSlUhLjVtDOrNdFJXzimCUi3r+vimd/R+9lxDBKRD3kNMHKx+HMh/QDTLuEmXTy4vsr2pMmba9mhrNQup7+VPG2FG5vtcSYMiKf/KdD6snhvmRLIZXjBjvWrB50z0ReVaAa8WRUBjJGUBiS2cYqBAapP7LEdxHV4JqYcqygx0ydBNnTTlFqg7clpfhJAJwN3/8ch2poM58rE1RxHsjgZLCuh5Bt7/56rv/7AoYx2nE17ag==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797729110; c=relaxed/relaxed;
	bh=y9nlBJEdJfBCI0tL42HZZtMZCEgJhNQFcYlnrS76mgk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=enj1HH9dqYz1h2zoWgP3j9cZn6xrV0z4FrHSLbfKHlT0B9fmFrFVm/zHok8S/UIzje/+H722f184DzQdFbLLXXpBzrJiZjueg84BQgNB4ygy6hKj+Ij98Ihzt2NUvxSrzOLHxmmXur+OPgskV1TIPlNtAjRj7+07Shf/eCVcQ5iRdZFQhJPwoQx+rrYhN5t+ZZNCs5CxqUylQqaWA5mBwf580beB0AhMD7dnTBYUYQz11KCy4VplBmdTdxxJmk4RYoiBjCulm7I1OA93SRdBC78PhBWqDKi1gBqj9qM6nqOpUS6sObW/9TkcWHLtfkOYBhCn1GD3Yp7mBiqdwM9xnQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gthqruA1; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gthqruA1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsNdd51BDz3cVg
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 12:11:49 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 2FB7C40419;
	Sun, 20 Dec 2026 01:11:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 823C01F000DE;
	Sun, 20 Dec 2026 01:11:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729108;
	bh=y9nlBJEdJfBCI0tL42HZZtMZCEgJhNQFcYlnrS76mgk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gthqruA1Ly044/I9DtdVE4NnsugG5ainke+pOYbpE3ONFS7Es7cbkzyAaLPvMKqBQ
	 6Avu8SpR2Nd3FWizl4HHt5zXYOzGEQIom34CXvPrHERDGnddGxrBQUNx9QOH8yb+kn
	 rQHEK7JMkDOpbInROhBW3mOAde+Oj3ZqbzbIFvGrAVT87jsWlaUIu34AB28OnOVPnn
	 FcZ1SlP9P8GVakVnB465hRzsqLPeLKY7y4gM5f9V4KGtKjda+8ZAUmljaAzuWSQwBh
	 mFOdjHIfvMT7SSjVGcbe95CqK3JpGC9fgpZdBi4KfP8/2nQeFHzsyyCRDqpT8uE6sb
	 ZN9HP7Acrdz/g==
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
Subject: [PATCH 16/25] tpm2-sessions: Drop TPM2_NAME_SIZE
Date: Sun, 20 Dec 2026 03:10:27 +0200
Message-ID: <20261220011037.1461168-17-jarkko@kernel.org>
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
index a40e18b3baf5..19a589b02da5 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -434,17 +434,9 @@ struct tpm2_context {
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


