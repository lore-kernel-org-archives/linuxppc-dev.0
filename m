Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A223606A330
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 05:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=nFEdqKq/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg3B06DWJz2xL4;
	Thu, 03 Dec 2026 16:30:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=96.67.55.147
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796275832;
	cv=none; b=XauA+vUBPyVhyhQqCZaUmCtAapc/BmMUW+NyNZ6i8uwz7TPLG+3UqCej/KQ4MTiyNntUJ1N/av38+LLbe64tyQVjwPF+mp+fH3nMAH8RQQUQc79LruXIAK7W9JMmjrPoKVbAUbQKLzhf1MFbYt68sskzEf79jcWfiDL3g3V2PiAtcpuvduBfKgBxI9ho3/kT8MhzaGuqMxkTL/cpEoDu6uSikojDtzjRBcIJGTX7FvJefH8a+FX2CFNEXGn6+7RXGUIye97+SRUvezubV1kKPk9lYq2+KMLJ9QSW1a4pA6npZKNBhVXgqyo+bL6XsFyZrMKTvyzYZDbf0mP1vGv8zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796275832; c=relaxed/relaxed;
	bh=T/OPc2e5t+KFGHYwHKClcDLCeQLBQG8y0Bb7zA+dJeo=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=Ry8USGTKlRzXO3lnuSjmH8QmzDcgWuKkI6/ck8DbdrUfWKLvdGY6EA38+m7wlJHOa40Sq971RYlxNaZY+H3ZpiigdssM3ULsNdL+51afN87vu+pJczqzfNQQdjpYZySLU12O3dD201qhOWvS7oSVTw8krCwXMt9He6c1bHdfnvcq5r14TBKWGnywbAQl71l6VJ1VhNZpqfIgnEu9GOv0wrxpB79ra9ZmrRic1Sd7B/RLpoCJqJww4cl39vUXQAlqP69bgYU8ZzW7vdprvj7NcjVUleGILmV5fKQ1orHYZLGpInKqaTJWCco4qEXoGBVWzGdARbmYRFT/M2l2Vv9mag==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com; dkim=pass (2048-bit key; unprotected) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=nFEdqKq/; dkim-atps=neutral; spf=pass (client-ip=96.67.55.147; helo=shelob.surriel.com; envelope-from=riel@surriel.com; receiver=lists.ozlabs.org) smtp.mailfrom=surriel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=nFEdqKq/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=surriel.com (client-ip=96.67.55.147; helo=shelob.surriel.com; envelope-from=riel@surriel.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 1660 seconds by postgrey-1.37 at boromir; Thu, 03 Dec 2026 16:30:29 AEDT
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg39x36hJz2xKQ
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 16:30:29 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=T/OPc2e5t+KFGHYwHKClcDLCeQLBQG8y0Bb7zA+dJeo=; b=nFEdqK
	q/uS8/sYETDDN2ezngW7e7QkXhl6aBHWgCAuHDUN0Ptm8/iCfubd1lo8xvIDIqyuDK0VRlp+rqXXK
	K1WS3Qhwi3Zr/c1yDOyo0Qu9sigi5AdYWiVZ1QHFvFeO6H00QFvnx0T2M0glwXWQ0EGOm4RTncvb+
	keHqkPSVol9fwhbfMjZ7ZBA+V9JcjGsukRmQo53tWiRT60uFbd3Gve223wXzmJFv+u28xaR659rhf
	hs5Kwdxv8EmUqVD0ylzaX/jPhJxMiit0a6ebLQRHrHZ/XGNMZ0wFZxU2+JeRXy6RhJFzP3xQZ8b5n
	TPu7Tg5mtQwWtGxA5OkcrHjZYKxg==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xYzO7-000000022Cg-0ckN;
	Thu, 03 Dec 2026 05:29:47 +0000
Message-ID: <07ae47c3edf6e76e9adad8316ec36e36fb587686.camel@surriel.com>
Subject: Re: [PATCH RFC v2 02/54] riscv: test for Svnapot in pte_napot()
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
Date: Thu, 03 Dec 2026 00:29:46 -0500
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-2-723f1e33c3d8@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	 <20261126-generic-set-memory-v0-1-v2-2-723f1e33c3d8@kernel.org>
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
> pte_napot() tests only bit 63 and relies on its callers to check that
> the
> CPU supports Svnapot.
>=20
> On T-Head CPUs bit 63 is not the NAPOT bit: it is set in the non-
> cached I/O
> mappings (_PAGE_IO_THEAD).
>=20
> pte_pfn() checks has_svnapot() before pte_napot(), but
> pte_leaf_size() does
> not. With CONFIG_RISCV_ISA_SVNAPOT=3Dy on T-Head, a page of an I/O
> mapping
> looks like a NAPOT block and pte_leaf_size() derives its size from
> the
> alignment of its PFN. perf then reports a bogus page size for
> addresses in
> I/O mappings.
>=20
> Check has_svnapot() in pte_napot() so that its callers don't have to,
> and
> drop the check that became redundant in pte_pfn().
>=20
> Fixes: e0fe5ab4192c ("riscv: Fix pte_leaf_size() for NAPOT")
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Acked-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

