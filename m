Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEC2606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CU9wb95O
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSC2m3fz3c0H;
	Tue, 29 Dec 2026 09:22:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496555;
	cv=none; b=jUguz+K3oafL6/+SvgAzKp1O+FrDCAF5rbeaM9O13CWksr+WEra/8vNvt3E9Z7Ad1hggv/GRVxh1s73uSu8CDBXyhR18fIryRA4ZW1byZMoz1nwTQhdCENT0lSrQFkmelTxaf5pgVH/snwhWKTu7IotbXDx7SeAIMPRvkvww5AD8AFteIwditFt8os+o5/XByzNBbDjkWw2Y31T5jfCanMem2RLzdcq6z/9ms2osVtjcRSukRKBzJ4zKr3d1MjOVS9FPpVZ2kndX997WetSfXCEIbHa1pFE1L3J7j8GbhXo6JKiZA71++L8lB8SWUryw0laqEAaqhbKvC7cxoDGBhw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496555; c=relaxed/relaxed;
	bh=DSyltaEWIV9abHmTYzfoNu2l9PEu4y0mNZnI8XwruDs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=JG6KZ60qZX72qJfGKwrZ+WfBBVG1lfXKPWJmPDjhQKPfZcp7/OjETz2SNfTI1F7QKI2XlJJKclyzHibM4qPRml00S1CdCD1gpm4v6BNS7GLYhx2BAw+7GbfB9BfpZPxAXTxw8r4FqWTuxZVVMEwhHh/zMhxkrH5zzoV2mOiRZvurVghK8+pKPvpL28IFVzspuUvwIhxSn/Q5oCsansC3ZIhdEF3jQkkANfz8VU5J0OHx30CTg/IOHnmXGYU89/bDKsflo8TAYDnW7JYXNk9njKUj9xJM3xImvXqMXPyKQf1Z5usuHWYR61ZvhaWpEVRmFDSHJDM2U0eHa03UtbWp/Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CU9wb95O; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CU9wb95O;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrRv07Ywz30FP
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:18 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3D68561141;
	Mon, 28 Dec 2026 22:22:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87E261F000D9;
	Mon, 28 Dec 2026 22:22:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496535;
	bh=DSyltaEWIV9abHmTYzfoNu2l9PEu4y0mNZnI8XwruDs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CU9wb95ODd3JjEbdJhiPbSa+sgbYMbGQZmNXiIiJWIgg2CT3dYmkvRx2dc1ypDbv3
	 Gq9w4VPacjK/d1QWlcGwmd4vJa/Oy/5mLpbqFUz0vdSVA1C6nDg6YNTLXJ1yYWpkQb
	 rur+WUsfK1qBFKCvQvdbS8zgxNDaHr3jUMZEjb7QpInHq+i3+NoA2Ga+rKy7FWXscN
	 CxWkSZZ0mpCgyTAieDvcjIUzm8SC1cioYN7zkT1DNtG3DwLPrT1cANnrBXV78feEFI
	 Cih+ILOkdkHfnvy8b/fALfErA0gXV9Tl6Iy6p6quchsgl3r/mlveTzDYDmdPANEkjp
	 CgLNOunkQjImQ==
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
Subject: [PATCH 05/40] lib/crypto: aes-xts: Pass flags to indicate whether more chunks follow
Date: Mon, 28 Dec 2026 14:21:08 -0800
Message-ID: <20261228222145.1157409-6-ebiggers@kernel.org>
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

Currently, the AES-XTS library functions always update 'tweak' to the
next tweak whenever a whole number of blocks is en/decrypted, since a
continuation operation may follow.  That works fine for implementations
where 'tweak' is advanced in software as part of the computation anyway.

However, that won't work well with s390's MSA10 full AES-XTS
instructions, which don't return the updated tweak to software and which
arch/s390/crypto/aes_s390.c currently uses when possible.  POWER8+ VSX
AES-XTS similarly skips writing back the next tweak when possible.

To make it possible to maintain parity with these optimizations, update
the AES-XTS functions to replace 'bool cont' with 'unsigned int flags',
with allowed flags AES_XTS_CONT and AES_XTS_MORE.

Then:
- Update crypto/aes.c to set AES_XTS_MORE only when more chunks remain.
- Update the KUnit tests to cover all valid flag combinations and verify
  the updated tweak only when AES_XTS_MORE is set.
- Update the fallback (and SPARC) implementations to return the next
  tweak only when AES_XTS_MORE is set.  This is helpful because it makes
  it less likely that callers with missing AES_XTS_MORE go unnoticed.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/aes.c                              |  24 +-
 include/crypto/aes-xts.h                  |  56 +-
 lib/crypto/aes.c                          |  64 ++-
 lib/crypto/riscv/aes.h                    |  21 +-
 lib/crypto/sparc/aes.h                    |  24 +-
 lib/crypto/tests/aes_cbc_cts_kunit.c      |   5 +-
 lib/crypto/tests/aes_cbc_kunit.c          |   4 +-
 lib/crypto/tests/aes_ctr_kunit.c          |   4 +-
 lib/crypto/tests/aes_ecb_kunit.c          |   4 +-
 lib/crypto/tests/aes_xctr_kunit.c         |   2 +-
 lib/crypto/tests/aes_xts_kunit.c          |   2 +
 lib/crypto/tests/skcipher-test-template.h | 609 ++++++++++++++--------
 lib/crypto/x86/aes.h                      |  20 +-
 13 files changed, 539 insertions(+), 300 deletions(-)

diff --git a/crypto/aes.c b/crypto/aes.c
index 71f4bf9f31c79..9eba49de873c2 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -542,13 +542,16 @@ static __maybe_unused int crypto_aes_xts_setkey(struct crypto_skcipher *tfm,
 static void aes_xts_crypt_wrapper(u8 *dst, const u8 *src, size_t len,
 				  u8 iv[AES_BLOCK_SIZE],
 				  const struct aes_xts_key *key, bool enc,
-				  bool *cont)
+				  unsigned int *bytes_left, unsigned int *flags)
 {
+	*bytes_left -= len;
+	if (*bytes_left == 0)
+		*flags &= ~AES_XTS_MORE;
 	if (enc)
-		aes_xts_encrypt(dst, src, len, iv, key, *cont);
+		aes_xts_encrypt(dst, src, len, iv, key, *flags);
 	else
-		aes_xts_decrypt(dst, src, len, iv, key, *cont);
-	*cont = true;
+		aes_xts_decrypt(dst, src, len, iv, key, *flags);
+	*flags |= AES_XTS_CONT;
 }
 
 /*
@@ -562,9 +565,10 @@ static noinline int crypto_aes_xts_crypt_nonlinear(struct skcipher_request *req,
 	const struct aes_xts_key *key =
 		crypto_skcipher_ctx(crypto_skcipher_reqtfm(req));
 	u8 tmp[2 * AES_BLOCK_SIZE] __aligned(__alignof__(long));
-	unsigned int main_len = req->cryptlen;
+	unsigned int bytes_left = req->cryptlen;
+	unsigned int main_len = bytes_left;
 	unsigned int tail_len = main_len % AES_BLOCK_SIZE;
-	bool cont = false;
+	unsigned int flags = AES_XTS_MORE;
 
 	if (unlikely(tail_len)) {
 		/*
@@ -576,12 +580,12 @@ static noinline int crypto_aes_xts_crypt_nonlinear(struct skcipher_request *req,
 	}
 
 	AES_CRYPT_SG(aes_xts_crypt_wrapper, req->dst, req->src, main_len, 0,
-		     req->iv, key, enc, &cont);
+		     req->iv, key, enc, &bytes_left, &flags);
 
 	if (unlikely(tail_len)) {
 		memcpy_from_sglist(tmp, req->src, main_len, tail_len);
 		aes_xts_crypt_wrapper(tmp, tmp, tail_len, req->iv, key, enc,
-				      &cont);
+				      &bytes_left, &flags);
 		memcpy_to_sglist(req->dst, main_len, tmp, tail_len);
 		memzero_explicit(tmp, sizeof(tmp));
 	}
@@ -598,7 +602,7 @@ static __maybe_unused int crypto_aes_xts_encrypt(struct skcipher_request *req)
 	if (likely(skcipher_request_is_linear_lowmem(req))) {
 		/* Fast path */
 		aes_xts_encrypt(sg_virt(req->dst), sg_virt(req->src),
-				req->cryptlen, req->iv, key, /* cont= */ false);
+				req->cryptlen, req->iv, key, /* flags= */ 0);
 		sg_flush_dcache(req->dst, 0, req->cryptlen);
 		return 0;
 	}
@@ -615,7 +619,7 @@ static __maybe_unused int crypto_aes_xts_decrypt(struct skcipher_request *req)
 	if (likely(skcipher_request_is_linear_lowmem(req))) {
 		/* Fast path */
 		aes_xts_decrypt(sg_virt(req->dst), sg_virt(req->src),
-				req->cryptlen, req->iv, key, /* cont= */ false);
+				req->cryptlen, req->iv, key, /* flags= */ 0);
 		sg_flush_dcache(req->dst, 0, req->cryptlen);
 		return 0;
 	}
diff --git a/include/crypto/aes-xts.h b/include/crypto/aes-xts.h
index 3a52e1cf40b57..49806bc97d4df 100644
--- a/include/crypto/aes-xts.h
+++ b/include/crypto/aes-xts.h
@@ -9,6 +9,7 @@
 
 #include <crypto/aes.h>
 #include <crypto/xts.h>
