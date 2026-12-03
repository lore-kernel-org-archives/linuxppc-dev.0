Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4766E606A32C
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 15:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=FZ0LYV1C
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgJnc040Vz2xLs;
	Fri, 04 Dec 2026 02:43:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=96.67.55.147
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796312627;
	cv=none; b=W9/v4O52wwUXfrAmZRe9k+6TuqJY8DIHV1VvSYbSKYYC+LmB06b60ySDHnQ2rr35y1tPw3wniOhhuXuckdgj7woE0JH+AYzESXgMcofuJTp+oh5AnRxjmQmxRSWemTOaxobaS4CWP+3Crse1PEqTT/Jq0U+ywOsZ71WqJlr/ImebGFQNFywJjRZPSGJZgiNyw6Wy7kU83uwsr7sbXQ3PN/uv7SGXl9UeR7RkC7IdM+j/LSlSWY6+Gl3X8SetfRKQs93D35JiJaVu2gDlk0Yg0GAkp/fUaVy4o29ntGWkZkUzowXfrrijMkwoe6nFZWJYp+o4IFho3q/8uqsEhu+S5g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796312627; c=relaxed/relaxed;
	bh=UXWqfh+LHl45lUPLvB88viG/CJuSMLLUtzbR4ORRvDw=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=ZboVOm4QzONFWpuh7yME2ECweKCmY28pfIKG/GfZAQd8ePjuW9dgsD9oIRlF1TwiYSoXGwlQs7eZT3fqfRKiJbMtmVSUCOEa7lYEkJ9cd56pFHWIxOatB5MP3j+aH/9FV0B01u9dx+x0F/THQmpmFrXdFaGS3Yg5Be3tSnMSE/T/ejnpQNzG1q2gvGc3NxKAFlo7Fw8cmd+sH3tHa9aEg7Q/4XPklBg3ENhyWtHkZ2qeYALbKHK4b6Pcl7qn7wofxWJZ1agCrD+kJ1k9ihogT6Y3lXuvcD08Cj+wn011hL7W+0ggW3JylrGu1xzg3w1yMN8MtBQwZA/ff5Vyahqwaw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com; dkim=pass (2048-bit key; unprotected) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=FZ0LYV1C; dkim-atps=neutral; spf=pass (client-ip=96.67.55.147; helo=shelob.surriel.com; envelope-from=riel@surriel.com; receiver=lists.ozlabs.org) smtp.mailfrom=surriel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=FZ0LYV1C;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=surriel.com (client-ip=96.67.55.147; helo=shelob.surriel.com; envelope-from=riel@surriel.com; receiver=lists.ozlabs.org)
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgJnb2rCRz2xLm
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 02:43:47 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=UXWqfh+LHl45lUPLvB88viG/CJuSMLLUtzbR4ORRvDw=; b=FZ0LYV
	1C/UlC7xW9lzorYcI77FY/aBLKLFG1mzsVJmL9moJUVvA0iIofX8/MH4EtGOOnH6oh7KD4sZYDpZ1
	Ls0hkn4T4+JC/MzA6ahnClkmYkshnmXyx+GuB/z0HsdzkOr2bvNqLZNuMGpzOg/0xn9kGt494uQVn
	5c9JOCUnVGOcR0m/neKbVpcRlygyjw0PEKXY09Jd9IAo+o8n3w2TmJu1fk32Ht9n2BN1iTCli2hsJ
	UiSf/88SnqmCJeVMumuVPrigb89pv44hF2EnEUHazGScTc8B84XGWwaWGSLiUQvu5agqbaaCjmKtr
	QTesidG6+gp0pWSC0ALVd3E1OIGw==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xZ8xd-00000002DVm-3LRG;
	Thu, 03 Dec 2026 15:43:05 +0000
Message-ID: <0f26316256ec704b910c0d31983b5bc02b314211.camel@surriel.com>
Subject: Re: [PATCH RFC v2 07/54] x86/mm/pat: drop KERN_WARNING from the
 WARN() in __cpa_process_fault()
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
Date: Thu, 03 Dec 2026 10:43:05 -0500
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-7-723f1e33c3d8@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	 <20261126-generic-set-memory-v0-1-v2-7-723f1e33c3d8@kernel.org>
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
> WARN() prints its message at the warning level, so the KERN_WARNING
> in the
> format string is redundant.
>=20
> Drop it.
>=20
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

