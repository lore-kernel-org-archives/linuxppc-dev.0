Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289D4606A684
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 18:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsPIzHX0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrbR46kqfz3bsY;
	Sat, 19 Dec 2026 05:14:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797617696;
	cv=none; b=UWsmeMKRvJUw99n2NWIFVYOpw8misL+43JfeFNWNiUV8oearwaLcronWCMAs2PsqdG/I1GBByGVfR4kyTWlJ3vi7cumnksHWWlKsLGwiKEo8jTIAheVu31OUcpKz+oMj88GbkPcjxkheYGP/YpD53xBUF/+2rYtXRB7vSE4AiL4GwWDWnJcWj2UN9n4LaV+6YUL+hKf87v44A9VNLXBQPAzgGUbCz27IzD0vCLoum+MNnRSt9QrQKwc9KRPSFZmfgV7qhUhH8OdOayRkzAxX66Fa2Pmgjyh4TK7WfiU3oZdOyBd8f86DFSQ+XPwrUk4e1djjuhunVc+jj/Lj5L1zSw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797617696; c=relaxed/relaxed;
	bh=sqnor/r/XpRsTHgHPWtlop0igk3JiIOZNYpr+gA4B/c=;
	h=Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition; b=d/CyzQOCDJ41fcZ9p4tgbK0aBejpb+iesvYY66GzdH5PFEFxBKUkBQIPv2G6ivFShikS6LLsnxpCZjyIrWz74M5lNQ8Ui/ilq1ZwdLzJ2OHMI/NM0tbLwsEGWBFxGj0iPY+gKsR8UFMypSPT5QSAKb75F4ulIMjooWWIDS6+20VSIdKCUUHaOKYQp8sU9ePobNk4tpVycNBe0Nah6rbTmbJhdXYJlWIQDIHtBC2UQ5/krrPOidqj8jHzy7JN216bH+BgKvUv5cmx65neKmxbKBm9yg/OjjNqRPAUl03Rt98UZs48EALF48thpmhePAPmNKPXWlp7U+vnAXTAM+nagA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsPIzHX0; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=kees@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsPIzHX0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=kees@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrbR41nH9z3bsR
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 05:14:56 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 36A6F62CB5;
	Fri, 18 Dec 2026 18:14:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4D511F000DB;
	Fri, 18 Dec 2026 18:14:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617693;
	bh=sqnor/r/XpRsTHgHPWtlop0igk3JiIOZNYpr+gA4B/c=;
	h=Date:From:To:Cc:Subject;
	b=nsPIzHX0SC2J3Q4CFlRRae709YPhLoeyTMbakW8sdBMjFAamE4HtklhFZMGL8p0kK
	 VixtPiwqm8JraNRh/lmssYcaXfHtDG0nfuyd8MMcZJDJRbV4sklaBpohgKAhrxYIwP
	 O+tkyQuLGxGYYzN2F++stfzluScZkIa0+MgLY0hpNAToKDpd6gtDKcSJkzdlmYFt5Q
	 uMgMnsFuDiXVIYgVZksD5A+Y+y4fCYYd/trSTgrGNHvPdtwQHLduAa28nmAZ8pFcCx
	 6vYYAnUnF7KesPJT0y6VbeSwObkEw28cXtoTxz3fPVKOZs6IArmwaEsYB9n5PcyL+3
	 xOFWQBs7twj3A==
Date: Fri, 18 Dec 2026 10:14:53 -0800
From: Kees Cook <kees@kernel.org>
To: Erhard Furtner <erhard_f@mailbox.org>
Cc: Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org,
	linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] kunit/fortify: Fix the known sizes test on big-endian
Message-ID: <20261217103148.2607681-1-kees@kernel.org>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fortify_test_known_sizes() always fails on big-endian with GCC 10 and
later, because __compiletime_strlen(stack) is SIZE_MAX instead of 5.
There, GCC finds a byte of an initialized array at compile time only if
fewer than 64 bytes follow it, so __builtin_constant_p() is false for
the first byte of this 80-byte array. Fortify still checks strings in
such arrays at run time.

Reduce the array to 64 bytes, the largest size that works.

Tested under QEMU on 32-bit PowerPC with GCC 14.2 and on s390 with
GCC 13.3: the test fails without this change, and passes with it.

Diagnosed and fixed with an LLM's help.

Reported-by: Erhard Furtner <erhard_f@mailbox.org>
Closes: https://lore.kernel.org/all/f45fd960-335c-4761-9590-ff8eccb62e9a@mailbox.org/
Fixes: 416cf1f4d91bf ("kunit/fortify: Expand testing of __compiletime_strlen()")
Signed-off-by: Kees Cook <kees@kernel.org>
---
For whoever wants to look at GCC's side, this is enough:

  void g(int, unsigned long);
  void f(void)
  {
	char s[65] = "Test!";
	g(__builtin_constant_p(s[0]), __builtin_strlen(s));
  }

At -O2, the first argument is 0 on big-endian, and 1 on little-endian or
with s[64]. vn_reference_lookup_3() only encodes 64 bytes of the string.

 lib/tests/fortify_kunit.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/tests/fortify_kunit.c b/lib/tests/fortify_kunit.c
index 413cdbf3dc0da..c9a9a08f79844 100644
--- a/lib/tests/fortify_kunit.c
+++ b/lib/tests/fortify_kunit.c
@@ -84,7 +84,11 @@ void fortify_add_kunit_error(int write)
 
 static void fortify_test_known_sizes(struct kunit *test)
 {
-	char stack[80] = "Test!";
+	/*
+	 * On big-endian, GCC 10 and later can't find the string's length
+	 * at compile time if the array is larger than 64 bytes.
+	 */
+	char stack[64] = "Test!";
 
 	KUNIT_EXPECT_FALSE(test, __is_constexpr(__builtin_strlen(stack)));
 	KUNIT_EXPECT_EQ(test, __compiletime_strlen(stack), 5);

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2