+#include <linux/bits.h>
 
 /**
  * struct aes_xts_key - A key prepared for AES-XTS encryption and decryption
@@ -52,52 +53,59 @@ static inline void aes_xts_zeroize_key(struct aes_xts_key *key)
 int __must_check aes_xts_preparekey(struct aes_xts_key *key, const u8 *in_key,
 				    size_t key_len, int flags);
 
+/* Flags for aes_xts_encrypt() and aes_xts_decrypt() */
+#define AES_XTS_CONT BIT(0) /* continue a message (skip tweak encryption) */
+#define AES_XTS_MORE BIT(1) /* more chunks might follow (must update tweak) */
+
 /**
  * aes_xts_encrypt() - Encrypt data using AES-XTS
  * @dst: The destination buffer.  Can be in-place or out-of-place.  For other
  *	 overlaps the behavior is unspecified.
  * @src: The source data
- * @len: Number of bytes to encrypt.  On non-final calls it must be a nonzero
- *	 multiple of AES_BLOCK_SIZE.  On the final call it can be any value >=
- *	 AES_BLOCK_SIZE, i.e. ciphertext stealing is supported.
- * @tweak: The tweak.  It is updated with the next value, unless @len isn't a
- *	   multiple of AES_BLOCK_SIZE in which case the value is unspecified.
+ * @len: Number of bytes to encrypt.  When AES_XTS_MORE is set in @flags, it
+ *	 must be a nonzero multiple of AES_BLOCK_SIZE.  Otherwise it can be any
+ *	 value >= AES_BLOCK_SIZE, i.e. ciphertext stealing is supported.
+ * @tweak: The tweak.  When AES_XTS_MORE is set in @flags, it is updated with
+ *	   the next value to pass to the next call.  Otherwise its value after
+ *	   this function returns is unspecified (may be modified).
  * @key: The key, already prepared using aes_xts_preparekey()
- * @cont: %false to begin encrypting a new message (do the tweak encryption);
- *	  %true to continue encrypting a message (skip tweak encryption)
+ * @flags: Bitwise OR of zero or more of AES_XTS_CONT (continue a message; skip
+ *	   tweak encryption) and AES_XTS_MORE (more chunks might follow; must
+ *	   update @tweak)
+ *
+ * This supports both one-shot and incremental encryption.  For one-shot
+ * encryption, pass @flags = 0.  For incremental encryption, include
+ * AES_XTS_CONT in @flags on all non-first chunks, include AES_XTS_MORE in
+ * @flags on all non-last chunks, and pass the updated @tweak from each call to
+ * the next.
  *
- * This supports both one-shot and incremental encryption.  On the first call,
- * pass @cont = %false.  On any later calls, pass @cont = %true and the updated
- * @tweak; all earlier @len must have been multiples of AES_BLOCK_SIZE.
+ * Omitting AES_XTS_MORE from the last chunk is required when its length isn't
+ * a multiple of AES_BLOCK_SIZE.  Otherwise omitting it is optional, though
+ * setting it unnecessarily may hurt performance in some implementations.
  *
  * Context: Any context.
  */
 void aes_xts_encrypt(u8 *dst, const u8 *src, size_t len,
 		     u8 tweak[at_least AES_BLOCK_SIZE],
-		     const struct aes_xts_key *key, bool cont);
+		     const struct aes_xts_key *key, unsigned int flags);
 
 /**
  * aes_xts_decrypt() - Decrypt data using AES-XTS
- * @dst: The destination buffer.  Can be in-place or out-of-place.  For other
- *	 overlaps the behavior is unspecified.
+ * @dst: The destination buffer
  * @src: The source data
- * @len: Number of bytes to decrypt.  On non-final calls it must be a nonzero
- *	 multiple of AES_BLOCK_SIZE.  On the final call it can be any value >=
- *	 AES_BLOCK_SIZE, i.e. ciphertext stealing is supported.
- * @tweak: The tweak.  It is updated with the next value, unless @len isn't a
- *	   multiple of AES_BLOCK_SIZE in which case the value is unspecified.
+ * @len: Number of bytes to decrypt
+ * @tweak: The tweak
  * @key: The key, already prepared using aes_xts_preparekey()
- * @cont: %false to begin decrypting a new message (do the tweak encryption);
- *	  %true to continue decrypting a message (skip tweak encryption)
+ * @flags: Bitwise OR of zero or more of AES_XTS_CONT and AES_XTS_MORE
  *
- * This supports both one-shot and incremental decryption.  On the first call,
- * pass @cont = %false.  On any later calls, pass @cont = %true and the updated
- * @tweak; all earlier @len must have been multiples of AES_BLOCK_SIZE.
+ * This is the decryption counterpart of aes_xts_encrypt().  See
+ * aes_xts_encrypt() for full documentation of the parameters, flags, and
+ * incremental usage.
  *
  * Context: Any context.
  */
 void aes_xts_decrypt(u8 *dst, const u8 *src, size_t len,
 		     u8 tweak[at_least AES_BLOCK_SIZE],
-		     const struct aes_xts_key *key, bool cont);
+		     const struct aes_xts_key *key, unsigned int flags);
 
 #endif /* _CRYPTO_AES_XTS_H */
diff --git a/lib/crypto/aes.c b/lib/crypto/aes.c
index 7b0486953b4df..dc045a31c70de 100644
--- a/lib/crypto/aes.c
+++ b/lib/crypto/aes.c
@@ -1236,8 +1236,15 @@ EXPORT_SYMBOL_GPL(aes_xts_preparekey);
  * Hooks for optimized AES-XTS implementations, overridable by the architecture.
  * They are called with len > 0 && len % AES_BLOCK_SIZE == 0.  In other words,
  * they aren't expected to handle ciphertext stealing or empty inputs.
+ *
  * Returning false causes the fallback implementation to be used instead.
  *
+ * If AES_XTS_CONT isn't set in flags, the hooks must encrypt tweak using
+ * key->tweak_key first.  If AES_XTS_MORE is set in flags, the hooks must
+ * update tweak to the next block's tweak on return; otherwise, when returning
+ * true, they may leave tweak unchanged or clobber it.  If returning false,
+ * they must leave tweak unmodified.
+ *
  * (Currently, all users of AES-XTS in the kernel seem to en/decrypt whole
  * numbers of blocks anyway, with len >= 512.  So there's no need to heavily
  * optimize ciphertext stealing for short messages.)
@@ -1245,7 +1252,8 @@ EXPORT_SYMBOL_GPL(aes_xts_preparekey);
 #ifndef aes_xts_encrypt_arch
 static bool aes_xts_encrypt_arch(u8 *dst, const u8 *src, size_t len,
 				 u8 tweak[AES_BLOCK_SIZE],
-				 const struct aes_xts_key *key, bool cont)
+				 const struct aes_xts_key *key,
+				 unsigned int flags)
 {
 	return false;
 }
@@ -1253,7 +1261,8 @@ static bool aes_xts_encrypt_arch(u8 *dst, const u8 *src, size_t len,
 #ifndef aes_xts_decrypt_arch
 static bool aes_xts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 				 u8 tweak[AES_BLOCK_SIZE],
-				 const struct aes_xts_key *key, bool cont)
+				 const struct aes_xts_key *key,
+				 unsigned int flags)
 {
 	return false;
 }
@@ -1261,11 +1270,11 @@ static bool aes_xts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 
 static noinline void aes_xts_crypt_nocts_blockbyblock(
 	u8 *dst, const u8 *src, size_t len, u8 tweak[AES_BLOCK_SIZE],
-	const struct aes_xts_key *key, bool cont, bool enc)
+	const struct aes_xts_key *key, unsigned int flags, bool enc)
 {
 	le128 t;
 
-	if (cont)
+	if (flags & AES_XTS_CONT)
 		memcpy(&t, tweak, sizeof(t));
 	else
 		aes_encrypt(&key->tweak_key, (u8 *)&t, tweak);
@@ -1281,7 +1290,8 @@ static noinline void aes_xts_crypt_nocts_blockbyblock(
 		src += AES_BLOCK_SIZE;
 		len -= AES_BLOCK_SIZE;
 	} while (len);
-	memcpy(tweak, &t, sizeof(t));
+	if (flags & AES_XTS_MORE)
+		memcpy(tweak, &t, sizeof(t));
 	memzero_explicit(&t, sizeof(t));
 }
 
@@ -1290,9 +1300,9 @@ static __always_inline void aes_xts_encrypt_nocts(u8 *dst, const u8 *src,
 						  size_t len,
 						  u8 tweak[AES_BLOCK_SIZE],
 						  const struct aes_xts_key *key,
-						  bool cont)
+						  unsigned int flags)
 {
-	if (likely(aes_xts_encrypt_arch(dst, src, len, tweak, key, cont)))
+	if (likely(aes_xts_encrypt_arch(dst, src, len, tweak, key, flags)))
 		return;
 
 	/*
@@ -1302,7 +1312,7 @@ static __always_inline void aes_xts_encrypt_nocts(u8 *dst, const u8 *src,
 	 * performance is important enough that it needs to be (and has been)
 	 * implemented directly by every non-obsolete arch anyway.
 	 */
-	aes_xts_crypt_nocts_blockbyblock(dst, src, len, tweak, key, cont,
+	aes_xts_crypt_nocts_blockbyblock(dst, src, len, tweak, key, flags,
 					 /* enc= */ true);
 }
 
@@ -1311,27 +1321,28 @@ static __always_inline void aes_xts_decrypt_nocts(u8 *dst, const u8 *src,
 						  size_t len,
 						  u8 tweak[AES_BLOCK_SIZE],
 						  const struct aes_xts_key *key,
-						  bool cont)
+						  unsigned int flags)
 {
-	if (likely(aes_xts_decrypt_arch(dst, src, len, tweak, key, cont)))
+	if (likely(aes_xts_decrypt_arch(dst, src, len, tweak, key, flags)))
 		return;
 
 	/* Just go block-by-block.  See comment in aes_xts_encrypt_nocts(). */
-	aes_xts_crypt_nocts_blockbyblock(dst, src, len, tweak, key, cont,
+	aes_xts_crypt_nocts_blockbyblock(dst, src, len, tweak, key, flags,
 					 /* enc= */ false);
 }
 
 static noinline void aes_xts_encrypt_cts(u8 *dst, const u8 *src, size_t len,
 					 u8 tweak[AES_BLOCK_SIZE],
 					 const struct aes_xts_key *key,
-					 bool cont)
+					 unsigned int flags)
 {
 	size_t partial_len = len % AES_BLOCK_SIZE; /* Length of partial block */
 	size_t nocts_len = round_down(len, AES_BLOCK_SIZE);
 	u8 tmp_block[AES_BLOCK_SIZE] __aligned(__alignof__(long));
 
-	/* Encrypt all full blocks. */
-	aes_xts_encrypt_nocts(dst, src, nocts_len, tweak, key, cont);
+	/* Encrypt all full blocks, requesting the next tweak for CTS. */
+	aes_xts_encrypt_nocts(dst, src, nocts_len, tweak, key,
+			      (flags & AES_XTS_CONT) | AES_XTS_MORE);
 	dst += nocts_len - AES_BLOCK_SIZE;
 	src += nocts_len - AES_BLOCK_SIZE;
 
@@ -1354,7 +1365,7 @@ static noinline void aes_xts_encrypt_cts(u8 *dst, const u8 *src, size_t len,
 static noinline void aes_xts_decrypt_cts(u8 *dst, const u8 *src, size_t len,
 					 u8 tweak[AES_BLOCK_SIZE],
 					 const struct aes_xts_key *key,
-					 bool cont)
+					 unsigned int flags)
 {
 	size_t partial_len = len % AES_BLOCK_SIZE; /* Length of partial block */
 	size_t nocts_len = round_down(len, AES_BLOCK_SIZE) - AES_BLOCK_SIZE;
@@ -1373,8 +1384,9 @@ static noinline void aes_xts_decrypt_cts(u8 *dst, const u8 *src, size_t len,
 	 * the fast path).  So handle that case specially as well.
 	 */
 	if (nocts_len)
-		aes_xts_decrypt_nocts(dst, src, nocts_len, tweak, key, cont);
-	else if (!cont)
+		aes_xts_decrypt_nocts(dst, src, nocts_len, tweak, key,
+				      (flags & AES_XTS_CONT) | AES_XTS_MORE);
+	else if (!(flags & AES_XTS_CONT))
 		aes_encrypt(&key->tweak_key, tweak, tweak);
 	dst += nocts_len;
 	src += nocts_len;
@@ -1404,33 +1416,35 @@ static noinline void aes_xts_decrypt_cts(u8 *dst, const u8 *src, size_t len,
 
 void aes_xts_encrypt(u8 *dst, const u8 *src, size_t len,
 		     u8 tweak[AES_BLOCK_SIZE], const struct aes_xts_key *key,
-		     bool cont)
+		     unsigned int flags)
 {
 	if (WARN_ON_ONCE(len < AES_BLOCK_SIZE))
 		return;
 
 	if (unlikely(len % AES_BLOCK_SIZE)) {
-		aes_xts_encrypt_cts(dst, src, len, tweak, key, cont);
+		WARN_ON_ONCE(flags & AES_XTS_MORE);
+		aes_xts_encrypt_cts(dst, src, len, tweak, key, flags);
 		return;
 	}
 
-	aes_xts_encrypt_nocts(dst, src, len, tweak, key, cont);
+	aes_xts_encrypt_nocts(dst, src, len, tweak, key, flags);
 }
 EXPORT_SYMBOL_GPL(aes_xts_encrypt);
 
 void aes_xts_decrypt(u8 *dst, const u8 *src, size_t len,
 		     u8 tweak[AES_BLOCK_SIZE], const struct aes_xts_key *key,
-		     bool cont)
+		     unsigned int flags)
 {
 	if (WARN_ON_ONCE(len < AES_BLOCK_SIZE))
 		return;
 
 	if (unlikely(len % AES_BLOCK_SIZE)) {
-		aes_xts_decrypt_cts(dst, src, len, tweak, key, cont);
+		WARN_ON_ONCE(flags & AES_XTS_MORE);
+		aes_xts_decrypt_cts(dst, src, len, tweak, key, flags);
 		return;
 	}
 
-	aes_xts_decrypt_nocts(dst, src, len, tweak, key, cont);
+	aes_xts_decrypt_nocts(dst, src, len, tweak, key, flags);
 }
 EXPORT_SYMBOL_GPL(aes_xts_decrypt);
 
@@ -1449,12 +1463,12 @@ static void __init aes_xts_fips_test(void)
 		panic("aes: XTS FIPS self-test failed (preparekey)\n");
 
 	memcpy(tweak, fips_test_iv, sizeof(tweak));
-	aes_xts_encrypt(data, fips_test_data, sizeof(data), tweak, key, false);
+	aes_xts_encrypt(data, fips_test_data, sizeof(data), tweak, key, 0);
 	if (memcmp(fips_test_aes_xts_ctext, data, sizeof(data)) != 0)
 		panic("aes: XTS FIPS self-test failed (wrong ciphertext)\n");
 
 	memcpy(tweak, fips_test_iv, sizeof(tweak));
-	aes_xts_decrypt(data, data, sizeof(data), tweak, key, false);
+	aes_xts_decrypt(data, data, sizeof(data), tweak, key, 0);
 	if (memcmp(fips_test_data, data, sizeof(data)) != 0)
 		panic("aes: XTS FIPS self-test failed (wrong plaintext)\n");
 }
