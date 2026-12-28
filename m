Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7AC606A335
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cx7vK/mn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrS02vGTz3bgd;
	Tue, 29 Dec 2026 09:22:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496544;
	cv=none; b=PEw6dKmZIIbD3qTsWq0M7T15EAi5ULEXO0ah42JL0QTJEHugHcGsXeW21HYqQxFSKz+Nb5yIpQbXbx7Gb9/2Bj62DJs3SOo0zJZieJlysQO9J/3c9sSKVDeo4rpFhVeIeBlYFbogUVZjhJmJ3zklMbL1vldG3mptaZuWYAriF+d3Y4eN0wmz75TeK60Mc+DUN/Slo1Nv2iqM2ebNKHbfZHDWfN80AcewAk1fh8o+yGy5CSyGvdBJpVgf4y87ihi/UjhDRhoqWPQBmgt2WoJeI0zQtMm4TVITUyI3IXF8XeKaBtuqjPyJbH5ferB6NT513HWfwerjq1+XSWJBD/b6Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496544; c=relaxed/relaxed;
	bh=dD/1X54x3swhlGmXJ7ANWep7/7Ji/E3dUy/Ggh4TO0o=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=HrcWgbAi3vhTv4VCLv4VUSWsqm73/vgDy/JTqnxZ8x728r7rQmtfXakaDjrSWQ6DJDiOirN6KFZrGHTgJUaIT7+Ppquxckgntlqm9WtkZXmMZMTAxHXnid7vKZ8/Va9QJUMQp17kgNaFn//nuR7bmTPg7vD+h7TesLhSTsyHI3dDiTEcSyj0TOXpsIeBna5izoXr2fClmzA68NhGlDAooipnhXE0TKrrpAUpJ7HqlOnO14FjkcV5F3GwlIprRuM8I9JUNz5L7q6g9JmxrRPo7c2DhX0EH/FEEJs6ZQ7KzJmX51hU/PkMVgQ4scxLOMRQNE3dJhaRMVXMwpJ8vzkZig==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cx7vK/mn; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cx7vK/mn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrRs2WTxz2yhv
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:17 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8050343251;
	Mon, 28 Dec 2026 22:22:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 096891F000DE;
	Mon, 28 Dec 2026 22:22:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496535;
	bh=dD/1X54x3swhlGmXJ7ANWep7/7Ji/E3dUy/Ggh4TO0o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cx7vK/mnQP2d7+7EO60/IVXAoIrR1Yj3veUJOP+UTv7qyfENmEsMquMGSVj/03lCW
	 atL/Z2ZdWG6WfggRJqYUI0mHLiTXgL0EzjDrewuuk7GKdnk1xKeEn0n6HR1gOmxi1+
	 s+30Xerwx0Jxm5Uf/5c7Bn5fweX5RjiWBVTHVH+4ir1Ezl9VaJTucWgiHo6jelxkVQ
	 8U3MKUkCu52/7fwktDVXxXhHmM7X4zeJXj/ceFvjs6H2dWR+dgijti6iuVvpKA22VC
	 6ME01H19IRYRhv26vidyBUlPcyfsARvt4vv8kqDQKTtzBhZ5z8/4nmbyPdnEtD3yp3
	 /68Bxmz9hYmbg==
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
Subject: [PATCH 04/40] lib/crypto: tests: Add long-length incremental AEAD and skcipher tests
Date: Mon, 28 Dec 2026 14:21:07 -0800
Message-ID: <20261228222145.1157409-5-ebiggers@kernel.org>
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

To bound preemption latency while using kernel-mode SIMD/FPU,
arch-optimized symmetric cipher implementations can process data in
chunks, often 4 KiB or 32 KiB.  Of the code tested by
{aead,skcipher}-test-template.h, currently only the x86 AES-GCM code
actually does this, but more code is expected to do it soon.

