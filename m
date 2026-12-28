Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E201606A335
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnOELOS4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrS26MV5z3bll;
	Tue, 29 Dec 2026 09:22:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496546;
	cv=none; b=jINCMtzVmpfl9LqdakFDI1sCVbf7X6ld90jYqZYFj6o/1eLc05GO7a+Xrg7eS5nwfyvVIQRHuEw4TmWbj6TQ27zjbqvHJH72gtubw4fTsDwLFSaBDQJKi8ZGgggrIpQlngwpGkmUpUiEaEOxUT+MO8gX6OUpyxmhxOue9SnE8pWMB6eIikMHEdc28UKFX00TQk4hcN9CXep86bNgSi/p9wYHP+YalowXOwGY9KXwkbogmOVHq1NA3FZM23wPWP8bXkko1/Rxcruvqkt/sUihqAO9GycyAnqo3ovAv9YNP1IJAYJONIisJrWtbdjr++tXELEV3GBrGEz/uXOAPExnqg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496546; c=relaxed/relaxed;
	bh=KnDdZzZujWQwWfiUv7oG4cHSqr8sSrElYHSzzqr3IbE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=FSI4sYxoAbMbsSL4J1yO1YN8BQagnFyAzv32ginaHxIs27clCWVo/ndR9COmMwMz0GJRM6hYCkWTrLmzbBdAl9i8hn22aB6fF7qYJwT5nAGuhC1rmLjeykX8+l1LdZZ0sHYgbmq2Rhv7CJkdfRs3dhJlmz2pfmyd5uPEa5JEoOWIQO1oynRFj7ydZoT1PHwNpM65FJ8bKQuF0JCvtkZ3GJ8mFiOWPh2JD8uhUEM4dtU5We4/lYHFOSbItJRyfJrV4GXMUCfahu+g4jv7XmKRH7J6Jtr763tjeAICTtS2ZYwUhA0JD5bzlGKq7bR/GnbB17QRD3OoCafB92MuZFPt/g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnOELOS4; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnOELOS4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrRv3DV0z30Tf
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:18 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9F01E60F0A;
	Mon, 28 Dec 2026 22:22:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18ECF1F000DA;
	Mon, 28 Dec 2026 22:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496536;
	bh=KnDdZzZujWQwWfiUv7oG4cHSqr8sSrElYHSzzqr3IbE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DnOELOS4H1voQZvbwXW+03UDZOzvhcUndsKY1p3uyj/9racJEZEv24TYhHKZyE/h9
	 QyhVOKbkPAizWvb2gihkX5/UDfsg28MZE5j2SyozCLGxdgy2AemZUckrN5elDee1+V
	 L6NTfM+4b+hVRheZ+0oYISQnYKZ6SfNGBKhcwuXTwmv47OPN8qBuDvU3+ZjcokZy93
	 vseLX4QHUrQ8LKTSd53NqCQrMHk9fYVdBw+OxChs2lyIfBvuyYsJlw2c/XrprF/6XH
	 96TnWgCE+omhvDKJD/8bGewt73AqkH3446czCyTwBvlPS4ySDCH7Olwj/fFnv9tBrs
	 5fbJtQ6J7sBGA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-s390@vger.kernel.org,
	=?UTF-8?q?Breno=20Leit=C3=A3o?= <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 06/40] lib/crypto: aes-ccm: Keep CBC-MAC accumulator unencrypted
Date: Mon, 28 Dec 2026 14:21:09 -0800
Message-ID: <20261228222145.1157409-7-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228222145.1157409-1-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Change the AES-CCM library to leave the CBC-MAC accumulator unencrypted
on block boundaries rather than encrypting it immediately.

This prepares for stitched implementations such as arm64's, which
process AES-CTR and CBC-MAC in parallel.  Because decryption cannot
encrypt the current CBC-MAC block until AES-CTR produces the plaintext,
the parallel loop instead encrypts the previous CBC-MAC block alongside
the current counter block.  This leaves the CBC-MAC block unencrypted on
block boundaries.

This change also slightly simplifies the generic code.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 include/crypto/aes-ccm.h | 11 ++++---
 lib/crypto/aes.c         | 66 +++++++++++++++++++++-------------------
 2 files changed, 41 insertions(+), 36 deletions(-)

