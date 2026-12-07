Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14023606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 13:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HK035/Jm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjj1h45X8z2yCR;
	Tue, 08 Dec 2026 00:02:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796648552;
	cv=none; b=UnFgBt0hH3WC3Cn954WZls3EdCrMStc5jLXWNJzmWlSTxpzZFwtxMUZQSxhdDSIudBvl+tIpsZbPG/GTf0CgpqJ3cYHuNZ5lILtODKPaFP789irR/k+c+e3rjyr2QXKyRZ+tckKHN0yg37MaLLJYN9jbYev6SjepexTobs7WApdbMu+Y9iYX3qcr0nXE8IzWSmMk1UEE+XAlDjU9LNZ8psrrscu2HF4RPGg2NSIYVIibnYCRzURhqGAf9+9GlWdbjjk4GHE8Wyhfzo9mjiAJg6CLakkQwffIARTwt1lO57FCOfh15diFkxB3qkGWkmlIzXYOrGOgoD5FgkN41DVCiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796648552; c=relaxed/relaxed;
	bh=yD8++utmCY7bkuwQCF7dEDOqt+V2qeuxOuXuBQGIrhA=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=ce5X5w95tcLWstrwqfLIgwBb/L1nvThvdfDfRl5k4Zz3XpB5ns/MwT9wJz5WScBNnrHWovIyPMvnAEsdcDVI1F6ASknqpE3f2KUG96a/mruPL6m3b3GqrrCFudTEIA02Qn+ZHOFW/YN+DI14/Ok9QkZXSiAhCd9E8qUHaPUeV42aZAAY7vBwp2f9y8mAmiy+9AT0R5OTEu4krV4QPvE8maJ0Gl66dAm0TkRPVatIPxLJMbt1HGQf3YlhQ/uGnPx/BSwoTyx4N55HG0g/RWAePt7ikQuMHx8HEZGrCoTY/IeqmY3iNTmyS/ss0KumjIuB4XAmqNK0ewoZCyN5wUp2Mw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HK035/Jm; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HK035/Jm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjj1g1N3Yz2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 00:02:29 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 56801600E4;
	Mon,  7 Dec 2026 13:02:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B02A1F00936;
	Mon,  7 Dec 2026 13:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648547;
	bh=yD8++utmCY7bkuwQCF7dEDOqt+V2qeuxOuXuBQGIrhA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HK035/Jm9kHw1uprNyr4qsUD4vfbpLUghQ4/pk1p6Kq78yZ6w8z1EUZnhJW6kLYhS
	 cb3rry2tX90m4pLV1kKVdk6U+O4rWHanb3M8BwGN38J7WcCTP4qJB1M+fyBBhAPiav
	 7gtn2kMomqx0BztlwwTjKtADEvm1J8hh1Cr1nTV8i9APaA3A6re6Knc10L10A5fROO
	 aFuw8dmP0wM7A/O18DaqRUPriH7zkYa4XQenZ6hvcEcUxkQvXmm87H6DCzQ8tz+u+M
	 pNOF3jvG1XexO93mrfSBk1LYL/TNU0JGG/qDp4XcutlAKhXydiJOGPNE+uLtwsbJfv
	 MPVpDVax2aKeA==
Date: Mon, 7 Dec 2026 15:02:13 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Heiko Carstens <hca@linux.ibm.com>, linux-mm@kvack.org,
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
Subject: Re: [PATCH RFC v2 00/54] arch, mm: create a generic
 set_memory/change_page_attr core
Message-ID: <axauVQWMGjyCcgAb@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261203111354.77590C3c-hca@linux.ibm.com>
 <axF6cBIo90Xpdbqr@kernel.org>
 <803076cd-edbf-4690-bac0-8e4cf2a51ae5@intel.com>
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
In-Reply-To: <803076cd-edbf-4690-bac0-8e4cf2a51ae5@intel.com>
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 06:58:04AM -0800, Dave Hansen wrote:
> On 12/3/26 06:19, Mike Rapoport wrote:
> > I'm waiting to (hopefully) hear from more people, but, yeah, I'm leaning
> > towards starting with a fresh core and moving architectures to it one by
> > one. 
> 
> I know people <cough>Linus<cough> hate flag days where everything gets
> moved over at once. That's my main hesitation about doing something fresh.
> 
> But, maybe a nice set of unit tests *and* the x86 code as a reference
> implementation will make that viable.

There was a precedent with the generic entry that's based on x86
implementation but still was done from scratch, so We can try with
set_memory too :)

I'll experiment with a fresh core in the next few weeks to see if it's
cleaner/nicer than adopting x86 implementation.

-- 
Sincerely yours,
Mike.

