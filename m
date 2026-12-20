Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B143606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 22:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=DcyrAYkt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jswvh5Mtjz2yRC;
	Mon, 21 Dec 2026 09:25:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:67c:2050:0:465::102"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797805552;
	cv=none; b=XXv1jqdRirOdQQ7NYi9HVVT4UXQkfS/DEgUNO5RWcPlgRJ+GFlJ9MOzzj9AU2MyCu2XxXkdMGP+JGIsqr2T4XolpXslt1GKtHCiC56zzTfjom2UdIjOyz1u5ONICv2G3jJsIsZESxHjbGmmCsWeujIBwWjPJxfBf9GCg3d+zzTge8timq7gX0WC+0GSileqD0woJ8KedV3ndaYedQVYKxATDDNCbTwO5m7T8AD8vD+s9DAcRbG2o9MgfuqE/BGeVLpeCIrX3eBKsetRCxWpXC25CXp27Kh0zs8pYNvd8CwDVVTQxZJhc2Cj1sG2RANUnbH92QyywZR/sijROCD6RCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797805552; c=relaxed/relaxed;
	bh=wKCnBArGTzvkJiOU/2YbNrLsXrUqp96aQFOcQRBJU3Y=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=Sfy4U1Evsh3VtFTtlnGuivQ6qnJBfE4K5PPnUE0LqMoj31BmhN0LQQNXrD5bE1LH7ewMPBJ1mrVsj6leVArqJar0raK5QPi2tXw9RUiz6XPzn4x1aS7tj1kNK9EQroMjmhNGWFFX+Bs86xleEd8TS59rTnTAzDN1r/MuVULsYluyI9E8z8V0SUXHxb5zjYpPpSe3PPkfMCMBDZ9luXmDK9n70Z1YHPFi82ZWM5DKMJAHFL6o81qWQ9Uu5iYN8Hbc+bS5l8EtcnQsoFGGyUSxZb7d+sPzPoDa8dXMrBPVYLysPlmwmDlw/drOviPN84l9LwpvDhkjROyeW4ICbdfcDw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org; dkim=pass (2048-bit key; secure) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=DcyrAYkt; dkim-atps=neutral; spf=pass (client-ip=2001:67c:2050:0:465::102; helo=mout-p-102.mailbox.org; envelope-from=erhard_f@mailbox.org; receiver=lists.ozlabs.org) smtp.mailfrom=mailbox.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=DcyrAYkt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mailbox.org (client-ip=2001:67c:2050:0:465::102; helo=mout-p-102.mailbox.org; envelope-from=erhard_f@mailbox.org; receiver=lists.ozlabs.org)
X-Greylist: delayed 534 seconds by postgrey-1.37 at boromir; Mon, 21 Dec 2026 09:25:50 AEDT
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [IPv6:2001:67c:2050:0:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bit raw public key) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jswvf05pyz2yR1
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 09:25:49 +1100 (AEDT)
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jswj82W3JzKs5l;
	Sun, 20 Dec 2026 23:16:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797805004;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wKCnBArGTzvkJiOU/2YbNrLsXrUqp96aQFOcQRBJU3Y=;
	b=DcyrAYktqbMNljVXuBFsn5NHMDUQXYAIYU0aanixjij3wXBcyBU/RXRsxEOyBtrW+eS9FW
	XwoQqc0OAzJ4/hUOC2oNe8ukPVcpJwLOiNHRvk02bcvE2Dkt1pJdWFou/q6dhOMdPBYwxX
	568AtSjdNLpP3V1jKYU5+bm1QAtpUAydjPvcRygOpCSm5i9nNjZtV6DONI1ECX7AJbNkaO
	pGpehMWBKpRjQI+j7783v/VUJTkXZyCBwpZhAzEAHTOlTbCL4R+A2Kx0z2mHX9j84kly/I
	1lVwvesccUp06Q7JlnQvaSKGZrB5dDFxlz5XHyyWK9uLD61vHsu7RG2PtyZ9AA==
Message-ID: <70ea925f-2f64-44c9-81ec-5847253b6148@mailbox.org>
Date: Sun, 20 Dec 2026 23:16:42 +0100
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] kunit/fortify: Fix the known sizes test on big-endian
To: Kees Cook <kees@kernel.org>
Cc: Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org,
 linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217103148.2607681-1-kees@kernel.org>
Content-Language: en-US, de-DE
From: Erhard Furtner <erhard_f@mailbox.org>
In-Reply-To: <20261217103148.2607681-1-kees@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: ajsayd53prd6wn41bgkfcupz9ihic38r
X-MBO-RS-ID: 1822070f042cbf00bcd
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,TRACKER_ID,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 19:14, Kees Cook wrote:
> fortify_test_known_sizes() always fails on big-endian with GCC 10 and
> later, because __compiletime_strlen(stack) is SIZE_MAX instead of 5.
> There, GCC finds a byte of an initialized array at compile time only if
> fewer than 64 bytes follow it, so __builtin_constant_p() is false for
> the first byte of this 80-byte array. Fortify still checks strings in
> such arrays at run time.
> 
> Reduce the array to 64 bytes, the largest size that works.
> 
> Tested under QEMU on 32-bit PowerPC with GCC 14.2 and on s390 with
> GCC 13.3: the test fails without this change, and passes with it.
> 
> Diagnosed and fixed with an LLM's help.
> 
> Reported-by: Erhard Furtner <erhard_f@mailbox.org>
> Closes: https://lore.kernel.org/all/f45fd960-335c-4761-9590-ff8eccb62e9a@mailbox.org/
> Fixes: 416cf1f4d91bf ("kunit/fortify: Expand testing of __compiletime_strlen()")
> Signed-off-by: Kees Cook <kees@kernel.org>
> ---
> For whoever wants to look at GCC's side, this is enough:
> 
>    void g(int, unsigned long);
>    void f(void)
>    {
> 	char s[65] = "Test!";
> 	g(__builtin_constant_p(s[0]), __builtin_strlen(s));
>    }
> 
> At -O2, the first argument is 0 on big-endian, and 1 on little-endian or
> with s[64]. vn_reference_lookup_3() only encodes 64 bytes of the string.
> 
>   lib/tests/fortify_kunit.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/lib/tests/fortify_kunit.c b/lib/tests/fortify_kunit.c
> index 413cdbf3dc0da..c9a9a08f79844 100644
> --- a/lib/tests/fortify_kunit.c
> +++ b/lib/tests/fortify_kunit.c
> @@ -84,7 +84,11 @@ void fortify_add_kunit_error(int write)
>   
>   static void fortify_test_known_sizes(struct kunit *test)
>   {
> -	char stack[80] = "Test!";
> +	/*
> +	 * On big-endian, GCC 10 and later can't find the string's length
> +	 * at compile time if the array is larger than 64 bytes.
> +	 */
> +	char stack[64] = "Test!";
>   
>   	KUNIT_EXPECT_FALSE(test, __is_constexpr(__builtin_strlen(stack)));
>   	KUNIT_EXPECT_EQ(test, __compiletime_strlen(stack), 5);
> 
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2

Patch applied on top of v7.4 fixes the issue on my G4 (Gentoo Linux, GCC 
16.2). Thanks!

The issue does not show up when the kernel is built with CLANG 23.1.

Regards,
Erhard