diff --git a/lib/crypto/riscv/aes.h b/lib/crypto/riscv/aes.h
index 36e9218b507f9..de31570ff0258 100644
--- a/lib/crypto/riscv/aes.h
+++ b/lib/crypto/riscv/aes.h
@@ -240,15 +240,16 @@ void aes_xts_decrypt_zvkned_zvbb_zvkg(u8 *dst, const u8 *src, size_t len,
 				      const struct aes_key *key);
 
 /* len is always a positive multiple of AES_BLOCK_SIZE here. */
-static __always_inline bool
-aes_xts_crypt_riscv(u8 *dst, const u8 *src, size_t len,
-		    u8 tweak[AES_BLOCK_SIZE],
-		    const struct aes_xts_key *key, bool cont, bool enc)
+static __always_inline bool aes_xts_crypt_riscv(u8 *dst, const u8 *src,
+						size_t len,
+						u8 tweak[AES_BLOCK_SIZE],
+						const struct aes_xts_key *key,
+						unsigned int flags, bool enc)
 {
 	if (!static_branch_likely(&have_xts) || unlikely(!may_use_simd()))
 		return false;
 	kernel_vector_begin();
-	if (!cont)
+	if (!(flags & AES_XTS_CONT))
 		aes_encrypt_zvkned(&key->tweak_key, tweak, tweak);
 	if (enc)
 		aes_xts_encrypt_zvkned_zvbb_zvkg(dst, src, len, tweak,
@@ -263,17 +264,19 @@ aes_xts_crypt_riscv(u8 *dst, const u8 *src, size_t len,
 #define aes_xts_encrypt_arch aes_xts_encrypt_arch
 static bool aes_xts_encrypt_arch(u8 *dst, const u8 *src, size_t len,
 				 u8 tweak[AES_BLOCK_SIZE],
-				 const struct aes_xts_key *key, bool cont)
+				 const struct aes_xts_key *key,
+				 unsigned int flags)
 {
-	return aes_xts_crypt_riscv(dst, src, len, tweak, key, cont, true);
+	return aes_xts_crypt_riscv(dst, src, len, tweak, key, flags, true);
 }
 
 #define aes_xts_decrypt_arch aes_xts_decrypt_arch
 static bool aes_xts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 				 u8 tweak[AES_BLOCK_SIZE],
-				 const struct aes_xts_key *key, bool cont)
+				 const struct aes_xts_key *key,
+				 unsigned int flags)
 {
-	return aes_xts_crypt_riscv(dst, src, len, tweak, key, cont, false);
+	return aes_xts_crypt_riscv(dst, src, len, tweak, key, flags, false);
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_XTS */
 
diff --git a/lib/crypto/sparc/aes.h b/lib/crypto/sparc/aes.h
index 96251c22f4a31..7ffd38774c6ed 100644
--- a/lib/crypto/sparc/aes.h
+++ b/lib/crypto/sparc/aes.h
@@ -424,10 +424,11 @@ void aes_sparc64_xts_decrypt_256(const u64 *key_end, const u64 *input,
 				 u64 *output, size_t len, u64 tweak[2]);
 
 /* len is always a positive multiple of AES_BLOCK_SIZE here. */
-static __always_inline bool
-aes_xts_crypt_sparc64(u8 *dst, const u8 *src, size_t len,
-		      u8 tweak[AES_BLOCK_SIZE],
-		      const struct aes_xts_key *key, bool cont, bool enc)
+static __always_inline bool aes_xts_crypt_sparc64(u8 *dst, const u8 *src,
+						  size_t len,
+						  u8 tweak[AES_BLOCK_SIZE],
+						  const struct aes_xts_key *key,
+						  unsigned int flags, bool enc)
 {
 	const struct aes_key *k = &key->main_key;
 	const u64 *rk = k->k.sparc_rndkeys;
@@ -442,7 +443,7 @@ aes_xts_crypt_sparc64(u8 *dst, const u8 *src, size_t len,
 	    !IS_ALIGNED((uintptr_t)dst | (uintptr_t)src, 8))
 		return false;
 
-	if (cont)
+	if (flags & AES_XTS_CONT)
 		memcpy(t, tweak, sizeof(t));
 	else
 		aes_encrypt_arch(&key->tweak_key, (u8 *)t, tweak);
@@ -461,7 +462,8 @@ aes_xts_crypt_sparc64(u8 *dst, const u8 *src, size_t len,
 	}
 	fprs_write(0);
 
-	memcpy(tweak, t, sizeof(t));
+	if (flags & AES_XTS_MORE)
+		memcpy(tweak, t, sizeof(t));
 	memzero_explicit(t, sizeof(t));
 	return true;
 }
@@ -469,17 +471,19 @@ aes_xts_crypt_sparc64(u8 *dst, const u8 *src, size_t len,
 #define aes_xts_encrypt_arch aes_xts_encrypt_arch
 static bool aes_xts_encrypt_arch(u8 *dst, const u8 *src, size_t len,
 				 u8 tweak[AES_BLOCK_SIZE],
-				 const struct aes_xts_key *key, bool cont)
+				 const struct aes_xts_key *key,
+				 unsigned int flags)
 {
-	return aes_xts_crypt_sparc64(dst, src, len, tweak, key, cont, true);
+	return aes_xts_crypt_sparc64(dst, src, len, tweak, key, flags, true);
 }
 
 #define aes_xts_decrypt_arch aes_xts_decrypt_arch
 static bool aes_xts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 				 u8 tweak[AES_BLOCK_SIZE],
-				 const struct aes_xts_key *key, bool cont)
+				 const struct aes_xts_key *key,
+				 unsigned int flags)
 {
-	return aes_xts_crypt_sparc64(dst, src, len, tweak, key, cont, false);
+	return aes_xts_crypt_sparc64(dst, src, len, tweak, key, flags, false);
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_XTS */
 
diff --git a/lib/crypto/tests/aes_cbc_cts_kunit.c b/lib/crypto/tests/aes_cbc_cts_kunit.c
index 8e586c22f3b43..3db25e77e9e3e 100644
--- a/lib/crypto/tests/aes_cbc_cts_kunit.c
+++ b/lib/crypto/tests/aes_cbc_cts_kunit.c
@@ -9,13 +9,14 @@
 #include "test-utils.h"
 
 static void aes_cbc_cts_encrypt_test(u8 *dst, const u8 *src, size_t len, u8 *iv,
-				     aes_encrypt_arg key, bool cont)
+				     aes_encrypt_arg key, unsigned int flags)
 {
 	aes_cbc_cts_encrypt(dst, src, len, iv, key);
 }
 
 static void aes_cbc_cts_decrypt_test(u8 *dst, const u8 *src, size_t len, u8 *iv,
-				     const struct aes_key *key, bool cont)
+				     const struct aes_key *key,
+				     unsigned int flags)
 {
 	aes_cbc_cts_decrypt(dst, src, len, iv, key);
 }
diff --git a/lib/crypto/tests/aes_cbc_kunit.c b/lib/crypto/tests/aes_cbc_kunit.c
index 4eed43e58a0fd..f4f2fceedf6c9 100644
--- a/lib/crypto/tests/aes_cbc_kunit.c
+++ b/lib/crypto/tests/aes_cbc_kunit.c
@@ -10,13 +10,13 @@
 #include "test-utils.h"
 
 static void aes_cbc_encrypt_test(u8 *dst, const u8 *src, size_t len, u8 *iv,
-				 aes_encrypt_arg key, bool cont)
+				 aes_encrypt_arg key, unsigned int flags)
 {
 	aes_cbc_encrypt(dst, src, len, iv, key);
 }
 
 static void aes_cbc_decrypt_test(u8 *dst, const u8 *src, size_t len, u8 *iv,
-				 const struct aes_key *key, bool cont)
+				 const struct aes_key *key, unsigned int flags)
 {
 	aes_cbc_decrypt(dst, src, len, iv, key);
 }
diff --git a/lib/crypto/tests/aes_ctr_kunit.c b/lib/crypto/tests/aes_ctr_kunit.c
index 8e62621698f73..645d720538e14 100644
--- a/lib/crypto/tests/aes_ctr_kunit.c
+++ b/lib/crypto/tests/aes_ctr_kunit.c
@@ -10,7 +10,7 @@
 #include "test-utils.h"
 
 static void aes_ctr_test(u8 *dst, const u8 *src, size_t len, u8 *ctr,
-			 aes_encrypt_arg key, bool cont)
+			 aes_encrypt_arg key, unsigned int flags)
 {
 	aes_ctr(dst, src, len, ctr, key);
 }
@@ -167,7 +167,7 @@ static void test_aes_ctr_counter_overflow(struct kunit *test)
 
 		memcpy(ctr, orig_ctr, AES_BLOCK_SIZE);
 		num_parts = skcipher_crypt_incrementally(ct, pt, data_len, ctr,
-							 key, true);
+							 key, 0, true);
 		KUNIT_ASSERT_MEMEQ_MSG(
 			test, ref_ct, ct, data_len,
 			"Wrong ciphertext; data_len=%zu carry_bits=%d num_parts=%zu",
diff --git a/lib/crypto/tests/aes_ecb_kunit.c b/lib/crypto/tests/aes_ecb_kunit.c
index a9e1194267a0c..60af3cc1e1234 100644
--- a/lib/crypto/tests/aes_ecb_kunit.c
+++ b/lib/crypto/tests/aes_ecb_kunit.c
@@ -10,13 +10,13 @@
 #include "test-utils.h"
 
 static void aes_ecb_encrypt_test(u8 *dst, const u8 *src, size_t len, u8 *iv,
-				 aes_encrypt_arg key, bool cont)
+				 aes_encrypt_arg key, unsigned int flags)
 {
 	aes_ecb_encrypt(dst, src, len, key);
 }
 
 static void aes_ecb_decrypt_test(u8 *dst, const u8 *src, size_t len, u8 *iv,
-				 const struct aes_key *key, bool cont)
+				 const struct aes_key *key, unsigned int flags)
 {
 	aes_ecb_decrypt(dst, src, len, key);
 }
