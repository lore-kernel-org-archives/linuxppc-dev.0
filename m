Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3665D606A326
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 16:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cqdl9vbB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjnPj6jtRz2y2T;
	Tue, 08 Dec 2026 03:20:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796660409;
	cv=none; b=dJBT70Z87rSoIy28bqCuiojP4CjaOq7zgFnekoiCpKPN6tVesCtfLtRFMvR4TyJUd9NDmwYAuMFT2It8SSOn/pTf2JeVrGDPFbZtttDniAYKEEqQT8L4xW777bqA76QfqSffb5Aet5hs5P2JlNeJCIHZYQz0j+Rf01UQegwRHSdExPSp7/+A22Kc7NsOtodRi4ES1fKQtdygpLSBoiBJsjj3bsSr79epBhyuFn1kYsV65FvdVCWOXCHtI55s/Xm5aSwSKWuHJK8QnQzw8i8GdjBl3K6ie50SilPwkV7s9pxeNsoenkeSPTMkLiusQaC913B+/Nrjnw89Bj5NhXh5Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796660409; c=relaxed/relaxed;
	bh=Xiv3IFU76m2g2YP311kSvAU8+JpJsTzU3zxrt3yruos=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=IykI2jCrQtIeYkIcGRJTbEz2vVdQB9V4e3jenkpkVdQKqg3FkRJyM2eip3mPkEb8mmux45CUmbMpWHcP6cbKOwG70UCzuFc+sBUxXM2k/lqh7Gvjp030FpJ7dLR2INLfaZrw38OM0MTHGYX/eHKnhcncgNhRQQ51SNlvZ1s7w553xNImOBx9ruFHX88vnyA8Wf3THcrLi/Bcat6RdUMqtL1Z4qcyJwx47PEq3YCmY4lr4BkZ2uvNsOEi5R8Yw4TifToW0M+1PFnd6HVifDXDR2OQQgdFUruaUSiFl+4vEufoOrMug7LryAcN7smRkH+tVSz7b5Hn+uUEsTMgSNXpBA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cqdl9vbB; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cqdl9vbB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjnPj1XhJz2xLh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 03:20:09 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ACD0541AAC;
	Mon,  7 Dec 2026 16:20:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68B641F00936;
	Mon,  7 Dec 2026 16:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660406;
	bh=Xiv3IFU76m2g2YP311kSvAU8+JpJsTzU3zxrt3yruos=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cqdl9vbBzFSQxPtC35R0a5AGD0rWhNVfCkpVCb70WpwzzOMuyuolW8ifDR5cCIFjT
	 PvUqu8a+6ac4yACDz3EBUA9tapOIsDvCq6XV9LD1q2IGu3vA8hN/Tt1z1I+q37tDzE
	 OgtzdpkVxrKW5w5RkkOvtKvqccQScV2shK1w5JAlsXLbft4EmPqONDu5eV6KD7nIc7
	 9pW5zHvKYwsfJvqAl85EzMSrjv1+u9H37zQdp2e/xL1l+H6EFAkPIiVzzfNhFwDnJt
	 xt7hIp9AUM5zfzcKW9Bd9TZgv3/0jsJl8sAvhjC7ojdqpbQCcu3nhu8kINu5/AvvmS
	 2qt4HV0Avk2VA==
Date: Mon, 7 Dec 2026 18:19:50 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linux-mm@kvack.org,
	Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Borislav Petkov <bp@alien8.de>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Hildenbrand <david@kernel.org>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Russell King <linux@armlinux.org.uk>,
	Suren Baghdasaryan <surenb@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <axbcpoFlFd0Rrliv@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com>
 <axF9BESVLl_aMnLm@kernel.org>
 <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
 <axasUJOknSdOWZfc@kernel.org>
 <20261207154905.27838Ecc-hca@linux.ibm.com>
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
In-Reply-To: <20261207154905.27838Ecc-hca@linux.ibm.com>
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 04:49:05PM +0100, Heiko Carstens wrote:
> On Mon, Dec 07, 2026 at 02:53:36PM +0200, Mike Rapoport wrote:
> > On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:
> > > RISCV names it set_memory_rw_nx() not set_memory_rwnx().
> > 
> > True, but the essence is the same :)
> > And I like RISCV name better.
> 
> s390 would have named it also set_memory_rw_nx() iff set_memory_rox()
> would have been named set_memory_ro_x().

> But maybe it is only me who sees some inconsisteny here :)

It's inconsistent indeed, but unlike rwnx, rox can be pronounced as a
single syllable :) 

Do we want to vote? :)

-- 
Sincerely yours,
Mike.