Commit 50f027997152 ("lib/crypto: tests: Test some longer lengths in
AEAD tests") and commit 048d80634195 ("lib/crypto: tests: Test some
longer lengths in skcipher tests") helped, but testing gaps remain such
as AES-{GCM,CCM} incremental updates and AES-XTS continuation calls.

Therefore, add test_aead_incremental_long() and
test_skcipher_incremental_long() to cover these cases.

Do this instead of simply increasing the max_data_len of
test_aead_incremental_updates() and test_skcipher_incremental() so that
the test runtime does not greatly increase and so that specific edge
cases are tested.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 lib/crypto/tests/aead-test-template.h     | 146 ++++++++++++++++++++++
 lib/crypto/tests/skcipher-test-template.h | 137 +++++++++++++++-----
 2 files changed, 251 insertions(+), 32 deletions(-)

diff --git a/lib/crypto/tests/aead-test-template.h b/lib/crypto/tests/aead-test-template.h
index 3971ba0223c24..dfc0840d5a855 100644
--- a/lib/crypto/tests/aead-test-template.h
+++ b/lib/crypto/tests/aead-test-template.h
@@ -544,6 +544,151 @@ static void test_aead_incremental_updates(struct kunit *test)
 	}
 }
 
+static size_t aead_min_nonce_len(void)
+{
+	size_t min_len = AEAD_VALID_NONCE_LENS[0];
+
+	for (size_t i = 1; i < ARRAY_SIZE(AEAD_VALID_NONCE_LENS); i++)
+		min_len = min(min_len, AEAD_VALID_NONCE_LENS[i]);
+	return min_len;
+}
+
+/*
+ * Test incremental encryption and decryption with long updates up to 64 KiB,
+ * focusing on common SIMD chunk boundaries of 4 KiB and 32 KiB.  Each length is
+ * tested as a single update, after a small partial-block prefix, and before a
+ * small suffix.  Exact-size guarded buffers are used to detect overruns.
+ */
+static void test_aead_incremental_long(struct kunit *test)
+{
+	static const size_t lens[] = {
+		4095, 4096, 4097, 16384, 32767, 32768, 32769, 65535, 65536,
+	};
+	static const struct {
+		size_t prefix_len;
+		size_t suffix_len;
+	} splits[] = {
+		{ 0, 0 },
+		{ 7, 0 },
+		{ 0, 7 },
+	};
+	const size_t max_len = 7 + 65536;
+	/*
+	 * Use the shortest valid nonce length.  For AES-CCM, longer nonces
+	 * restrict the maximum message length to as little as 65535 bytes.
+	 */
+	const size_t nonce_len = aead_min_nonce_len();
+	size_t tag_len;
+	struct AEAD_KEY *key = aead_alloc_random_key(test, &tag_len);
+	struct AEAD_CTX *ctx = alloc_buf(test, sizeof(*ctx));
+	const u8 *pt_end = alloc_guarded_rand_buf(test, max_len) + max_len;
+	const u8 *ad_end = alloc_guarded_rand_buf(test, max_len) + max_len;
+	const u8 *nonce = alloc_rand_buf(test, nonce_len);
+	u8 *ct_end = alloc_guarded_buf(test, max_len) + max_len;
+	u8 *out_end = alloc_guarded_buf(test, max_len) + max_len;
+	u8 *tag = alloc_buf(test, tag_len);
+	u8 *tag2 = alloc_buf(test, tag_len);
+	int err;
+
+	for (size_t i = 0; i < ARRAY_SIZE(lens); i++) {
+		const size_t len = lens[i];
+
+		for (size_t j = 0; j < ARRAY_SIZE(splits); j++) {
+			const size_t prefix_len = splits[j].prefix_len;
+			const size_t suffix_len = splits[j].suffix_len;
+			const size_t total_len = prefix_len + len + suffix_len;
+			const u8 *pt, *ad;
+			u8 *ct, *out;
+
+			KUNIT_ASSERT_LE(test, total_len, max_len);
+			pt = pt_end - total_len;
+			ad = ad_end - total_len;
+			ct = ct_end - total_len;
+			out = out_end - total_len;
+
+			/* One-shot encryption and decryption. */
+			memset(ct, 0, total_len);
+			memset(tag, 0, tag_len);
+			err = AEAD_ENCRYPT(ct, pt, total_len, tag, ad,
+					   total_len, nonce, nonce_len, key);
+			KUNIT_ASSERT_EQ(test, 0, err);
+			memset(out, 0, total_len);
+			err = AEAD_DECRYPT(out, ct, total_len, tag, ad,
+					   total_len, nonce, nonce_len, key);
+			KUNIT_ASSERT_EQ(test, 0, err);
+			KUNIT_ASSERT_MEMEQ_MSG(
+				test, pt, out, total_len,
+				"Decryption didn't invert encryption; len=%zu prefix_len=%zu suffix_len=%zu",
+				len, prefix_len, suffix_len);
+
+			/* Incremental encryption. */
+			memset(out, 0, total_len);
+			memset(tag2, 0, tag_len);
+			err = AEAD_INIT(ctx, total_len, total_len, nonce,
+					nonce_len, key);
+			KUNIT_ASSERT_EQ(test, 0, err);
+			if (prefix_len)
+				AEAD_AUTH_UPDATE(ctx, ad, prefix_len);
+			AEAD_AUTH_UPDATE(ctx, ad + prefix_len, len);
+			if (suffix_len)
+				AEAD_AUTH_UPDATE(ctx, ad + prefix_len + len,
+						 suffix_len);
+			if (prefix_len)
+				AEAD_ENCRYPT_UPDATE(ctx, out, pt, prefix_len);
+			AEAD_ENCRYPT_UPDATE(ctx, out + prefix_len,
+					    pt + prefix_len, len);
+			if (suffix_len)
+				AEAD_ENCRYPT_UPDATE(ctx, out + prefix_len + len,
+						    pt + prefix_len + len,
+						    suffix_len);
+			AEAD_ENCRYPT_FINAL(ctx, tag2);
+			KUNIT_ASSERT_TRUE_MSG(
+				test, mem_is_zero(ctx, sizeof(*ctx)),
+				"encrypt_final didn't zeroize context");
+			KUNIT_ASSERT_MEMEQ_MSG(
+				test, ct, out, total_len,
+				"One-shot and incremental encryption gave different ciphertexts; len=%zu prefix_len=%zu suffix_len=%zu",
+				len, prefix_len, suffix_len);
+			KUNIT_ASSERT_MEMEQ_MSG(
+				test, tag, tag2, tag_len,
+				"One-shot and incremental encryption gave different auth tags; len=%zu prefix_len=%zu suffix_len=%zu",
+				len, prefix_len, suffix_len);
+
+			/* Incremental decryption. */
+			memset(out, 0, total_len);
+			err = AEAD_INIT(ctx, total_len, total_len, nonce,
+					nonce_len, key);
+			KUNIT_ASSERT_EQ(test, 0, err);
+			if (prefix_len)
+				AEAD_AUTH_UPDATE(ctx, ad, prefix_len);
+			AEAD_AUTH_UPDATE(ctx, ad + prefix_len, len);
+			if (suffix_len)
+				AEAD_AUTH_UPDATE(ctx, ad + prefix_len + len,
+						 suffix_len);
+			if (prefix_len)
+				AEAD_DECRYPT_UPDATE(ctx, out, ct, prefix_len);
+			AEAD_DECRYPT_UPDATE(ctx, out + prefix_len,
+					    ct + prefix_len, len);
+			if (suffix_len)
+				AEAD_DECRYPT_UPDATE(ctx, out + prefix_len + len,
+						    ct + prefix_len + len,
+						    suffix_len);
+			err = AEAD_DECRYPT_FINAL(ctx, tag);
+			KUNIT_ASSERT_EQ_MSG(
+				test, 0, err,
+				"Incremental decryption failed; len=%zu prefix_len=%zu suffix_len=%zu",
+				len, prefix_len, suffix_len);
+			KUNIT_ASSERT_TRUE_MSG(
+				test, mem_is_zero(ctx, sizeof(*ctx)),
+				"decrypt_final didn't zeroize context");
+			KUNIT_ASSERT_MEMEQ_MSG(
+				test, pt, out, total_len,
+				"One-shot and incremental decryption gave different plaintexts; len=%zu prefix_len=%zu suffix_len=%zu",
+				len, prefix_len, suffix_len);
+		}
+	}
+}
+
 /*
  * Test using guarded buffers for the plaintext, ciphertext, and associated
  * data.  This detects out-of-bounds accesses, even in assembly code.
@@ -1018,6 +1163,7 @@ static void benchmark_aead(struct kunit *test)
 	KUNIT_CASE(test_aead_all_nonce_lens),		\
 	KUNIT_CASE(test_aead_all_tag_lens),		\
 	KUNIT_CASE(test_aead_incremental_updates),	\
+	KUNIT_CASE(test_aead_incremental_long),		\
 	KUNIT_CASE(test_aead_data_buffer_overruns),	\
 	KUNIT_CASE(test_aead_alignment_consistency),	\
 	KUNIT_CASE(test_aead_inplace),			\
diff --git a/lib/crypto/tests/skcipher-test-template.h b/lib/crypto/tests/skcipher-test-template.h
index 6053bc407c001..e1ff8fdaef985 100644
--- a/lib/crypto/tests/skcipher-test-template.h
+++ b/lib/crypto/tests/skcipher-test-template.h
@@ -570,6 +570,106 @@ static void test_skcipher_incremental(struct kunit *test)
 	}
 }
 
+static void skcipher_check_split(struct kunit *test,
+				 const struct SKCIPHER_KEY *key, const u8 *pt,
+				 const u8 *ct, u8 *out, size_t data_len,
+				 size_t split, const u8 *orig_iv,
+				 const u8 *next_iv_enc, const u8 *next_iv_dec)
+{
+	const bool check_iv = skcipher_is_next_iv_defined(data_len);
+	u8 iv[SKCIPHER_IV_BUF_SIZE];
+
+	memset(out, 0, data_len);
+	skcipher_copy_iv(iv, orig_iv);
+	SKCIPHER_ENCRYPT(out, pt, split, iv, key, false);
+	SKCIPHER_ENCRYPT(&out[split], &pt[split], data_len - split, iv, key,
+			 true);
+	KUNIT_ASSERT_MEMEQ_MSG(test, ct, out, data_len,
+			       "Wrong ciphertext with data_len=%zu split=%zu",
+			       data_len, split);
+	if (check_iv)
+		KUNIT_ASSERT_MEMEQ_MSG(
+			test, next_iv_enc, iv, SKCIPHER_IV_LEN,
+			"Wrong next IV after encryption with data_len=%zu split=%zu",
+			data_len, split);
+
+	memset(out, 0, data_len);
+	skcipher_copy_iv(iv, orig_iv);
+	SKCIPHER_DECRYPT(out, ct, split, iv, key, false);
+	SKCIPHER_DECRYPT(&out[split], &ct[split], data_len - split, iv, key,
+			 true);
+	KUNIT_ASSERT_MEMEQ_MSG(test, pt, out, data_len,
+			       "Wrong plaintext with data_len=%zu split=%zu",
+			       data_len, split);
+	if (check_iv)
+		KUNIT_ASSERT_MEMEQ_MSG(
+			test, next_iv_dec, iv, SKCIPHER_IV_LEN,
+			"Wrong next IV after decryption with data_len=%zu split=%zu",
+			data_len, split);
+}
+
+/*
+ * Test incremental encryption and decryption with long updates up to 64 KiB,
+ * focusing on common SIMD chunk boundaries of 4 KiB and 32 KiB.  Each length is
+ * tested after a minimal non-final prefix and, when aligned, before a minimal
+ * suffix.  Exact-size guarded buffers are used to detect overruns.
+ */
+static void test_skcipher_incremental_long(struct kunit *test)
+{
+	static const size_t lens[] = {
+		4080,  4095,  4096,  4097,  4112,  16384, 32752,
+		32767, 32768, 32769, 32784, 65520, 65535, 65536,
+	};
+	const size_t prefix_len =
+		max(SKCIPHER_MIN_DATA_LEN, SKCIPHER_NONFINAL_DATA_LEN_ALIGN);
+	const size_t max_len = prefix_len + 65536;
+	const struct skcipher_test_keys *keys = skcipher_alloc_test_keys(test);
+	const u8 *pt_end = alloc_guarded_rand_buf(test, max_len) + max_len;
+	u8 *ct_end = alloc_guarded_buf(test, max_len) + max_len;
+	u8 *out_end = alloc_guarded_buf(test, max_len) + max_len;
+	u8 orig_iv[SKCIPHER_IV_BUF_SIZE];
+	u8 next_iv_enc[SKCIPHER_IV_BUF_SIZE];
+	u8 next_iv_dec[SKCIPHER_IV_BUF_SIZE];
+
+	for (size_t i = 0; i < ARRAY_SIZE(lens); i++) {
+		const size_t len = lens[i];
+		const size_t data_len = prefix_len + len;
+		const struct SKCIPHER_KEY *key = skcipher_pick_key(keys, i);
+		const u8 *pt;
+		u8 *ct, *out;
+
+		if (!skcipher_is_data_len_valid(len))
+			continue;
+
+		KUNIT_ASSERT_LE(test, data_len, max_len);
+		pt = pt_end - data_len;
+		ct = ct_end - data_len;
+		out = out_end - data_len;
+
+		rand_bytes(orig_iv, sizeof(orig_iv));
+
+		/* Compute the expected results using one-shot en/decryption. */
+		memset(ct, 0, data_len);
+		skcipher_copy_iv(next_iv_enc, orig_iv);
+		SKCIPHER_ENCRYPT(ct, pt, data_len, next_iv_enc, key, false);
+		memset(out, 0, data_len);
+		skcipher_copy_iv(next_iv_dec, orig_iv);
+		SKCIPHER_DECRYPT(out, ct, data_len, next_iv_dec, key, false);
+		KUNIT_ASSERT_MEMEQ_MSG(
+			test, pt, out, data_len,
+			"Decryption didn't invert encryption; data_len=%zu",
+			data_len);
+
+		skcipher_check_split(test, key, pt, ct, out, data_len,
+				     prefix_len, orig_iv, next_iv_enc,
+				     next_iv_dec);
+		if (len % SKCIPHER_NONFINAL_DATA_LEN_ALIGN == 0)
+			skcipher_check_split(test, key, pt, ct, out, data_len,
+					     len, orig_iv, next_iv_enc,
+					     next_iv_dec);
+	}
+}
+
 static void skcipher_check_all_splits(struct kunit *test,
 				      const struct SKCIPHER_KEY *key,
 				      const u8 *pt, u8 *ct, u8 *out,
@@ -578,13 +678,10 @@ static void skcipher_check_all_splits(struct kunit *test,
 	u8 orig_iv[SKCIPHER_IV_BUF_SIZE];
 	u8 next_iv_enc[SKCIPHER_IV_BUF_SIZE];
 	u8 next_iv_dec[SKCIPHER_IV_BUF_SIZE];
-	u8 iv[SKCIPHER_IV_BUF_SIZE];
 
 	rand_bytes(orig_iv, sizeof(orig_iv));
 
 	for (size_t data_len = 0; data_len <= max_data_len; data_len++) {
-		bool check_iv = skcipher_is_next_iv_defined(data_len);
-
 		if (!skcipher_is_data_len_valid(data_len))
 			continue;
 
@@ -597,35 +694,10 @@ static void skcipher_check_all_splits(struct kunit *test,
 
 		for (size_t split = SKCIPHER_MIN_DATA_LEN;
 		     split + SKCIPHER_MIN_DATA_LEN <= data_len;
-		     split += SKCIPHER_NONFINAL_DATA_LEN_ALIGN) {
-			skcipher_copy_iv(iv, orig_iv);
-			SKCIPHER_ENCRYPT(out, pt, split, iv, key, false);
-			SKCIPHER_ENCRYPT(&out[split], &pt[split],
-					 data_len - split, iv, key, true);
-			KUNIT_ASSERT_MEMEQ_MSG(
-				test, ct, out, data_len,
-				"Wrong ciphertext with data_len=%zu split=%zu",
-				data_len, split);
-			if (check_iv)
-				KUNIT_ASSERT_MEMEQ_MSG(
-					test, next_iv_enc, iv, SKCIPHER_IV_LEN,
-					"Wrong next IV after encryption with data_len=%zu split=%zu",
-					data_len, split);
-
-			skcipher_copy_iv(iv, orig_iv);
-			SKCIPHER_DECRYPT(out, ct, split, iv, key, false);
-			SKCIPHER_DECRYPT(&out[split], &ct[split],
-					 data_len - split, iv, key, true);
-			KUNIT_ASSERT_MEMEQ_MSG(
-				test, pt, out, data_len,
-				"Wrong plaintext with data_len=%zu split=%zu",
-				data_len, split);
-			if (check_iv)
-				KUNIT_ASSERT_MEMEQ_MSG(
-					test, next_iv_dec, iv, SKCIPHER_IV_LEN,
-					"Wrong next IV after decryption with data_len=%zu split=%zu",
-					data_len, split);
-		}
+		     split += SKCIPHER_NONFINAL_DATA_LEN_ALIGN)
+			skcipher_check_split(test, key, pt, ct, out, data_len,
+					     split, orig_iv, next_iv_enc,
+					     next_iv_dec);
 	}
 }
 
@@ -1223,6 +1295,7 @@ static void benchmark_skcipher(struct kunit *test)
 #ifdef SKCIPHER_INCREMENTAL
 #define SKCIPHER_INCREMENTAL_KUNIT_CASES			\
 	KUNIT_CASE(test_skcipher_incremental),			\
+	KUNIT_CASE(test_skcipher_incremental_long),		\
 	KUNIT_CASE(test_skcipher_incremental_all_splits),
 #else
 #define SKCIPHER_INCREMENTAL_KUNIT_CASES
-- 
2.98.0