diff --git a/lib/crypto/tests/aes_xctr_kunit.c b/lib/crypto/tests/aes_xctr_kunit.c
index 20056d192d5ce..6b8572bd90b26 100644
--- a/lib/crypto/tests/aes_xctr_kunit.c
+++ b/lib/crypto/tests/aes_xctr_kunit.c
@@ -18,7 +18,7 @@
 #define AES_XCTR_STATE_SIZE (sizeof(__le64) + AES_BLOCK_SIZE)
 
 static void aes_xctr_test(u8 *dst, const u8 *src, size_t len, u8 *state,
-			  aes_encrypt_arg key, bool cont)
+			  aes_encrypt_arg key, unsigned int flags)
 {
 	u64 ctr = get_unaligned_le64(state);
 
diff --git a/lib/crypto/tests/aes_xts_kunit.c b/lib/crypto/tests/aes_xts_kunit.c
index 3c699950604ab..3783e6950611f 100644
--- a/lib/crypto/tests/aes_xts_kunit.c
+++ b/lib/crypto/tests/aes_xts_kunit.c
@@ -34,6 +34,8 @@ static const size_t aes_xts_valid_key_lens[] = { 2 * AES_KEYSIZE_128,
 #define SKCIPHER_PREPAREKEY aes_xts_preparekey_test
 #define SKCIPHER_ENCRYPT aes_xts_encrypt
 #define SKCIPHER_DECRYPT aes_xts_decrypt
+#define SKCIPHER_CONT AES_XTS_CONT
+#define SKCIPHER_MORE AES_XTS_MORE
 
 #define SKCIPHER_IS_KEY_LEN_ALLOWED aes_xts_is_key_len_allowed
 #define SKCIPHER_INCREMENTAL
diff --git a/lib/crypto/tests/skcipher-test-template.h b/lib/crypto/tests/skcipher-test-template.h
index e1ff8fdaef985..6931d9f3d5c11 100644
--- a/lib/crypto/tests/skcipher-test-template.h
+++ b/lib/crypto/tests/skcipher-test-template.h
@@ -41,10 +41,11 @@
  * - SKCIPHER_PREPAREKEY(key, raw_key, key_len): key preparation, returning 0 or
  *   -EINVAL.
  *
- * - SKCIPHER_ENCRYPT(dst, src, len, iv, key, cont) and
- *   SKCIPHER_DECRYPT(dst, src, len, iv, key, cont): en/decryption functions.
- *   'iv' is the IV state, which is updated in place.  'cont' is false on the
- *   first call for a message and true on any subsequent calls.
+ * - SKCIPHER_ENCRYPT(dst, src, len, iv, key, flags) and
+ *   SKCIPHER_DECRYPT(dst, src, len, iv, key, flags): en/decryption functions.
+ *   'iv' is the IV state, which is updated in place (when defined).  'flags'
+ *   is a bitwise OR of zero or more of SKCIPHER_CONT (set on non-first calls
+ *   for a message) and SKCIPHER_MORE (set when more calls might follow).
  *
  * Optionally, test suites may #define the following:
  *
@@ -60,10 +61,12 @@
  * - SKCIPHER_INCREMENTAL: if defined, en/decryption may be split across
  *   multiple calls.  The length of each non-final call must be a multiple of
  *   SKCIPHER_NONFINAL_DATA_LEN_ALIGN and at least SKCIPHER_MIN_DATA_LEN, and
- *   the updated IV state must be passed to the next call.  In this case, if the
- *   total length is a multiple of SKCIPHER_NONFINAL_DATA_LEN_ALIGN (or if
- *   SKCIPHER_NEXT_IV_ALWAYS_DEFINED is also defined), the final IV state is
- *   expected to be the same regardless of how the message was split.
+ *   the updated IV state must be passed to the next call.  Whenever the final
+ *   IV state is defined, it must be the same regardless of how the message was
+ *   split.  The final IV state is defined when the total length is a multiple
+ *   of SKCIPHER_NONFINAL_DATA_LEN_ALIGN (or always, if
+ *   SKCIPHER_NEXT_IV_ALWAYS_DEFINED is defined) and, if SKCIPHER_MORE is
+ *   nonzero, SKCIPHER_MORE is set in flags.
  *
  * - SKCIPHER_NONFINAL_DATA_LEN_ALIGN: non-final calls require a data length
  *   that is a multiple of this.  Must be a power of 2 and a multiple of
@@ -73,6 +76,13 @@
  *   the final IV state is well-defined for all valid data lengths, not just
  *   multiples of SKCIPHER_NONFINAL_DATA_LEN_ALIGN.
  *
+ * - SKCIPHER_CONT: optional flag bit value passed to SKCIPHER_ENCRYPT and
+ *   SKCIPHER_DECRYPT on non-first calls of a message (default 0).
+ *
+ * - SKCIPHER_MORE: optional flag bit value passed to SKCIPHER_ENCRYPT and
+ *   SKCIPHER_DECRYPT when more calls might follow (default 0).  When nonzero,
+ *   the updated IV state is defined only if SKCIPHER_MORE is set in flags.
+ *
  * After including this file, include SKCIPHER_KUNIT_CASES in the kunit_case
  * array.  This file also provides struct skcipher_testvec and
  * skcipher_run_testvecs() for running known-answer test vectors.
@@ -88,6 +98,12 @@
 #ifndef SKCIPHER_IS_KEY_LEN_ALLOWED
 #define SKCIPHER_IS_KEY_LEN_ALLOWED(key_len) ((void)(key_len), true)
 #endif
+#ifndef SKCIPHER_CONT
+#define SKCIPHER_CONT 0
+#endif
+#ifndef SKCIPHER_MORE
+#define SKCIPHER_MORE 0
+#endif
 
 #define SKCIPHER_IS_POWER_OF_2(x) ((x) != 0 && ((x) & ((x) - 1)) == 0)
 
@@ -97,6 +113,12 @@ static_assert(SKCIPHER_MIN_DATA_LEN % SKCIPHER_DATA_LEN_ALIGN == 0);
 static_assert(SKCIPHER_IS_POWER_OF_2(SKCIPHER_NONFINAL_DATA_LEN_ALIGN));
 static_assert(SKCIPHER_NONFINAL_DATA_LEN_ALIGN % SKCIPHER_DATA_LEN_ALIGN == 0);
 static_assert(SKCIPHER_MIN_DATA_LEN % SKCIPHER_NONFINAL_DATA_LEN_ALIGN == 0);
+static_assert(!(SKCIPHER_CONT & SKCIPHER_MORE));
+#ifdef SKCIPHER_NEXT_IV_ALWAYS_DEFINED
+static_assert(!SKCIPHER_MORE);
+#endif
+#else
+static_assert(!SKCIPHER_CONT && !SKCIPHER_MORE);
 #endif
 
 /* Size to use for IV buffers.  Avoids zero-length arrays. */
@@ -115,12 +137,13 @@ struct skcipher_testvec {
 };
 
 static void skcipher_crypt(u8 *dst, const u8 *src, size_t len, u8 *iv,
-			   const struct SKCIPHER_KEY *key, bool cont, bool enc)
+			   const struct SKCIPHER_KEY *key, unsigned int flags,
+			   bool enc)
 {
 	if (enc)
-		SKCIPHER_ENCRYPT(dst, src, len, iv, key, cont);
+		SKCIPHER_ENCRYPT(dst, src, len, iv, key, flags);
 	else
-		SKCIPHER_DECRYPT(dst, src, len, iv, key, cont);
+		SKCIPHER_DECRYPT(dst, src, len, iv, key, flags);
 }
 
 static void skcipher_copy_iv(u8 *dst, const u8 *src)
@@ -130,16 +153,21 @@ static void skcipher_copy_iv(u8 *dst, const u8 *src)
 }
 
 /*
- * Return true if the IV state is defined after en/decrypting a message of
- * length @data_len.
+ * Return true if the IV state is defined after en/decrypting @data_len bytes
+ * with the given @flags.
  */
-static bool skcipher_is_next_iv_defined(size_t data_len)
+static bool skcipher_is_next_iv_defined(size_t data_len, unsigned int flags)
 {
-#if defined(SKCIPHER_INCREMENTAL) && defined(SKCIPHER_NEXT_IV_ALWAYS_DEFINED)
-	return SKCIPHER_IV_LEN != 0;
-#elif defined(SKCIPHER_INCREMENTAL)
-	return SKCIPHER_IV_LEN != 0 &&
-	       data_len % SKCIPHER_NONFINAL_DATA_LEN_ALIGN == 0;
+#ifdef SKCIPHER_INCREMENTAL
+	if (SKCIPHER_IV_LEN == 0)
+		return false;
+	if (SKCIPHER_MORE && !(flags & SKCIPHER_MORE))
+		return false;
+#ifdef SKCIPHER_NEXT_IV_ALWAYS_DEFINED
+	return true;
+#else
+	return data_len % SKCIPHER_NONFINAL_DATA_LEN_ALIGN == 0;
+#endif
 #else
 	return false;
 #endif
@@ -154,13 +182,59 @@ static bool skcipher_is_data_len_valid(size_t data_len)
 
 /*
  * Generate a random valid data length that is <= @max_len.  @max_len must be at
- * least SKCIPHER_MIN_DATA_LEN.
+ * least SKCIPHER_MIN_DATA_LEN.  When SKCIPHER_INCREMENTAL is defined, bias half
+ * the results to multiples of SKCIPHER_NONFINAL_DATA_LEN_ALIGN so whole-block
+ * lengths get good coverage even when SKCIPHER_DATA_LEN_ALIGN is smaller.
  */
 static size_t skcipher_rand_data_len(size_t max_len)
 {
-	size_t len = round_down(rand_length(max_len), SKCIPHER_DATA_LEN_ALIGN);
+	size_t align = SKCIPHER_DATA_LEN_ALIGN;
 
-	return max(len, SKCIPHER_MIN_DATA_LEN);
+#ifdef SKCIPHER_INCREMENTAL
+	if (rand_bool())
+		align = SKCIPHER_NONFINAL_DATA_LEN_ALIGN;
+#endif
+	return max(round_down(rand_length(max_len), align),
+		   SKCIPHER_MIN_DATA_LEN);
+}
+
+/* Return true if SKCIPHER_MORE is nonzero and valid for @data_len. */
+static bool skcipher_is_more_valid(size_t data_len)
+{
+#ifdef SKCIPHER_INCREMENTAL
+	return SKCIPHER_MORE &&
+	       data_len % SKCIPHER_NONFINAL_DATA_LEN_ALIGN == 0;
+#else
+	return false;
+#endif
+}
+
+/*
+ * Fill @flags with all valid flag combinations for a call with length
+ * @data_len, and return the number of combinations (1 to 4).
+ */
+static size_t skcipher_get_valid_flags(size_t data_len, unsigned int flags[4])
+{
+	size_t n = 0;
+
+	flags[n++] = 0;
+	if (SKCIPHER_CONT)
+		flags[n++] = SKCIPHER_CONT;
+	if (skcipher_is_more_valid(data_len)) {
+		flags[n++] = SKCIPHER_MORE;
+		if (SKCIPHER_CONT)
+			flags[n++] = SKCIPHER_CONT | SKCIPHER_MORE;
+	}
+	return n;
+}
+
+/* Return a random valid flags value for a call with length @data_len. */
+static unsigned int skcipher_rand_flags(size_t data_len)
+{
+	unsigned int flags[4];
+	size_t n = skcipher_get_valid_flags(data_len, flags);
+
+	return flags[rand32() % n];
 }
 
 /* Return true if key_len is a valid key length and is currently allowed. */
@@ -257,32 +331,49 @@ skcipher_run_testvecs(struct kunit *test, const struct skcipher_testvec *tvs,
 		KUNIT_ASSERT_TRUE(test,
 				  skcipher_is_data_len_valid(tv->data_len));
 		if (tv->next_iv)
-			KUNIT_ASSERT_TRUE(test, skcipher_is_next_iv_defined(
-							tv->data_len));
+			KUNIT_ASSERT_TRUE(test,
+					  skcipher_is_next_iv_defined(
+						  tv->data_len, SKCIPHER_MORE));
 
 		err = SKCIPHER_PREPAREKEY(key, tv->key, tv->key_len);
 		KUNIT_ASSERT_EQ_MSG(test, 0, err,
 				    "Failed to prepare key for %s", tv->name);
 
-		skcipher_copy_iv(iv, tv->iv);
-		SKCIPHER_ENCRYPT(out, tv->ptext, tv->data_len, iv, key, false);
-		KUNIT_ASSERT_MEMEQ_MSG(test, tv->ctext, out, tv->data_len,
-				       "Wrong ciphertext for %s", tv->name);
-		if (tv->next_iv)
+		for (int more = 0; more <= 1; more++) {
+			const unsigned int flags = more ? SKCIPHER_MORE : 0;
+			bool check_iv;
+
+			if (more && !skcipher_is_more_valid(tv->data_len))
+				break;
+			check_iv = tv->next_iv && skcipher_is_next_iv_defined(
+							  tv->data_len, flags);
+
+			skcipher_copy_iv(iv, tv->iv);
+			SKCIPHER_ENCRYPT(out, tv->ptext, tv->data_len, iv, key,
+					 flags);
 			KUNIT_ASSERT_MEMEQ_MSG(
-				test, tv->next_iv, iv, SKCIPHER_IV_LEN,
-				"Wrong next IV after encryption for %s",
-				tv->name);
-
-		skcipher_copy_iv(iv, tv->iv);
-		SKCIPHER_DECRYPT(out, tv->ctext, tv->data_len, iv, key, false);
-		KUNIT_ASSERT_MEMEQ_MSG(test, tv->ptext, out, tv->data_len,
-				       "Wrong plaintext for %s", tv->name);
-		if (tv->next_iv)
+				test, tv->ctext, out, tv->data_len,
+				"Wrong ciphertext for %s; flags=%u", tv->name,
+				flags);
+			if (check_iv)
+				KUNIT_ASSERT_MEMEQ_MSG(
+					test, tv->next_iv, iv, SKCIPHER_IV_LEN,
+					"Wrong next IV after encryption for %s; flags=%u",
+					tv->name, flags);
+
+			skcipher_copy_iv(iv, tv->iv);
+			SKCIPHER_DECRYPT(out, tv->ctext, tv->data_len, iv, key,
+					 flags);
 			KUNIT_ASSERT_MEMEQ_MSG(
-				test, tv->next_iv, iv, SKCIPHER_IV_LEN,
-				"Wrong next IV after decryption for %s",
-				tv->name);
+				test, tv->ptext, out, tv->data_len,
+				"Wrong plaintext for %s; flags=%u", tv->name,
+				flags);
+			if (check_iv)
+				KUNIT_ASSERT_MEMEQ_MSG(
+					test, tv->next_iv, iv, SKCIPHER_IV_LEN,
+					"Wrong next IV after decryption for %s; flags=%u",
+					tv->name, flags);
+		}
 	}
 }
 
