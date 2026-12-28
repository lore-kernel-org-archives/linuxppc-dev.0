Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B2EC606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 18:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGYduiPp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyl7c631Rz2y1F;
	Tue, 29 Dec 2026 05:22:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798482172;
	cv=none; b=Lewuq6pdYWFoSBSXL5JsIrAR42RCvpRbL7hkhaWKUarfNmmTp2+B3M73o9Ex6JSZQSx1vbq1aoBOzu458DZEbJvdcUsCzRqmX0KZUUq4fjjxmPdzV2ymeWOm5H67V8fUI06IXpKt+Yi/LzpEzDV22htKRUu0fg/gJVpdNEMD08Uc4CzdgfwjUdts6JMJo7PB8dg/2wK/ddj0ymRALfME1Frjkh6qLVFlNGsBGaQf9R97Js3UFrkVBWJx+mZW5l1zDdTwDGak5qk1CnHft3dhpmO5pVylD+/RH4UYjLsY61SlPWNAG3BUV+f6i90awd3UZ8iDWtLCXYcGlpN7JRJxOw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798482172; c=relaxed/relaxed;
	bh=9t2Um6VLcyMlp6bOUyhX98U8doWxjrUJ4vB3iadrd/k=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Uc74fexiDPY7W13ku/a9EP6aIJg0VmojZAvFCoSLAIqOF2TkQk1sCNtGbzxuUHIIKUDf3OQlhXABSfWtqEl1Au8iLGZ4HyrLZu7JjNg+M8MZpo4qo6CPr2wCm8N7DFjqF5OD+nxuNt4Q/uYJyjUDBRjvEq/Bp8VVl5qvDweDy33FIfQjEaBK0uWohKGDBo+touep4B467x0YPFgGHSNTifiBXmCbyuq0EMtTrCDBJIOe/6V8bbskBFwjLaBO+XdlBDWyZdmfV85LW++TWC1Kvxx2WJKIvGBUFaZ8TX4WBuDSjnFMZS8W1tWa8tQloS7MX5OXt9kAuFFwKkDovvQyRg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGYduiPp; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGYduiPp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyl7b3yymz2xrC
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 05:22:51 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CC89F4398D;
	Mon, 28 Dec 2026 18:22:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83BA61F000D9;
	Mon, 28 Dec 2026 18:22:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482168;
	bh=9t2Um6VLcyMlp6bOUyhX98U8doWxjrUJ4vB3iadrd/k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QGYduiPp22IyvR+0uQ3yejt56Qc70EAhq1TAQZ1a0OvhjA5Ei4a4XFhr00WvTitDs
	 lpjFNuGpF9JhFqT7hDfBcIHxdYqfNDJI7EffLmDXyK7eryxbiQW82jwR5mv7NRQ1ed
	 XxaerOm1KI9jNCb+1+q87Sr+/FyBn6MrdA9V/OPSQO4m53NNq3bAQ07gT92E4lC1Kc
	 gFejtI+dYLHFFmQjv7cnCvk9t4KXFC1a2GGNq49Yine+Q9M4fv2+lGIZ5XUQ21Up2h
	 TBfjqKMdEXWMkUEBkgh3SbL713lAgY6XwOS7uKgDC5ttxsjbnWm+3ZwJqLCg+4yfKW
	 ZEZw8WR8iWd1w==
Date: Mon, 28 Dec 2026 10:22:47 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linuxppc-dev@lists.ozlabs.org, stable@vger.kernel.org
Subject: Re: [PATCH] crypto: powerpc/p10-aes-gcm - Avoid TOC-relative loads
 in assembly
Message-ID: <20261228182247.GB2550@sol>
References: <20261227193213.75229-1-ebiggers@kernel.org>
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
In-Reply-To: <20261227193213.75229-1-ebiggers@kernel.org>
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 11:32:13AM -0800, Eric Biggers wrote:
> aes-gcm-p10.S loads the vpermxor control vector 'permx' using
> TOC-relative relocations permx@toc@ha and permx@toc@l against r2.  This
> is broken when CONFIG_PPC_KERNEL_PCREL=y:
> 
> - When built as a module, loading aes-gcm-p10-crypto.ko fails with
>   -ENOEXEC because arch/powerpc/kernel/module_64.c omits R_PPC64_TOC16*
>   relocation handling.
> 
> - When built into vmlinux, the linker resolves the relocations, but r2
>   is no longer a TOC pointer.  The kernel poisons r2 with -1 at boot and
>   exception entry, and C code may use it as a caller-saved register.  So
>   an AES-GCM call with cryptlen >= 64 reads from a bogus address,
>   typically causing a kernel page fault or loading garbage data.
> 
> This went unnoticed because CONFIG_PPC_KERNEL_PCREL defaults to n and
> requires CONFIG_POWER10_CPU=y, whereas distro kernels typically target
> POWER8 or POWER9.
> 
> Replace the TOC-relative loads with PC-relative loads using 'bcl 20, 31,
> $+4', preserving LR in gcm_update where SAVE_REGS is not used.  Also
> drop the mismatched SYM_DATA_START_LOCAL(PERMX) / SYM_DATA_END(permx)
> wrappers and rename permx to the local label .Lpermx.
> 
> Tested in QEMU with CONFIG_POWER10_CPU=y and CONFIG_PPC_KERNEL_PCREL=y.
> 
> Fixes: 7aa747edcb26 ("crypto: powerpc/p10-aes-gcm - Re-write AES/GCM stitched implementation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
> 
> This patch is targeting libcrypto-fixes.

Applied to libcrypto-fixes.

Reviews/acks appreciated!

- Eric