diff --git a/include/crypto/aes-ccm.h b/include/crypto/aes-ccm.h
index c52982dd91d2c..cd33844a24898 100644
--- a/include/crypto/aes-ccm.h
+++ b/include/crypto/aes-ccm.h
@@ -38,9 +38,10 @@ struct aes_ccm_ctx {
 	 */
 	const struct aes_ccm_key *key;
 	/*
-	 * The current CBC-MAC chaining value.  When not on a block boundary,
-	 * the partial block has been XOR'ed into this.  The number of partial
-	 * bytes is 'partial_len'.
+	 * The current CBC-MAC chaining value.  When partial_len == 0, this
+	 * holds a full block awaiting encryption.  Otherwise, the previous
+	 * block has already been encrypted and the first 'partial_len' bytes of
+	 * the current block have been XOR'ed into the result.
 	 */
 	u8 mac[AES_BLOCK_SIZE] __aligned(__alignof__(__be64));
 	/* The current counter, a 128-bit big endian value */
@@ -55,8 +56,8 @@ struct aes_ccm_ctx {
 	u64 data_remaining;
 	/* Current partial block length, 0 <= partial_len < AES_BLOCK_SIZE */
 	u32 partial_len;
-	/* True if associated data padding has been done */
-	bool ad_padded;
+	/* True once en/decrypted data processing has started */
+	bool data_started;
 };
 
 /**
diff --git a/lib/crypto/aes.c b/lib/crypto/aes.c
index dc045a31c70de..82410ed593f0e 100644
--- a/lib/crypto/aes.c
+++ b/lib/crypto/aes.c
@@ -1895,7 +1895,7 @@ int aes_ccm_init(struct aes_ccm_ctx *ctx, u64 data_len, u64 ad_len,
 	ctx->key = key;
 	ctx->ad_remaining = ad_len;
 	ctx->data_remaining = data_len;
-	ctx->ad_padded = false;
+	ctx->data_started = false;
 
 	/*
 	 * Initialize the zero-th counter block to:
@@ -1916,19 +1916,18 @@ int aes_ccm_init(struct aes_ccm_ctx *ctx, u64 data_len, u64 ad_len,
 
 	/*
 	 * Generate S_0 by encrypting the counter (this is used to encrypt the
-	 * auth tag later), and encrypt the zero-th CBC-MAC block.
+	 * auth tag later).  Then increment the counter from 0 to 1.
 	 */
 	aes_encrypt(&key->aes, ctx->s0, ctx->ctr);
-	aes_encrypt(&key->aes, ctx->mac, ctx->mac);
-
-	/* Increment the counter from 0 to 1. */
 	ctx->ctr[15] = 1;
 
 	if (ad_len) {
 		/*
-		 * Update CBC-MAC with the associated data length, represented
-		 * using either 2, 6, or 10 bytes depending on the length.
+		 * Encrypt the zero-th CBC-MAC block.  Then update CBC-MAC with
+		 * the associated data length, represented using either 2, 6, or
+		 * 10 bytes depending on the length.
 		 */
+		aes_encrypt(&key->aes, ctx->mac, ctx->mac);
 		if (likely(ad_len < 0xff00)) {
 			*(__be16 *)&ctx->mac[0] ^= cpu_to_be16(ad_len);
 			ctx->partial_len = 2;
@@ -1948,6 +1947,7 @@ int aes_ccm_init(struct aes_ccm_ctx *ctx, u64 data_len, u64 ad_len,
 			ctx->partial_len = 10;
 		}
 	} else {
+		/* Leave the zero-th CBC-MAC block unencrypted in ctx->mac. */
 		ctx->partial_len = 0;
 	}
 	return 0;
@@ -1957,10 +1957,12 @@ EXPORT_SYMBOL_GPL(aes_ccm_init);
 void aes_ccm_auth_update(struct aes_ccm_ctx *ctx, const u8 *ad, size_t len)
 {
 	size_t partial_len = ctx->partial_len;
-	bool enc_before = false;
 	size_t nblocks;
 
-	WARN_ON_ONCE(ctx->ad_padded);
+	WARN_ON_ONCE(ctx->data_started);
+
+	if (unlikely(len == 0))
+		return;
 
 	/*
 	 * We could warn on len > ad_remaining here, but underflow will be
@@ -1976,21 +1978,20 @@ void aes_ccm_auth_update(struct aes_ccm_ctx *ctx, const u8 *ad, size_t len)
 		ad += n;
 		len -= n;
 		partial_len += n;
-		if (partial_len < AES_BLOCK_SIZE) {
-			ctx->partial_len = partial_len;
+		if (len == 0) {
+			ctx->partial_len = partial_len % AES_BLOCK_SIZE;
 			return;
 		}
-		enc_before = true;
 	}
 
 	nblocks = len / AES_BLOCK_SIZE;
 	len %= AES_BLOCK_SIZE;
 	if (nblocks == 0) {
-		if (enc_before)
-			aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
+		aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
 	} else {
 		aes_cbcmac_blocks(ctx->mac, &ctx->key->aes, ad, nblocks,
-				  enc_before, /* enc_after= */ true);
+				  /* enc_before= */ true,
+				  /* enc_after= */ len != 0);
 		ad += nblocks * AES_BLOCK_SIZE;
 	}
 	crypto_xor(ctx->mac, ad, len);