@@ -300,6 +391,8 @@ static void skcipher_verify_valid_key_len(struct kunit *test,
 {
 	const u8 *raw_key = raw_key_buf_end - key_len;
 	u8 pt[64], ct[64], decrypted[64];
+	unsigned int flags[4];
+	size_t n;
 	int err;
 
 	static_assert(sizeof(pt) >= SKCIPHER_MIN_DATA_LEN);
@@ -310,14 +403,19 @@ static void skcipher_verify_valid_key_len(struct kunit *test,
 	KUNIT_ASSERT_EQ_MSG(test, 0, err, "key_len=%zu wasn't accepted",
 			    key_len);
 
-	skcipher_copy_iv(iv, orig_iv);
-	SKCIPHER_ENCRYPT(ct, pt, sizeof(pt), iv, key, false);
-	skcipher_copy_iv(iv, orig_iv);
-	SKCIPHER_DECRYPT(decrypted, ct, sizeof(pt), iv, key, false);
-	KUNIT_ASSERT_MEMEQ_MSG(
-		test, pt, decrypted, sizeof(pt),
-		"Decryption didn't invert encryption with key_len=%zu",
-		key_len);
+	n = skcipher_get_valid_flags(sizeof(pt), flags);
+	for (size_t i = 0; i < n; i++) {
+		memset(ct, 0, sizeof(ct));
+		skcipher_copy_iv(iv, orig_iv);
+		SKCIPHER_ENCRYPT(ct, pt, sizeof(pt), iv, key, flags[i]);
+		memset(decrypted, 0, sizeof(decrypted));
+		skcipher_copy_iv(iv, orig_iv);
+		SKCIPHER_DECRYPT(decrypted, ct, sizeof(pt), iv, key, flags[i]);
+		KUNIT_ASSERT_MEMEQ_MSG(
+			test, pt, decrypted, sizeof(pt),
+			"Decryption didn't invert encryption with key_len=%zu flags=%u",
+			key_len, flags[i]);
+	}
 }
 
 /* Verify that the given expected-invalid key_len is actually rejected. */
@@ -453,9 +551,9 @@ static void test_skcipher_monte_carlo(struct kunit *test)
 		KUNIT_ASSERT_EQ(test, 0, err);
 
 		skcipher_copy_iv(iv, orig_iv);
-		SKCIPHER_ENCRYPT(ct, pt, data_len, iv, key, false);
+		SKCIPHER_ENCRYPT(ct, pt, data_len, iv, key, 0);
 		skcipher_copy_iv(iv, orig_iv);
-		SKCIPHER_DECRYPT(decrypted, ct, data_len, iv, key, false);
+		SKCIPHER_DECRYPT(decrypted, ct, data_len, iv, key, 0);
 		KUNIT_ASSERT_MEMEQ_MSG(
 			test, pt, decrypted, data_len,
 			"Decryption didn't invert encryption; data_len=%zu",
@@ -475,12 +573,13 @@ static void test_skcipher_monte_carlo(struct kunit *test)
  * En/decrypt a message using a random incremental strategy.  The length of each
  * part will be at least SKCIPHER_MIN_DATA_LEN (assuming @len >=
  * SKCIPHER_MIN_DATA_LEN), and if it's a non-final part the length will also be
- * a multiple of SKCIPHER_NONFINAL_DATA_LEN_ALIGN.  Return the number of parts.
+ * a multiple of SKCIPHER_NONFINAL_DATA_LEN_ALIGN.  @final_flags is ORed into
+ * the flags of the final part.  Return the number of parts.
  */
 static size_t skcipher_crypt_incrementally(u8 *dst, const u8 *src, size_t len,
 					   u8 *iv,
 					   const struct SKCIPHER_KEY *key,
-					   bool enc)
+					   unsigned int final_flags, bool enc)
 {
 	size_t num_parts = 0;
 	size_t pos = 0;
@@ -492,13 +591,16 @@ static size_t skcipher_crypt_incrementally(u8 *dst, const u8 *src, size_t len,
 
 		part_len = max(part_len, SKCIPHER_MIN_DATA_LEN);
 		skcipher_crypt(&dst[pos], &src[pos], part_len, iv, key,
-			       num_parts != 0, enc);
+			       (num_parts ? SKCIPHER_CONT : 0) | SKCIPHER_MORE,
+			       enc);
 		pos += part_len;
 		num_parts++;
 	}
-	if (pos < len || rand_bool()) {
+	if (pos < len || (SKCIPHER_MORE && !(final_flags & SKCIPHER_MORE)) ||
+	    rand_bool()) {
 		skcipher_crypt(&dst[pos], &src[pos], len - pos, iv, key,
-			       num_parts != 0, enc);
+			       (num_parts ? SKCIPHER_CONT : 0) | final_flags,
+			       enc);
 		num_parts++;
 	}
 	return num_parts;
@@ -523,7 +625,12 @@ static void test_skcipher_incremental(struct kunit *test)
 	for (int i = 0; i < 500; i++) {
 		const struct SKCIPHER_KEY *key = skcipher_pick_key(keys, i);
 		size_t data_len = skcipher_rand_data_len(max_data_len);
-		bool check_iv = skcipher_is_next_iv_defined(data_len);
+		unsigned int final_flags =
+			(skcipher_is_more_valid(data_len) && rand_bool()) ?
+				SKCIPHER_MORE :
+				0;
+		bool check_iv =
+			skcipher_is_next_iv_defined(data_len, final_flags);
 		size_t num_parts;
 
 		rand_bytes(orig_iv, sizeof(orig_iv));
@@ -531,42 +638,42 @@ static void test_skcipher_incremental(struct kunit *test)
 		/* Encrypt one-shot, then incrementally. */
 		memset(ct, 0, data_len);
 		skcipher_copy_iv(iv, orig_iv);
-		SKCIPHER_ENCRYPT(ct, pt, data_len, iv, key, false);
+		SKCIPHER_ENCRYPT(ct, pt, data_len, iv, key, final_flags);
 		memset(ct2, 0, data_len);
 		skcipher_copy_iv(iv2, orig_iv);
-		num_parts = skcipher_crypt_incrementally(ct2, pt, data_len, iv2,
-							 key, true);
+		num_parts = skcipher_crypt_incrementally(
+			ct2, pt, data_len, iv2, key, final_flags, true);
 		KUNIT_ASSERT_MEMEQ_MSG(
 			test, ct, ct2, data_len,
-			"One-shot and incremental encryption differ; data_len=%zu num_parts=%zu",
-			data_len, num_parts);
+			"One-shot and incremental encryption differ; data_len=%zu num_parts=%zu final_flags=%u",
+			data_len, num_parts, final_flags);
 		if (check_iv)
 			KUNIT_ASSERT_MEMEQ_MSG(
 				test, iv, iv2, SKCIPHER_IV_LEN,
-				"One-shot and incremental encryption gave different next IV; data_len=%zu num_parts=%zu",
-				data_len, num_parts);
+				"One-shot and incremental encryption gave different next IV; data_len=%zu num_parts=%zu final_flags=%u",
+				data_len, num_parts, final_flags);
 
 		/* Decrypt one-shot, then incrementally. */
 		memset(decrypted, 0, data_len);
 		skcipher_copy_iv(iv, orig_iv);
-		SKCIPHER_DECRYPT(decrypted, ct, data_len, iv, key, false);
+		SKCIPHER_DECRYPT(decrypted, ct, data_len, iv, key, final_flags);
 		KUNIT_ASSERT_MEMEQ_MSG(
 			test, pt, decrypted, data_len,
-			"Decryption didn't invert encryption; data_len=%zu",
-			data_len);
+			"Decryption didn't invert encryption; data_len=%zu final_flags=%u",
+			data_len, final_flags);
 		memset(decrypted, 0, data_len);
 		skcipher_copy_iv(iv2, orig_iv);
 		num_parts = skcipher_crypt_incrementally(
-			decrypted, ct, data_len, iv2, key, false);
+			decrypted, ct, data_len, iv2, key, final_flags, false);
 		KUNIT_ASSERT_MEMEQ_MSG(
 			test, pt, decrypted, data_len,
-			"Incremental decryption gave wrong plaintext; data_len=%zu num_parts=%zu",
-			data_len, num_parts);
+			"Incremental decryption gave wrong plaintext; data_len=%zu num_parts=%zu final_flags=%u",
+			data_len, num_parts, final_flags);
 		if (check_iv)
 			KUNIT_ASSERT_MEMEQ_MSG(
 				test, iv, iv2, SKCIPHER_IV_LEN,
-				"One-shot and incremental decryption gave different next IV; data_len=%zu num_parts=%zu",
-				data_len, num_parts);
+				"One-shot and incremental decryption gave different next IV; data_len=%zu num_parts=%zu final_flags=%u",
+				data_len, num_parts, final_flags);
 	}
 }
 
