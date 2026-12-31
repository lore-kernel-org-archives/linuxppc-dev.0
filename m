Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A81606A31F
	for <linuxppc-dev@archiver.kernel.org>; Thu, 31 Dec 2026 00:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PacP/6U7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k06hg6rMfz2ySm;
	Thu, 31 Dec 2026 11:07:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798675667;
	cv=none; b=TYkSoWl0kw36SnklZ7p6TAI1qzNazbfplYDYF9NObyV+NJOqyeYM+w2t6U/lH2c1e3k91DTlmoOgcgCkIqwPOwP3HQVvqALrMZBGtSCU1DU+ArdaBXDWgHOX39zKbyHNqvCYE1Dw2qL6JUPZ3H1ulUwzuuk5cRgoiE8RPnbLkOj+m7pB/n8SnO1MEOaR4RQXibkas735X5z0MOdv1SPuWI9o+wou3md80/YBGC6ehUCtqpZ2H/LqgniFxAJGGAaxjEXCToWoJ54/6mmxWnKkSXZ+d7U7M3XwrsWSgADQOKCFhGZxn7aSRG81lv8zNqfQJfORZNUd+Br2MPkrfxorOA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798675667; c=relaxed/relaxed;
	bh=JrUOK+q1qZHtjKT//dvnUM++mlqbjtBSWxa0OIPCpfs=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=YofHQOc7MSn9zsoP5fYPyLSP1evapbYVE14TpdPfthrYlNMONDpWt5KFUMnPhj883+D9pSoDQPx59frJ5TcgrNGjCc8H84PC823HslpEJvs95baXHmQQXihO83hgDMFLwA+G3kje468eDehOQjADP4qMd1Dh4WtZBkBYFo1OTx4+xNDrRAiHVqLbkbWc3SzYT9d6aikXOMwsG46W8GGr+bZqprpOPtlzq+W1eVsBbLh6K9eKX5ESGYQYBrEpXsiwh8iz0O9Ek+kHkCtsbolyDhuPmU8BNztqtYrTaeZg/V3wRsYc9kbQRUjUfmwkD/Fv9F73WeVjMA55dpmKMjLsnA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PacP/6U7; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PacP/6U7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k06hg083Vz2ySb
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 11:07:46 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EDA2260087;
	Thu, 31 Dec 2026 00:07:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A7C31F000DA;
	Thu, 31 Dec 2026 00:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798675662;
	bh=JrUOK+q1qZHtjKT//dvnUM++mlqbjtBSWxa0OIPCpfs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PacP/6U7ec0LnKnaXSGrxFDNmsZGR9JfxfySAEn4l6Nu0Jn5M2Kxib4o7Z4tWTtzE
	 icVSLmHR+4EgihfDaaEm+QWw6Trr6HvJQo+XP/luBdcYRH3Op8arbGYgdizV/98otC
	 eSAJ5hqLpTe8hNPk8EO6FLjYYLBlQQ64O+w6QbksePZ5lkPEiVb71YRBTxSl9Jha91
	 9zX254WGWShaBnIbkShWChVdUuCvEp0D4o7QjufQZWnTn6jCZoLunQY5Tey36v8Dq0
	 uumy6bAuXW9LOKW0Bc7MXV0VTx0d6Z3bUDwyZb31MNfa/FnS7PWVONDNVPYkkmZT0w
	 KXpcjX8QyLY1A==
Date: Wed, 30 Dec 2026 16:07:40 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org, linux-s390@vger.kernel.org,
	Breno Leitao <leitao@debian.org>, Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>
Subject: Re: [PATCH 00/40] Migrate remaining arch-optimized AES modes into
 lib/crypto/
Message-ID: <20261231000740.GA139478@quark>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261229203230.21820-1-laveeshb@laveeshbansal.com>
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
In-Reply-To: <20261229203230.21820-1-laveeshb@laveeshbansal.com>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 12:32:30PM -0800, Laveesh Bansal wrote:
> On dm-crypt with the workqueues off XTS was no slower. ESSIV reads with
> 512 byte sectors were 6% to 7% slower.

If it matters enough, we could add a template-free implementation of
essiv(cbc(aes),sha256) to crypto/aes.c.

But IMO we should not nitpick the performance of obsolete stuff like
this.  ESSIV is obsolete, as are 512-byte sectors.  What matters is
AES-XTS with 4096-byte sectors.

> I checked sashiko's Kconfig point on patch 15 and it holds. I ran
> olddefconfig on a minimal config with DM_CRYPT and
> CRYPTO_AES_ARM64_CE_BLK and got neither CRYPTO_AES nor CRYPTO_XTS. I saw
> no such problem with a config based on the arm64 defconfig.

kconfig backwards compatibility is not guaranteed, and transitional
symbols are cruft that have to be cleaned up later.

A lot of algorithms have already been migrated in previous releases
without transitional symbols, with no complaints.

I just recently added one for the x86_64 AES-XTS case, since that's the
most likely to affect end users.  That makes LLMs think they need to be
there in every case.

I would suggest it's worth it in other cases only if a human (such as
one of the arch maintainers) actually asks for them.  Note that this
series already takes care to update most of the defconfigs.

- Eric