@@ -2017,10 +2018,14 @@ static __always_inline void aes_ccm_crypt_update(struct aes_ccm_ctx *ctx,
 	 */
 	ctx->data_remaining -= len;
 
-	if (!ctx->ad_padded) {
-		ctx->ad_padded = true;
-		if (partial_len)
-			aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
+	if (!ctx->data_started) {
+		/*
+		 * On the first data update, finish the associated data phase by
+		 * treating ctx->mac as a full block awaiting encryption.  If
+		 * the last associated data block was partial, this implicitly
+		 * zero-pads it.  Ignore any leftover partial_len.
+		 */
+		ctx->data_started = true;
 	} else if (partial_len) {
 		/*
 		 * The previous call ended on a non-block-aligned data_len, so
@@ -2040,7 +2045,6 @@ static __always_inline void aes_ccm_crypt_update(struct aes_ccm_ctx *ctx,
 			ctx->partial_len = partial_len;
 			return;
 		}
-		aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
 	}
 
 	if (len >= AES_BLOCK_SIZE) {
@@ -2048,13 +2052,13 @@ static __always_inline void aes_ccm_crypt_update(struct aes_ccm_ctx *ctx,
 		nblocks = len / AES_BLOCK_SIZE;
 		if (enc)
 			aes_cbcmac_blocks(ctx->mac, &ctx->key->aes, src,
-					  nblocks, /* enc_before= */ false,
-					  /* enc_after= */ true);
+					  nblocks, /* enc_before= */ true,
+					  /* enc_after= */ false);
 		aes_ctr(dst, src, n, ctx->ctr, &ctx->key->aes);
 		if (!enc)
 			aes_cbcmac_blocks(ctx->mac, &ctx->key->aes, dst,
-					  nblocks, /* enc_before= */ false,
-					  /* enc_after= */ true);
+					  nblocks, /* enc_before= */ true,
+					  /* enc_after= */ false);
 		dst += n;
 		src += n;
 		len -= n;
@@ -2062,10 +2066,12 @@ static __always_inline void aes_ccm_crypt_update(struct aes_ccm_ctx *ctx,
 
 	if (len) {
 		/*
-		 * Ending on a non-block aligned data_len.  Generate the next
-		 * keystream block, use the needed portion of it, and leave it
-		 * cached in ctx->keystream in case this isn't the final call.
+		 * Ending on a non-block-aligned data_len.  Encrypt the pending
+		 * block in ctx->mac.  Then generate the next keystream block,
+		 * use the needed portion of it, and leave it cached in
+		 * ctx->keystream in case this isn't the final call.
 		 */
+		aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
 		aes_encrypt(&ctx->key->aes, ctx->keystream, ctx->ctr);
 		inc_be128_ctr(ctx->ctr);
 		if (enc)
@@ -2095,8 +2101,7 @@ void aes_ccm_encrypt_final(struct aes_ccm_ctx *ctx, u8 *authtag)
 {
 	WARN_ON_ONCE(ctx->ad_remaining != 0);
 	WARN_ON_ONCE(ctx->data_remaining != 0);
-	if (ctx->partial_len)
-		aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
+	aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
 	crypto_xor_cpy(authtag, ctx->mac, ctx->s0, ctx->key->authtag_len);
 	aes_ccm_zeroize_ctx(ctx);
 }
@@ -2112,8 +2117,7 @@ int aes_ccm_decrypt_final(struct aes_ccm_ctx *ctx, const u8 *authtag)
 		goto out;
 	}
 
-	if (ctx->partial_len)
-		aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
+	aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
 	crypto_xor(ctx->mac, ctx->s0, ctx->key->authtag_len);
 	err = crypto_memneq(ctx->mac, authtag, ctx->key->authtag_len) ?
 		      -EBADMSG :
-- 
2.98.0