@@ -574,38 +681,42 @@ static void skcipher_check_split(struct kunit *test,
 				 const struct SKCIPHER_KEY *key, const u8 *pt,
 				 const u8 *ct, u8 *out, size_t data_len,
 				 size_t split, const u8 *orig_iv,
-				 const u8 *next_iv_enc, const u8 *next_iv_dec)
+				 const u8 *next_iv_enc, const u8 *next_iv_dec,
+				 unsigned int final_flags)
 {
-	const bool check_iv = skcipher_is_next_iv_defined(data_len);
+	const bool check_iv =
+		skcipher_is_next_iv_defined(data_len, final_flags);
 	u8 iv[SKCIPHER_IV_BUF_SIZE];
 
 	memset(out, 0, data_len);
 	skcipher_copy_iv(iv, orig_iv);
-	SKCIPHER_ENCRYPT(out, pt, split, iv, key, false);
+	SKCIPHER_ENCRYPT(out, pt, split, iv, key, SKCIPHER_MORE);
 	SKCIPHER_ENCRYPT(&out[split], &pt[split], data_len - split, iv, key,
-			 true);
-	KUNIT_ASSERT_MEMEQ_MSG(test, ct, out, data_len,
-			       "Wrong ciphertext with data_len=%zu split=%zu",
-			       data_len, split);
+			 SKCIPHER_CONT | final_flags);
+	KUNIT_ASSERT_MEMEQ_MSG(
+		test, ct, out, data_len,
+		"Wrong ciphertext with data_len=%zu split=%zu final_flags=%u",
+		data_len, split, final_flags);
 	if (check_iv)
 		KUNIT_ASSERT_MEMEQ_MSG(
 			test, next_iv_enc, iv, SKCIPHER_IV_LEN,
-			"Wrong next IV after encryption with data_len=%zu split=%zu",
-			data_len, split);
+			"Wrong next IV after encryption with data_len=%zu split=%zu final_flags=%u",
+			data_len, split, final_flags);
 
 	memset(out, 0, data_len);
 	skcipher_copy_iv(iv, orig_iv);
-	SKCIPHER_DECRYPT(out, ct, split, iv, key, false);
+	SKCIPHER_DECRYPT(out, ct, split, iv, key, SKCIPHER_MORE);
 	SKCIPHER_DECRYPT(&out[split], &ct[split], data_len - split, iv, key,
-			 true);
-	KUNIT_ASSERT_MEMEQ_MSG(test, pt, out, data_len,
-			       "Wrong plaintext with data_len=%zu split=%zu",
-			       data_len, split);
+			 SKCIPHER_CONT | final_flags);
+	KUNIT_ASSERT_MEMEQ_MSG(
+		test, pt, out, data_len,
+		"Wrong plaintext with data_len=%zu split=%zu final_flags=%u",
+		data_len, split, final_flags);
 	if (check_iv)
 		KUNIT_ASSERT_MEMEQ_MSG(
 			test, next_iv_dec, iv, SKCIPHER_IV_LEN,
-			"Wrong next IV after decryption with data_len=%zu split=%zu",
-			data_len, split);
+			"Wrong next IV after decryption with data_len=%zu split=%zu final_flags=%u",
+			data_len, split, final_flags);
 }
 
 /*
@@ -648,32 +759,47 @@ static void test_skcipher_incremental_long(struct kunit *test)
 
 		rand_bytes(orig_iv, sizeof(orig_iv));
 
-		/* Compute the expected results using one-shot en/decryption. */
-		memset(ct, 0, data_len);
-		skcipher_copy_iv(next_iv_enc, orig_iv);
-		SKCIPHER_ENCRYPT(ct, pt, data_len, next_iv_enc, key, false);
-		memset(out, 0, data_len);
-		skcipher_copy_iv(next_iv_dec, orig_iv);
-		SKCIPHER_DECRYPT(out, ct, data_len, next_iv_dec, key, false);
-		KUNIT_ASSERT_MEMEQ_MSG(
-			test, pt, out, data_len,
-			"Decryption didn't invert encryption; data_len=%zu",
-			data_len);
+		for (int more = 0; more <= 1; more++) {
+			const unsigned int final_flags = more ? SKCIPHER_MORE :
+								0;
+
+			if (more && !skcipher_is_more_valid(data_len))
+				break;
+
+			/*
+			 * Compute the expected results using one-shot
+			 * en/decryption.
+			 */
+			memset(ct, 0, data_len);
+			skcipher_copy_iv(next_iv_enc, orig_iv);
+			SKCIPHER_ENCRYPT(ct, pt, data_len, next_iv_enc, key,
+					 final_flags);
+			memset(out, 0, data_len);
+			skcipher_copy_iv(next_iv_dec, orig_iv);
+			SKCIPHER_DECRYPT(out, ct, data_len, next_iv_dec, key,
+					 final_flags);
+			KUNIT_ASSERT_MEMEQ_MSG(
+				test, pt, out, data_len,
+				"Decryption didn't invert encryption; data_len=%zu final_flags=%u",
+				data_len, final_flags);
 
-		skcipher_check_split(test, key, pt, ct, out, data_len,
-				     prefix_len, orig_iv, next_iv_enc,
-				     next_iv_dec);
-		if (len % SKCIPHER_NONFINAL_DATA_LEN_ALIGN == 0)
 			skcipher_check_split(test, key, pt, ct, out, data_len,
-					     len, orig_iv, next_iv_enc,
-					     next_iv_dec);
+					     prefix_len, orig_iv, next_iv_enc,
+					     next_iv_dec, final_flags);
+			if (len % SKCIPHER_NONFINAL_DATA_LEN_ALIGN == 0)
+				skcipher_check_split(test, key, pt, ct, out,
+						     data_len, len, orig_iv,
+						     next_iv_enc, next_iv_dec,
+						     final_flags);
+		}
 	}
 }
 
 static void skcipher_check_all_splits(struct kunit *test,
 				      const struct SKCIPHER_KEY *key,
 				      const u8 *pt, u8 *ct, u8 *out,
-				      size_t max_data_len)
+				      size_t max_data_len,
+				      unsigned int final_flags)
 {
 	u8 orig_iv[SKCIPHER_IV_BUF_SIZE];
 	u8 next_iv_enc[SKCIPHER_IV_BUF_SIZE];
@@ -684,12 +810,17 @@ static void skcipher_check_all_splits(struct kunit *test,
 	for (size_t data_len = 0; data_len <= max_data_len; data_len++) {
 		if (!skcipher_is_data_len_valid(data_len))
 			continue;
+		if ((final_flags & SKCIPHER_MORE) &&
+		    !skcipher_is_more_valid(data_len))
+			continue;
 
 		/* Compute the expected results using one-shot en/decryption. */
 		skcipher_copy_iv(next_iv_enc, orig_iv);
-		SKCIPHER_ENCRYPT(ct, pt, data_len, next_iv_enc, key, false);
+		SKCIPHER_ENCRYPT(ct, pt, data_len, next_iv_enc, key,
+				 final_flags);
 		skcipher_copy_iv(next_iv_dec, orig_iv);
-		SKCIPHER_DECRYPT(out, ct, data_len, next_iv_dec, key, false);
+		SKCIPHER_DECRYPT(out, ct, data_len, next_iv_dec, key,
+				 final_flags);
 		KUNIT_ASSERT_MEMEQ(test, pt, out, data_len);
 
 		for (size_t split = SKCIPHER_MIN_DATA_LEN;
@@ -697,7 +828,7 @@ static void skcipher_check_all_splits(struct kunit *test,
 		     split += SKCIPHER_NONFINAL_DATA_LEN_ALIGN)
 			skcipher_check_split(test, key, pt, ct, out, data_len,
 					     split, orig_iv, next_iv_enc,
-					     next_iv_dec);
+					     next_iv_dec, final_flags);
 	}
 }
 
@@ -716,9 +847,14 @@ static void test_skcipher_incremental_all_splits(struct kunit *test)
 	u8 *ct = alloc_buf(test, max_data_len);
 	u8 *out = alloc_buf(test, max_data_len);
 
-	for (size_t i = 0; i < keys->num_keys; i++)
+	for (size_t i = 0; i < keys->num_keys; i++) {
 		skcipher_check_all_splits(test, &keys->keys[i], pt, ct, out,
-					  max_data_len);
+					  max_data_len, 0);
+		if (SKCIPHER_MORE)
+			skcipher_check_all_splits(test, &keys->keys[i], pt, ct,
+						  out, max_data_len,
+						  SKCIPHER_MORE);
+	}
 }
 #endif /* SKCIPHER_INCREMENTAL */
 
@@ -727,9 +863,9 @@ static void test_skcipher_incremental_all_splits(struct kunit *test)
 
 static void skcipher_check_buffer_overruns(struct kunit *test,
 					   const struct SKCIPHER_KEY *key,
-					   size_t data_len, const u8 *pt_orig,
-					   u8 *src_end, u8 *dst_end, u8 *ct,
-					   u8 *iv)
+					   size_t data_len, unsigned int flags,
+					   const u8 *pt_orig, u8 *src_end,
+					   u8 *dst_end, u8 *ct, u8 *iv)
 {
 	/* Set up exact-size guarded buffers. */
 	u8 *src = src_end - data_len;
@@ -748,34 +884,36 @@ static void skcipher_check_buffer_overruns(struct kunit *test,
 		       SKCIPHER_POISON_LEN);
 		skcipher_copy_iv(iv, orig_iv);
 
-		skcipher_crypt(dst, src, data_len, iv, key, false, enc);
+		skcipher_crypt(dst, src, data_len, iv, key, flags, enc);
 
-		KUNIT_ASSERT_MEMEQ_MSG(test, src, expected_src, data_len,
-				       "Source modified; data_len=%zu enc=%d",
-				       data_len, enc);
+		KUNIT_ASSERT_MEMEQ_MSG(
+			test, src, expected_src, data_len,
+			"Source modified; data_len=%zu flags=%u enc=%d",
+			data_len, flags, enc);
 		KUNIT_ASSERT_NULL_MSG(
 			test,
 			memchr_inv(dst - SKCIPHER_POISON_LEN, SKCIPHER_POISON,
 				   SKCIPHER_POISON_LEN),
-			"Write before dst; data_len=%zu enc=%d", data_len, enc);
+			"Write before dst; data_len=%zu flags=%u enc=%d",
+			data_len, flags, enc);
 		KUNIT_ASSERT_NULL_MSG(
 			test,
 			memchr_inv(iv - SKCIPHER_POISON_LEN, SKCIPHER_POISON,
 				   SKCIPHER_POISON_LEN),
-			"Write before IV state; data_len=%zu enc=%d", data_len,
-			enc);
+			"Write before IV state; data_len=%zu flags=%u enc=%d",
+			data_len, flags, enc);
 		if (data_len == 0 && SKCIPHER_IV_LEN != 0)
 			KUNIT_ASSERT_MEMEQ_MSG(
 				test, iv, orig_iv, SKCIPHER_IV_LEN,
-				"IV state modified with data_len=0; enc=%d",
-				enc);
+				"IV state modified with data_len=0; flags=%u enc=%d",
+				flags, enc);
 		if (enc)
 			memcpy(ct, dst, data_len);
 		else
 			KUNIT_ASSERT_MEMEQ_MSG(
 				test, dst, pt_orig, data_len,
-				"Decryption didn't invert encryption; data_len=%zu",
-				data_len);
+				"Decryption didn't invert encryption; data_len=%zu flags=%u",
+				data_len, flags);
 	}
 }
 
@@ -810,19 +948,28 @@ static void test_skcipher_buffer_overruns(struct kunit *test)
 	/* Deterministically test all valid short lengths with every key. */
 	for (size_t i = 0; i < keys->num_keys; i++) {
 		for (size_t data_len = SKCIPHER_MIN_DATA_LEN; data_len <= 256;
-		     data_len += SKCIPHER_DATA_LEN_ALIGN)
-			skcipher_check_buffer_overruns(test, &keys->keys[i],
-						       data_len, pt_orig,
-						       src_end, dst_end, ct,
-						       iv);
+		     data_len += SKCIPHER_DATA_LEN_ALIGN) {
+			unsigned int flags[4];
+			size_t n = skcipher_get_valid_flags(data_len, flags);
+
+			for (size_t j = 0; j < n; j++)
+				skcipher_check_buffer_overruns(
+					test, &keys->keys[i], data_len,
+					flags[j], pt_orig, src_end, dst_end, ct,
+					iv);
+		}
 	}
 
 	/* Also test random lengths up to max_data_len. */
