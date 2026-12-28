Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FBC606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 18:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YA5DUmRC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyl850TPPz2yRc;
	Tue, 29 Dec 2026 05:23:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798482197;
	cv=none; b=NYF5+pzTrzLbuRyQBkENFFtGFG9cggMrv0J89Mt1O0pUbhuOrZtN0sOzDvn7QogbX6rKAKXUkLsKEDZQXHnP4odREGqJPEXi8+OhUkRJqMM5l3D9LmLTuRNtjjpkRY7UPRCuSJRiWt+OGInjLQCvz+Q/u1UPw2EZJFyg71vr3Bv7t46vg0nip2M76ShTOgkrB1rXHmP84l2t8QDbYKO/98HoAwDrfR+sKsKsO13ikQ0KmDs1015HqAwXEHJjYjD/vbQBDNgEUkWxFgbREA8+QBy8e8fKITtVsWbUqySJajDzVTKQf8EK6lX1u01F4xtHfKEyO+VNbERBe2hnuyJzaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798482197; c=relaxed/relaxed;
	bh=o5iZldjBPI6AHimgy15uQB6SZ330jJqCy6Jq4/oRJno=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=KDq8wyajiJzy31i/VC7Gi69dh0yaKy1aI7/fkjOL20kzjoKqdzAbq5BkMnyD2klA7ozbhsNl149k5ICUTfTSBDT7Tc9b5RbzLFBtxXZT+/0U2spWdThDZ4kaT/oKdYBhjy9pcgDKNHwYJdZmRPf1iakvFet5oSpCPHYcedMCnVgH/oKFUZb3/wv71yg6C9CqYWP9TSlGeabNR4UK/wlR8Pe2hLXWMzCVtzW8ytBvUBR3HszvJPJjL5xvSTpiHjNIL2RJZBUjqiLYb92tpoLH87ujgxMy8eTasIxyv64LyNegH18LFGOiWulzc/diyUcyUc0LfRT3J6EIV+ec5B6KDg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YA5DUmRC; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YA5DUmRC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyl843v5Pz2y1F
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 05:23:16 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 09B6940263;
	Mon, 28 Dec 2026 18:23:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B46271F000D9;
	Mon, 28 Dec 2026 18:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482194;
	bh=o5iZldjBPI6AHimgy15uQB6SZ330jJqCy6Jq4/oRJno=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YA5DUmRCUQSziUo0IgMfAhPL5Ihr+WCppPRbDKudtHiwUyrwcGsIcP57wc3yeK76M
	 tEwrdwESCGUjXjfNy71Pdx6prnRkO6r05NJ1oqpwNVSaufI4Gn7TFMCTtE/ojEGRKU
	 0F7XHAoTnDMl2ps5hNE8RzJFI1bxGjD6xlEdRZwPe8Ow0D7jLVJRjYap0IY/Xs81CF
	 ol5nmNq3PEKQJALvFZWevk16uFtHVsV0Xrn/ryFzjF4Blu/VHDav7MPCY1xv1gQhEw
	 al9JjXhciO/Qx1LRFf2XAhkVNZE0FKJb3W5tefZOag7sR05qZ/3p7IIP4J8ZqsgzSQ
	 XCrqMSeeIvONw==
Date: Mon, 28 Dec 2026 10:23:13 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linuxppc-dev@lists.ozlabs.org, stable@vger.kernel.org
Subject: Re: [PATCH] lib/crypto: powerpc/chacha: Avoid TOC-relative loads in
 assembly
Message-ID: <20261228182313.GC2550@sol>
References: <20261227193351.75442-1-ebiggers@kernel.org>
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
In-Reply-To: <20261227193351.75442-1-ebiggers@kernel.org>
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 11:33:51AM -0800, Eric Biggers wrote:
> chacha-p10le-8x.S loads the vpermxor control vectors 'permx' using
> TOC-relative relocations permx@toc@ha and permx@toc@l against r2.  This
> is broken when CONFIG_PPC_KERNEL_PCREL=y:
> 
> - When built as a module, loading libchacha.ko fails with -ENOEXEC
>   because arch/powerpc/kernel/module_64.c omits R_PPC64_TOC16*
>   relocation handling.
> 
> - When built into vmlinux, the linker resolves the relocations, but r2
>   is no longer a TOC pointer.  The kernel poisons r2 with -1 at boot and
>   exception entry, and C code may use it as a caller-saved register.  So
>   a ChaCha call with len >= 256 reads from a bogus address, typically
>   causing a kernel page fault or loading garbage data.
> 
> This went unnoticed because CONFIG_PPC_KERNEL_PCREL defaults to n and
> requires CONFIG_POWER10_CPU=y, whereas distro kernels typically target
> POWER8 or POWER9.
> 
> Replace the TOC-relative loads with PC-relative loads using 'bcl 20, 31,
> $+4'.  LR has already been saved by SAVE_REGS at both call sites.  Also
> drop the SYM_DATA_START_LOCAL(PERMX) / SYM_DATA_END(PERMX) wrappers and
> rename permx to the local label .Lpermx.
> 
> Tested in QEMU with CONFIG_POWER10_CPU=y and CONFIG_PPC_KERNEL_PCREL=y.
> 
> Fixes: 62d9e4750655 ("crypto: chacha20-p10 - An optimized Chacha20 implementation with 8-way unrolling for ppc64le")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
> 
> This patch is targeting libcrypto-fixes.

Applied to libcrypto-fixes.

Reviews/acks appreciated!

- Eric

