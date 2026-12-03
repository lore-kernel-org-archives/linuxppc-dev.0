Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA86A606A32C
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 14:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjFcDTgU
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgGwg1cKSz2xLF;
	Fri, 04 Dec 2026 01:19:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796307587;
	cv=none; b=UKvQVyn0JvSM4H5Oq2n+tD0QM5Q9+1cOtNBtvl7UxT4CY2OgESlh559P/mmaYdfqf9l4euZnsd8DoGYSV44LKuFrTqFhq8/o+7rWglbN9Sqbw5RroOb5AFNjTzdoTGDbS15pxvPtzd29FVb0XjgZvVkqukNal7WEjbe7SkBeHiLJgzW+xDP27KW80Pf/dlrCzWG1i3xrkw8pY3hL03WfvgYqq9vcKwDmI5i4e1YM1kIPZzM9ed8UGtdhNVxs/YSRVHOg7USC2zpv0hFP2+BExC2G6rv2Pis0/qsg5RqisQIMTIhTX1C0632wAfFe8W8tRgQqJMuBBOJSS94gdAloGg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796307587; c=relaxed/relaxed;
	bh=WCOowS1wmFKSbLweqq2fO+drGE0kByxdV5srNLAUDwg=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=PTvde0JayR4IBOmqCJndoT2kZ7KHwIXfbNj4iKz/2iDijFNBazUdsWfP48vrVZ06q1qJN4NKccTwze1MVCRw4L//AZRcLXDNvakG9TfaLVGDSzAmpAfXletS0LX3doKA8b/dzDdCYodeM46GETrwaxk1Ab1bLI3ITlnemLhFRrkV8ZVwL9VPtmNYlKBs8TMRC0/FqwaCVO6RuRn8IWUsNK3PUha/a+ho8xwI4157TFtGusjWlx+jbfUGM9lc9rEHh1XszhK9YH+UL/tAQS7ftcyDjFG06pvXdQ5w9Nh2z8SpA4+v91Tq60WaFAftngUci9PqXqXaSaZwirY8aQZ2bg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjFcDTgU; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjFcDTgU;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=rppt@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgGwf2z1wz2xL4
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 01:19:46 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AFCCF61120;
	Thu,  3 Dec 2026 14:19:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FEFA1F00893;
	Thu,  3 Dec 2026 14:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307583;
	bh=WCOowS1wmFKSbLweqq2fO+drGE0kByxdV5srNLAUDwg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BjFcDTgUiNvIVX0YfR3WSQfPyO6CnDEchUdhYBW9I3zxWRqpViSv6DX6BEYY4569M
	 kaBp7wQKtTCfSSDWI3C96r1OyFecyYD3hNkPPU3fN5+lqCrv7WGN+OnvFuG3oD5OhL
	 X1gWrl9w1fIZpvVufW9vrvK6qt0NRJD7O6xEY2co5+ZMlTW0FKIIzQ+giOu7lnASwv
	 pv9NJoDPJMCPLfTrjj6jt+ALR9YgVn+3gu6L6Hl+XagS/YwzitkDZ3yF5SoCSTcAhP
	 sPQ7/YYGocUBQ8aO9rs9JdT35gW7jrmckVgrpmt5k2gzPklsiMf8kfYI98kh1fLvF7
	 qVPj6p8+JtSiQ==
Date: Thu, 3 Dec 2026 16:19:28 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: linux-mm@kvack.org, Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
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
Message-ID: <axF6cBIo90Xpdbqr@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261203111354.77590C3c-hca@linux.ibm.com>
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
In-Reply-To: <20261203111354.77590C3c-hca@linux.ibm.com>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 12:13:54PM +0100, Heiko Carstens wrote:
> On Thu, Nov 26, 2026 at 01:14:13PM +0200, Mike Rapoport (Microsoft) wrote:
> > With the generic CPA core in place it would be possible to:
> > 
> ...
> > - enable collapse of large mappings on arm64 with BBML3 and on s390 and let
> >   them use EXECMEM_ROX_CACHE
> ...
> 
> I just sent a series, which (hopefully) adds all the missing bits and
> pieces so s390 can use EXECMEM_ROX_CACHE, and enabled that too.
> 
> As I understand it you will start (more or less) from scratch?

I'm waiting to (hopefully) hear from more people, but, yeah, I'm leaning
towards starting with a fresh core and moving architectures to it one by
one. 
 
> In any case I would pick up the s390 related patches from your series:
> 3, 4, 5, and 45.

Yeah, they are independent and 3-5 actualy fix some corner cases :)

> Depending on your feedback with respect to set_memory_rwnx() maybe 46
> too.

Let's keep set_memory_rwnx() for now. 

-- 
Sincerely yours,
Mike.