-	for (int i = 0; i < 200; i++)
-		skcipher_check_buffer_overruns(
-			test, skcipher_pick_key(keys, i),
-			skcipher_rand_data_len(max_data_len), pt_orig, src_end,
-			dst_end, ct, iv);
+	for (int i = 0; i < 200; i++) {
+		size_t data_len = skcipher_rand_data_len(max_data_len);
+
+		skcipher_check_buffer_overruns(test, skcipher_pick_key(keys, i),
+					       data_len,
+					       skcipher_rand_flags(data_len),
+					       pt_orig, src_end, dst_end, ct,
+					       iv);
+	}
 }
 
 /*
@@ -851,10 +998,12 @@ static void test_skcipher_alignment_consistency(struct kunit *test)
 	int err;
 
 	for (int i = 0; i < 100; i++) {
-		/* Generate lengths. */
+		/* Generate lengths and flags. */
 		const size_t data_len = skcipher_rand_data_len(max_data_len);
 		const size_t key_len = skcipher_rand_key_len();
-		const bool check_iv = skcipher_is_next_iv_defined(data_len);
+		const unsigned int flags = skcipher_rand_flags(data_len);
+		const bool check_iv =
+			skcipher_is_next_iv_defined(data_len, flags);
 
 		/* Generate two sets of alignments. */
 		struct SKCIPHER_KEY *key1 = (void *)PTR_ALIGN(
@@ -882,12 +1031,12 @@ static void test_skcipher_alignment_consistency(struct kunit *test)
 		err = SKCIPHER_PREPAREKEY(key1, raw_key1, key_len);
 		KUNIT_ASSERT_EQ(test, 0, err);
 		skcipher_copy_iv(iv1, orig_iv);
-		SKCIPHER_ENCRYPT(ct1, pt1, data_len, iv1, key1, false);
+		SKCIPHER_ENCRYPT(ct1, pt1, data_len, iv1, key1, flags);
 
 		err = SKCIPHER_PREPAREKEY(key2, raw_key2, key_len);
 		KUNIT_ASSERT_EQ(test, 0, err);
 		skcipher_copy_iv(iv2, orig_iv);
-		SKCIPHER_ENCRYPT(ct2, pt2, data_len, iv2, key2, false);
+		SKCIPHER_ENCRYPT(ct2, pt2, data_len, iv2, key2, flags);
 
 		KUNIT_ASSERT_MEMEQ(test, ct1, ct2, data_len);
 		if (check_iv)
@@ -905,15 +1054,15 @@ static void test_skcipher_alignment_consistency(struct kunit *test)
 		memset(pt2, 0, data_len);
 
 		skcipher_copy_iv(iv1, orig_iv);
-		SKCIPHER_DECRYPT(pt1, ct1, data_len, iv1, key1, false);
+		SKCIPHER_DECRYPT(pt1, ct1, data_len, iv1, key1, flags);
 
 		skcipher_copy_iv(iv2, orig_iv);
-		SKCIPHER_DECRYPT(pt2, ct2, data_len, iv2, key2, false);
+		SKCIPHER_DECRYPT(pt2, ct2, data_len, iv2, key2, flags);
 
 		KUNIT_ASSERT_MEMEQ_MSG(
 			test, pt_orig, pt1, data_len,
-			"Decryption didn't invert encryption; data_len=%zu",
-			data_len);
+			"Decryption didn't invert encryption; data_len=%zu flags=%u",
+			data_len, flags);
 		KUNIT_ASSERT_MEMEQ(test, pt1, pt2, data_len);
 		if (check_iv)
 			KUNIT_ASSERT_MEMEQ(test, iv1, iv2, SKCIPHER_IV_LEN);
@@ -922,10 +1071,10 @@ static void test_skcipher_alignment_consistency(struct kunit *test)
 
 static void skcipher_check_inplace(struct kunit *test,
 				   const struct SKCIPHER_KEY *key,
-				   size_t data_len, u8 *buf1, u8 *buf2,
-				   size_t max_offset)
+				   size_t data_len, unsigned int flags,
+				   u8 *buf1, u8 *buf2, size_t max_offset)
 {
-	const bool check_iv = skcipher_is_next_iv_defined(data_len);
+	const bool check_iv = skcipher_is_next_iv_defined(data_len, flags);
 	const size_t offset = rand_offset(max_offset);
 	u8 *data = buf1 + offset;
 	u8 orig_iv[SKCIPHER_IV_BUF_SIZE];
@@ -937,17 +1086,17 @@ static void skcipher_check_inplace(struct kunit *test,
 	for (int enc = 1; enc >= 0; enc--) {
 		/* En/decrypt out-of-place. */
 		skcipher_copy_iv(iv, orig_iv);
-		skcipher_crypt(buf2, data, data_len, iv, key, false, enc);
+		skcipher_crypt(buf2, data, data_len, iv, key, flags, enc);
 
 		/* En/decrypt in-place. */
 		skcipher_copy_iv(iv2, orig_iv);
-		skcipher_crypt(data, data, data_len, iv2, key, false, enc);
+		skcipher_crypt(data, data, data_len, iv2, key, flags, enc);
 
 		/* Compare the results. */
 		KUNIT_ASSERT_MEMEQ_MSG(
 			test, buf2, data, data_len,
-			"In-place and out-of-place results differ; data_len=%zu offset=%zu enc=%d",
-			data_len, offset, enc);
+			"In-place and out-of-place results differ; data_len=%zu offset=%zu flags=%u enc=%d",
+			data_len, offset, flags, enc);
 		if (check_iv)
 			KUNIT_ASSERT_MEMEQ(test, iv, iv2, SKCIPHER_IV_LEN);
 	}
@@ -965,16 +1114,25 @@ static void test_skcipher_inplace(struct kunit *test)
 	/* Deterministically test all valid short lengths with every key. */
 	for (size_t i = 0; i < keys->num_keys; i++) {
 		for (size_t data_len = SKCIPHER_MIN_DATA_LEN; data_len <= 256;
-		     data_len += SKCIPHER_DATA_LEN_ALIGN)
-			skcipher_check_inplace(test, &keys->keys[i], data_len,
-					       buf1, buf2, max_offset);
+		     data_len += SKCIPHER_DATA_LEN_ALIGN) {
+			unsigned int flags[4];
+			size_t n = skcipher_get_valid_flags(data_len, flags);
+
+			for (size_t j = 0; j < n; j++)
+				skcipher_check_inplace(test, &keys->keys[i],
+						       data_len, flags[j], buf1,
+						       buf2, max_offset);
+		}
 	}
 
 	/* Also test random lengths up to max_data_len. */
-	for (int i = 0; i < 100; i++)
+	for (int i = 0; i < 100; i++) {
+		size_t data_len = skcipher_rand_data_len(max_data_len);
+
 		skcipher_check_inplace(test, skcipher_pick_key(keys, i),
-				       skcipher_rand_data_len(max_data_len),
+				       data_len, skcipher_rand_flags(data_len),
 				       buf1, buf2, max_offset);
+	}
 }
 
 #ifdef SKCIPHER_ENCKEY
@@ -1045,6 +1203,7 @@ static void test_skcipher_enckey(struct kunit *test)
 	for (int i = 0; i < 100; i++) {
 		const size_t data_len = skcipher_rand_data_len(max_data_len);
 		const size_t key_len = skcipher_rand_key_len();
+		const unsigned int flags = skcipher_rand_flags(data_len);
 		u8 *raw_key = raw_key_buf_end - key_len;
 
 		rand_bytes(raw_key, key_len);
@@ -1055,44 +1214,59 @@ static void test_skcipher_enckey(struct kunit *test)
 		KUNIT_ASSERT_EQ(test, 0, err);
 
 		skcipher_copy_iv(iv, orig_iv);
-		SKCIPHER_ENCRYPT(ct, pt, data_len, iv, key, false);
+		SKCIPHER_ENCRYPT(ct, pt, data_len, iv, key, flags);
 		skcipher_copy_iv(iv2, orig_iv);
-		SKCIPHER_ENCRYPT(ct2, pt, data_len, iv2, enckey, false);
+		SKCIPHER_ENCRYPT(ct2, pt, data_len, iv2, enckey, flags);
 		KUNIT_ASSERT_MEMEQ_MSG(
 			test, ct, ct2, data_len,
-			"Encryption with enckey differs; data_len=%zu key_len=%zu",
-			data_len, key_len);
-		if (skcipher_is_next_iv_defined(data_len))
+			"Encryption with enckey differs; data_len=%zu key_len=%zu flags=%u",
+			data_len, key_len, flags);
+		if (skcipher_is_next_iv_defined(data_len, flags))
 			KUNIT_ASSERT_MEMEQ(test, iv, iv2, SKCIPHER_IV_LEN);
 	}
 }
 #endif /* SKCIPHER_ENCKEY */
 
 /*
- * The data length used by the interrupt context test.  When the algorithm
- * allows it, this isn't a multiple of the block size, so that the fallback code
- * for handling partial blocks (or ciphertext stealing) gets tested too.
+ * The maximum data length used by the interrupt context test.  When the
+ * algorithm allows it, this isn't a multiple of the block size, so that the
+ * fallback code for handling partial blocks (or ciphertext stealing) gets
+ * tested too.
  */
 #define IRQ_TEST_DATA_LEN round_down(263, SKCIPHER_DATA_LEN_ALIGN)
 static_assert(IRQ_TEST_DATA_LEN >= SKCIPHER_MIN_DATA_LEN);
 static_assert(IRQ_TEST_DATA_LEN > 0);
+#ifdef SKCIPHER_INCREMENTAL
+static_assert(round_down(IRQ_TEST_DATA_LEN, SKCIPHER_NONFINAL_DATA_LEN_ALIGN) >=
+	      SKCIPHER_MIN_DATA_LEN);
+static_assert(round_down(IRQ_TEST_DATA_LEN, SKCIPHER_NONFINAL_DATA_LEN_ALIGN) >
+	      0);
+#endif
 #define IRQ_TEST_NUM_BUFFERS 3 /* matches max concurrency level */
+#define IRQ_TEST_MAX_CASES 6
+
+struct skcipher_irq_test_case {
+	size_t data_len;
+	unsigned int flags;
+	u8 next_iv_enc[SKCIPHER_IV_BUF_SIZE];
+	u8 next_iv_dec[SKCIPHER_IV_BUF_SIZE];
+	u8 ct[IRQ_TEST_DATA_LEN];
+};
 
 struct skcipher_irq_test_slot {
 	/* Fields written only at test case initialization time */
 	u8 raw_key[SKCIPHER_MAX_KEY_LEN];
 	size_t key_len;
 	u8 iv[SKCIPHER_IV_BUF_SIZE];
-	u8 next_iv_enc[SKCIPHER_IV_BUF_SIZE];
-	u8 next_iv_dec[SKCIPHER_IV_BUF_SIZE];
 	u8 pt[IRQ_TEST_DATA_LEN];
-	u8 ct[IRQ_TEST_DATA_LEN];
+	struct skcipher_irq_test_case cases[IRQ_TEST_MAX_CASES];
+	size_t num_cases;
 
 	/* Fields written throughout the test case */
 	struct SKCIPHER_KEY key;
 	u8 scratch_iv[SKCIPHER_IV_BUF_SIZE];
 	u8 scratch_buf[IRQ_TEST_DATA_LEN];
-	int phase;
+	size_t phase;
 	atomic_t in_use;
 };
 
@@ -1126,38 +1300,57 @@ static bool skcipher_irq_test_func(void *state_)
 		/* Phase 0: Prepare slot's key in current context. */
 		ok = SKCIPHER_PREPAREKEY(&slot->key, slot->raw_key,
 					 slot->key_len) == 0;
