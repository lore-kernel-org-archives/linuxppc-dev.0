Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170A5606A335
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 23:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTc2ux8T
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jysYy5qqLz3bb2;
	Tue, 29 Dec 2026 10:12:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798499558;
	cv=none; b=dEYOfw4puyxBfQqO5yyHXWSIxMners4Es2c2Zk3Vvynhqz7/RiGq2QqBf7xck7rzeMZ2oY+CbsDD3I00/nyFlp2bRg2KB1FQqt2SUOKVDIqHySXAuIaVk0yDF7V8GYbV1T4jpn51CHwC/8is8cZ8e0xG75L02PQrK7DXZJwWRph2gKlCj1DkWSBhFZDnCeiud8BKTcKQj1IaxOAsq43K4Vt6H1hK3xM4E8Sv3ba2DHSnhJc4zoOsJAHxGS5w6sNBiixQ5KSjlzfrLkpxWKfEOtLhrUKD3VJWYvk+vtW1OUwiJhkLY5VXyIWLk5LEdC6H3jlCKJCyyBFImn3AuiGt/A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798499558; c=relaxed/relaxed;
	bh=xas/TH0po9sctbBobOJZ+lZ53WFkBsoo26+cBNhrWug=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=fD/bS5czh6Sq35YdR1XsNYY4Vz+nTjf2QvWU4WxwbuWcHe91W5H1cMJwjdZmpR3joP+bltigAFXUcWd8L/R5/mP1RFZu+pq+tewQbSv5rP1XIuen5ukTn0W1JhFdFXVyKTIyvKavsLmvXgnrRkPXd6eNpOGEsXTQPsmzb/kstLqNNUWerojJ0HFCpa1oT3pzFryngCLOZgSAg+ph4fHCwc8EWLoxqAoVutpPMQGY9JQ9+5pk3qMOd4Ys33dkcNS4Qq7+UNWV4ocQYzjNoX9MOjNdT7fpQn56OxwKH/mXTKrRb44vHD3lUlGpmX41Z1pEvjHWC3AixPpiYrQxfstc4w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTc2ux8T; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTc2ux8T;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jysYx75Fbz3bZm
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 10:12:37 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1A67B61228;
	Mon, 28 Dec 2026 23:12:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46C5B1F000DA;
	Mon, 28 Dec 2026 23:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499555;
	bh=xas/TH0po9sctbBobOJZ+lZ53WFkBsoo26+cBNhrWug=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OTc2ux8T94xtTYXoYBIoMnQKfD7xdfGnjjzH4tgpSgKQeNBYLBbFXIiwyxl9KAZ7B
	 oP4mfVnaR3MlpLENwPYUnkBMOzf7jnAXUTPcP7gf7hBADE2u583n2/GmvydZ5kP9sU
	 de6hRtxyrFeoPodlXn2VxtBSXO4FlmaDWfN9AfcLaaSvVeF/uAGejdC3xLTdFP0nT7
	 JAuDTWHkqoDrwiPFQJ06cWzwQKBRcvDe7UVe1oGQlucgbIlRxxDqnrY05g4F34e0RY
	 dwKqS3z4plvtrIJHar/30vW3fwdiCxbkvmkAbX+muCq4wl1iLcoV9ZRqptUus8DMG1
	 FD28CGIhMNKdQ==
Date: Mon, 28 Dec 2026 15:12:28 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	=?us-ascii?B?PT9VVEYtOD9xP0JyZW5vPTIwTGVpdD1DMz1BM28/PQ==?= <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: Re: [PATCH 00/40] Migrate remaining arch-optimized AES modes into
 lib/crypto/
Message-ID: <20261228231228.GL2550@sol>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <sashiko-outbox-290954@kernel.org>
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
In-Reply-To: <sashiko-outbox-290954@kernel.org>
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 10:43:19PM +0000, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 40-patch series:
> 
> - Patches 2-7, 10-12, 14, 17-20, 27-32, and 36-39: no issues found.
> - Patch 1 ("crypto: aes - Prioritize library modes over template..."): 2
>   potential issues (1 Medium, 1 Low)
> - Patch 8 ("crypto: arm64/aes-neonbs - Use 32-bit registers for..."): 1
>   potential issue (1 Low)
> - Patch 9 ("crypto: arm64/ghash-ce - Use 32-bit register for 'in..."): 1
>   potential issue (1 Low)
> - Patch 13 ("lib/crypto: arm64/aes-cbc: Migrate optimized code in..."):
>   2 potential issues (1 Medium, 1 Low)
> - Patch 15 ("lib/crypto: arm64/aes-xts: Migrate optimized code in..."):
>   1 potential issue (1 Medium)
> - Patch 16 ("lib/crypto: arm64/aes-ccm: Migrate optimized code in..."):
>   1 potential issue (1 Medium)
> - Patch 21 ("lib/crypto: arm/aes-ecb: Migrate optimized code into..."):
>   1 potential issue (1 Medium)
> - Patch 22 ("lib/crypto: arm/aes-cbc: Migrate optimized code into..."):
>   1 potential issue (1 Medium)
> - Patch 23 ("lib/crypto: arm/aes-ctr: Migrate optimized code into..."):
>   1 potential issue (1 Medium)
> - Patch 24 ("lib/crypto: arm/aes-xts: Migrate optimized code into..."):
>   2 potential issues (1 Medium, 1 Low)
> - Patch 25 ("lib/crypto: arm/gf128hash: Add 64-bit PMULL accelera..."):
>   1 potential issue (1 Low)
> - Patch 26 ("lib/crypto: arm/aes-gcm: Migrate optimized code into..."):
>   2 potential issues (1 Medium, 1 Low)
> - Patch 33 ("lib/crypto: powerpc/aes-ecb: Migrate optimized code..."): 1
>   potential issue (1 Medium)
> - Patch 34 ("lib/crypto: powerpc/aes-cbc: Migrate optimized code..."): 3
>   potential issues (1 High, 2 Medium)
> - Patch 35 ("lib/crypto: powerpc/aes-ctr: Migrate optimized code..."): 1
>   potential issue (1 Medium)
> - Patch 40 ("crypto: aes - Drop obsolete per-architecture priorit..."):
>   1 potential issue (1 Medium)
> 
> Detailed reviews have been sent as separate replies to patches 1, 8, 9,
> 13, 15, 16, 21-26, 33-35, and 40.

11 of the 21 findings are for the static algorithm priorities, which are
intentional and fix a lot of cases where drivers/crypto/ was incorrectly
overriding working and faster code.  It can be revisited if needed, but
for the already-migrated code it's been working well so far.  Sashiko
also often overlooks cases where drivers/crypto/ couldn't have been used
anyway, for various reasons like incompatible flags or algorithms.

The rest is mostly a combination of known low-impact tradeoffs and some
minor things that are worth fixing (though some belong as follow-ups).

powerpc not supporting VSX in softirq context is a pre-existing issue in
the kernel's powerpc support.

The powerpc AES-CBC alignment finding, which was the only High finding,
is the only really interesting one.  It looks to be a pre-existing bug
that affects OpenSSL too, and it's well-hidden from the tests...  If it
needs fixing, which it probably does, it will be a separate bugfix.

- Eric

