Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9007A606A332
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 06:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=I9vV7Lta
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg3rC16Ljz2xL4;
	Thu, 03 Dec 2026 17:00:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=96.67.55.147
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796277611;
	cv=none; b=Y3Jv4rG85JN3HQVYQRjK14x+cF8LHch4jc/zq4godtBYmb5hvGZ0yacpGwsNNfsb2D1v2n5aLKp3Xv4eQx4RNTF3oJmdPK26pPeh4XJOUGzXrVt1xI/RzDZJPivYWrdDOwSuzaosQny+KyL+oADZusvBt/qdyksZVNVsYvOeXfRDoAOKHXxbBoqXQPHx4Scbig8bL30x9vxQmlnIRBSmPU8k/0+TOv4fIy09oPqitIGWPBVHhnHSZImad7cOR1chDo1sjm2w9qweURTzoRwm9A+wEJq9w7bwuZfvMqdR/S/DAi85Rftrp+/SKa7P9wHNrOMAFUP5cRh4AKOgnJsvZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796277611; c=relaxed/relaxed;
	bh=0GX2Ks9iNHxhMFY/ff51qo5Yoqvxj9/GfOOK9tze5WU=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=BsXybS/NQcUG9hfDRc3UqrN0lLtO7Skz+qFybcO3cXoP8IbRmLOd3JibRekoEm8S1+rdKo7w79EFOcr6zu1XUhPq3Vte5Su7O/zutnWpALy694yLj1/JEQ+ItKtb8z3vy8+VQeH/K4xDKE9U3hazmQqmSg8yslZOk2CphZaOEttXF3y/XWRh4lN6vOoxYEnX3p5ZhF5FmHndruQsK/g4Bnyrdd7CpL3eeUtER4Zh9o10nvHOD5lB80B3L7DHWjTosczXTRR8Rf6IzAH6Nj7zgWsLJKu2vPHZqiev9OMY1u53jYjehR1Zzc4IjudebwLGP912jufCCqkFSGba4d0p+A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com; dkim=pass (2048-bit key; unprotected) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=I9vV7Lta; dkim-atps=neutral; spf=pass (client-ip=96.67.55.147; helo=shelob.surriel.com; envelope-from=riel@surriel.com; receiver=lists.ozlabs.org) smtp.mailfrom=surriel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=I9vV7Lta;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=surriel.com (client-ip=96.67.55.147; helo=shelob.surriel.com; envelope-from=riel@surriel.com; receiver=lists.ozlabs.org)
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg3rB1ypkz2xGw
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 17:00:10 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=0GX2Ks9iNHxhMFY/ff51qo5Yoqvxj9/GfOOK9tze5WU=; b=I9vV7L
	ta419xF//Stw5UT8webamZnnp5eTjIY2j/qmUS8kG5Nf7wgs6RjgTesTr3o6xDBSjOYkPU/jV6cx1
	WQ+ofBG8Xzq4fb6IeU6MZuyKKFFxOJzPli5dBtaotezQJ+A6qMCARn7q93tmDov0csHVfihx/YYN9
	ZhbM0JmmTE30N0ckqlqqeC9srL4dX2HXKKkYq9pJukIAW/OxDJk9PXKjlchOb/c+8XzXoelqt1W3V
	aKCqs/PunmQ5UYxjRKF94ji6QiNpNfxXBXfm/R5qCc5GFD2Hg/PzjDRy0BbSmV/AQ5KJyQfu2Ablo
	dpgETd5Ou4L8f7358/j0iuCf32yA==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xYywU-00000001zIP-0IIf;
	Thu, 03 Dec 2026 05:01:14 +0000
Message-ID: <b5ed3337040777b96f5e218368445e685909001d.camel@surriel.com>
Subject: Re: [PATCH RFC v2 01/54] riscv: do not use P4D entries for the
 linear mapping
From: Rik van Riel <riel@surriel.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>, linux-mm@kvack.org
Cc: Adrian =?UTF-8?Q?Barna=C5=9B?= <abarnas@google.com>, Alexander Gordeev	
 <agordeev@linux.ibm.com>, Andrew Morton <akpm@linux-foundation.org>, Andy
 Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Borislav
 Petkov <bp@alien8.de>, Brendan Jackman <brendan.jackman@linux.dev>, Catalin
 Marinas <catalin.marinas@arm.com>, Dave Hansen	
 <dave.hansen@linux.intel.com>, David Hildenbrand <david@kernel.org>, Gerald
 Schaefer <gerald.schaefer@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, Huacai Chen	 <chenhuacai@kernel.org>, Ingo Molnar
 <mingo@kernel.org>, Kevin Brodsky	 <kevin.brodsky@arm.com>, "Liam R.
 Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, Madhavan
 Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>,  Palmer
 Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, Peter
 Zijlstra <peterz@infradead.org>,  Russell King <linux@armlinux.org.uk>,
 Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner	 <tglx@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>, Vlastimil Babka	 <vbabka@kernel.org>,
 Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
Date: Thu, 03 Dec 2026 00:01:13 -0500
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-1-723f1e33c3d8@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	 <20261126-generic-set-memory-v0-1-v2-1-723f1e33c3d8@kernel.org>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-11-26 at 13:14 +0200, Mike Rapoport (Microsoft) wrote:
> The linear map uses P4D sized leaves with Sv57 since commit
> 3335068f8721
> ("riscv: Use PUD/P4D/PGD pages for the linear mapping"), but riscv
> has no
> p4d_leaf() and the generic stub returns false.
>=20
> As a result, kernel page table walks treat P4D leaves as tables and
> wrongly
> descend to lower levels. This affects the split in set_memory_*(),
> kernel_page_present(), ptdump and the hibernation page table copy.
>=20
> Stop creating P4D leaves rather than teaching every walker about
> them, as
> commit 629db01c64ff ("riscv: Don't use PGD entries for the linear
> mapping")
> did for PGD leaves.
>=20
> Fixes: 3335068f8721 ("riscv: Use PUD/P4D/PGD pages for the linear
> mapping")
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Acked-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