-	} else if (slot->phase == 1) {
-		/*
-		 * Phase 1: Encrypt plaintext using key that may have been
-		 * prepared in a different context.
-		 */
-		skcipher_copy_iv(slot->scratch_iv, slot->iv);
-		SKCIPHER_ENCRYPT(slot->scratch_buf, slot->pt, IRQ_TEST_DATA_LEN,
-				 slot->scratch_iv, &slot->key, false);
-		ok = memcmp(slot->scratch_buf, slot->ct, IRQ_TEST_DATA_LEN) ==
-		     0;
-		if (skcipher_is_next_iv_defined(IRQ_TEST_DATA_LEN))
-			ok = ok && memcmp(slot->scratch_iv, slot->next_iv_enc,
-					  SKCIPHER_IV_LEN) == 0;
 	} else {
 		/*
-		 * Phase 2: Decrypt ciphertext using key that may have been
-		 * prepared in a different context.
+		 * Remaining phases: En/decrypt each test case using a key that
+		 * may have been prepared in a different context.
 		 */
+		const struct skcipher_irq_test_case *c =
+			&slot->cases[(slot->phase - 1) / 2];
+		const bool enc = (slot->phase - 1) % 2 == 0;
+		const u8 *src = enc ? slot->pt : c->ct;
+		const u8 *expected_dst = enc ? c->ct : slot->pt;
+		const u8 *expected_iv = enc ? c->next_iv_enc : c->next_iv_dec;
+
 		skcipher_copy_iv(slot->scratch_iv, slot->iv);
-		SKCIPHER_DECRYPT(slot->scratch_buf, slot->ct, IRQ_TEST_DATA_LEN,
-				 slot->scratch_iv, &slot->key, false);
-		ok = memcmp(slot->scratch_buf, slot->pt, IRQ_TEST_DATA_LEN) ==
-		     0;
-		if (skcipher_is_next_iv_defined(IRQ_TEST_DATA_LEN))
-			ok = ok && memcmp(slot->scratch_iv, slot->next_iv_dec,
+		skcipher_crypt(slot->scratch_buf, src, c->data_len,
+			       slot->scratch_iv, &slot->key, c->flags, enc);
+		ok = memcmp(slot->scratch_buf, expected_dst, c->data_len) == 0;
+		if (skcipher_is_next_iv_defined(c->data_len, c->flags))
+			ok = ok && memcmp(slot->scratch_iv, expected_iv,
 					  SKCIPHER_IV_LEN) == 0;
 	}
-	slot->phase = (slot->phase + 1) % 3;
+	slot->phase = (slot->phase + 1) % (1 + 2 * slot->num_cases);
 	atomic_set_release(&slot->in_use, 0);
 	return ok;
 }
 
+static void skcipher_add_irq_test_cases(struct kunit *test,
+					struct skcipher_irq_test_slot *slot,
+					size_t data_len)
+{
+	unsigned int flags[4];
+	size_t n = skcipher_get_valid_flags(data_len, flags);
+
+	for (size_t i = 0; i < n; i++) {
+		struct skcipher_irq_test_case *c;
+
+		KUNIT_ASSERT_LT(test, slot->num_cases, ARRAY_SIZE(slot->cases));
+		c = &slot->cases[slot->num_cases++];
+		c->data_len = data_len;
+		c->flags = flags[i];
+
+		skcipher_copy_iv(c->next_iv_enc, slot->iv);
+		SKCIPHER_ENCRYPT(c->ct, slot->pt, data_len, c->next_iv_enc,
+				 &slot->key, flags[i]);
+		memset(slot->scratch_buf, 0, data_len);
+		skcipher_copy_iv(c->next_iv_dec, slot->iv);
+		SKCIPHER_DECRYPT(slot->scratch_buf, c->ct, data_len,
+				 c->next_iv_dec, &slot->key, flags[i]);
+		KUNIT_ASSERT_MEMEQ(test, slot->pt, slot->scratch_buf, data_len);
+	}
+}
+
 /*
  * Test that encryption and decryption produce the correct results in task,
  * softirq, and hardirq contexts running concurrently -- including with keys
@@ -1181,8 +1374,12 @@ static void test_skcipher_interrupt_context(struct kunit *test)
 	KUNIT_ASSERT_GT(test, num_allowed_key_lens, 0);
 
 	/*
-	 * For each slot, generate a key, an IV state, and a plaintext.  Then
-	 * generate the corresponding ciphertext and expected final IV states.
+	 * For each slot, generate a key, an IV state, and a plaintext, then
+	 * build the expected outputs for each test case.  Always test
+	 * IRQ_TEST_DATA_LEN with all valid flag combinations.  When
+	 * SKCIPHER_MORE is used and IRQ_TEST_DATA_LEN isn't block-aligned, also
+	 * test a whole-block length so SKCIPHER_MORE and non-CTS whole-block
+	 * paths are covered in interrupt context too.
 	 */
 	for (int i = 0; i < IRQ_TEST_NUM_BUFFERS; i++) {
 		struct skcipher_irq_test_slot *slot = &state->slots[i];
@@ -1195,14 +1392,19 @@ static void test_skcipher_interrupt_context(struct kunit *test)
 		err = SKCIPHER_PREPAREKEY(&slot->key, slot->raw_key,
 					  slot->key_len);
 		KUNIT_ASSERT_EQ(test, 0, err);
-		skcipher_copy_iv(slot->next_iv_enc, slot->iv);
-		SKCIPHER_ENCRYPT(slot->ct, slot->pt, IRQ_TEST_DATA_LEN,
-				 slot->next_iv_enc, &slot->key, false);
-		skcipher_copy_iv(slot->next_iv_dec, slot->iv);
-		SKCIPHER_DECRYPT(slot->scratch_buf, slot->ct, IRQ_TEST_DATA_LEN,
-				 slot->next_iv_dec, &slot->key, false);
-		KUNIT_ASSERT_MEMEQ(test, slot->pt, slot->scratch_buf,
-				   IRQ_TEST_DATA_LEN);
+
+		skcipher_add_irq_test_cases(test, slot, IRQ_TEST_DATA_LEN);
+#ifdef SKCIPHER_INCREMENTAL
+		if (SKCIPHER_MORE) {
+			const size_t whole_len =
+				round_down(IRQ_TEST_DATA_LEN,
+					   SKCIPHER_NONFINAL_DATA_LEN_ALIGN);
+
+			if (whole_len != IRQ_TEST_DATA_LEN)
+				skcipher_add_irq_test_cases(test, slot,
+							    whole_len);
+		}
+#endif
 	}
 
 	kunit_run_irq_test(test, skcipher_irq_test_func, 100000, state);
@@ -1241,10 +1443,9 @@ static void benchmark_skcipher(struct kunit *test)
 
 	/* Warm-up */
 	for (size_t i = 0; i < 10000000; i += max_data_len) {
-		SKCIPHER_ENCRYPT(data, data, max_data_len, iv, key, false);
+		SKCIPHER_ENCRYPT(data, data, max_data_len, iv, key, 0);
 		if (!enc_is_dec)
-			SKCIPHER_DECRYPT(data, data, max_data_len, iv, key,
-					 false);
+			SKCIPHER_DECRYPT(data, data, max_data_len, iv, key, 0);
 	}
 
 	for (size_t i = 0; i < ARRAY_SIZE(data_lens_to_test); i++) {
@@ -1263,14 +1464,14 @@ static void benchmark_skcipher(struct kunit *test)
 
 		t_enc = ktime_get_ns();
 		for (size_t j = 0; j < num_iters; j++)
-			SKCIPHER_ENCRYPT(data, data, data_len, iv, key, false);
+			SKCIPHER_ENCRYPT(data, data, data_len, iv, key, 0);
 		t_enc = ktime_get_ns() - t_enc;
 
 		if (!enc_is_dec) {
 			t_dec = ktime_get_ns();
 			for (size_t j = 0; j < num_iters; j++)
 				SKCIPHER_DECRYPT(data, data, data_len, iv, key,
-						 false);
+						 0);
 			t_dec = ktime_get_ns() - t_dec;
 		}
 
diff --git a/lib/crypto/x86/aes.h b/lib/crypto/x86/aes.h
index fef09cf317b21..6afe57d078e19 100644
--- a/lib/crypto/x86/aes.h
+++ b/lib/crypto/x86/aes.h
@@ -339,7 +339,7 @@ void aes_xts_decrypt_vaes_avx512(u8 *dst, const u8 *src, long nblocks,
 /* len is always a positive multiple of AES_BLOCK_SIZE here. */
 static __always_inline bool
 aes_xts_crypt_x86(u8 *dst, const u8 *src, size_t len, u8 tweak[AES_BLOCK_SIZE],
-		  const struct aes_xts_key *key, bool cont, bool enc)
+		  const struct aes_xts_key *key, unsigned int flags, bool enc)
 {
 	const long nblocks = len / AES_BLOCK_SIZE;
 
@@ -349,7 +349,7 @@ aes_xts_crypt_x86(u8 *dst, const u8 *src, size_t len, u8 tweak[AES_BLOCK_SIZE],
 	kernel_fpu_begin_mask(0);
 	if (IS_ENABLED(CONFIG_X86_64) &&
 	    static_branch_likely(&have_vaes_avx512)) {
-		if (!cont)
+		if (!(flags & AES_XTS_CONT))
 			aes_xts_encrypt_iv(&key->tweak_key, tweak);
 		if (enc)
 			aes_xts_encrypt_vaes_avx512(dst, src, nblocks, tweak,
@@ -359,7 +359,7 @@ aes_xts_crypt_x86(u8 *dst, const u8 *src, size_t len, u8 tweak[AES_BLOCK_SIZE],
 						    &key->main_key);
 	} else if (IS_ENABLED(CONFIG_X86_64) &&
 		   static_branch_likely(&have_vaes_avx2)) {
-		if (!cont)
+		if (!(flags & AES_XTS_CONT))
 			aes_xts_encrypt_iv(&key->tweak_key, tweak);
 		if (enc)
 			aes_xts_encrypt_vaes_avx2(dst, src, nblocks, tweak,
@@ -369,7 +369,7 @@ aes_xts_crypt_x86(u8 *dst, const u8 *src, size_t len, u8 tweak[AES_BLOCK_SIZE],
 						  &key->main_key);
 	} else if (IS_ENABLED(CONFIG_X86_64) &&
 		   static_branch_likely(&have_aesni_avx)) {
-		if (!cont)
+		if (!(flags & AES_XTS_CONT))
 			aes_xts_encrypt_iv(&key->tweak_key, tweak);
 		if (enc)
 			aes_xts_encrypt_aesni_avx(dst, src, nblocks, tweak,
@@ -378,7 +378,7 @@ aes_xts_crypt_x86(u8 *dst, const u8 *src, size_t len, u8 tweak[AES_BLOCK_SIZE],
 			aes_xts_decrypt_aesni_avx(dst, src, nblocks, tweak,
 						  &key->main_key);
 	} else {
-		if (!cont)
+		if (!(flags & AES_XTS_CONT))
 			aes_encrypt_aesni(tweak, tweak, &key->tweak_key);
 		if (enc)
 			aes_xts_encrypt_aesni(dst, src, nblocks, tweak,
@@ -394,17 +394,19 @@ aes_xts_crypt_x86(u8 *dst, const u8 *src, size_t len, u8 tweak[AES_BLOCK_SIZE],
 #define aes_xts_encrypt_arch aes_xts_encrypt_arch
 static bool aes_xts_encrypt_arch(u8 *dst, const u8 *src, size_t len,
 				 u8 tweak[AES_BLOCK_SIZE],
-				 const struct aes_xts_key *key, bool cont)
+				 const struct aes_xts_key *key,
+				 unsigned int flags)
 {
-	return aes_xts_crypt_x86(dst, src, len, tweak, key, cont, true);
+	return aes_xts_crypt_x86(dst, src, len, tweak, key, flags, true);
 }
 
 #define aes_xts_decrypt_arch aes_xts_decrypt_arch
 static bool aes_xts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 				 u8 tweak[AES_BLOCK_SIZE],
-				 const struct aes_xts_key *key, bool cont)
+				 const struct aes_xts_key *key,
+				 unsigned int flags)
 {
-	return aes_xts_crypt_x86(dst, src, len, tweak, key, cont, false);
+	return aes_xts_crypt_x86(dst, src, len, tweak, key, flags, false);
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_XTS */
 
-- 
2.98.0


