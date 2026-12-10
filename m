Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A035E606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 11:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PMH/KrPO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlVw84VF8z2ygn;
	Thu, 10 Dec 2026 22:34:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::49"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796902440;
	cv=none; b=j6Ge8ktzgzijzk51UKyy5HeyBaZCOra0GoWfHbi2HqgBLH05QG6g3aylSOJce+Bt5kDwXbB8lUNzzEbrEXShIHWfmdrxSZDBtEuPEUq8xQFhYSfUUlcndb9Ise012JudTwRoNEokhyZgyvv+M/M/jiH8peMriC1x/n7cIGRdBEaHGNldtrg8TsBqNOeSjZFdQNOiFhSMiPMnK0FvIcCubzpCsNWUMvHlZSgToPdHKkWAAluMx4XW0yf7aR3+WH8KbWVIvb2JEjaDeMR3H+c8duONycVge1Z13QAzKKhWdM3ZDfefLSXuVpi7DPgQ7UqjqZ1TyaDdsH8K3sHZ98luFA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796902440; c=relaxed/relaxed;
	bh=10yjlOeQKYb2T/88GmJ0Qr7pAtMOFSrGiWUgI5A2Ufg=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=nTkPbKF+UIR2KnI+B0fC4p2eEMl6Y+bMlKQH4dpca0Ua00CpHHbblPD+4VBml193yehiaqbVY9YXTFnbrRUAU2IOQJmUWrxDGC+TF2GmOgb3HFncFLXVhucJmJIPykDnZp7OUloQpTT/EbgOiRAeBVnrNr+TSUz2m1vCUVkEq8NAWbzUo+wsEW7f1TFZTbmnXD8l1d9QXYXLWW+5popmyRHUYyKPulUi6fquwUV67mnnNmnXb7T4TKmUGjNPwhI48Ahmj3KKRuVbneFeFfr+DMubCevZlXOjpMmjOmc68FHdGJtCyjvqmqLtswUm645aPv8anvZijBaV5iWlxB/v8Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PMH/KrPO; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::49; helo=mta1.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PMH/KrPO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::49; helo=mta1.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org)
Received: from mta1.migadu.com (out-73.mta1.migadu.com [IPv6:2001:41d0:203:375::49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlVw50Nfdz2yXj
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 22:33:54 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=ofKi4DqORpGZ5R5mxWUqBOvWj6P+gkLAuBpO9T2UTqM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796902415; v=1; x=1797507215;
 b=PMH/KrPO993fCc2fQbdiSY3VH2DbH2DC5fqVGyMsMnMYkgThNta0ypoDD5RN1phcnoGFd39o
 Pl2n3RwJEnsmRKUpFHG+GaKlVxevWPjKw6evXtWC+w0ZmRaCaMOw+CgxoGO2DZJsJBitFuZ49qo
 H+i+AIRTxEr+ZH6pfWl+lhBg=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id b9b9f884ad27ffb6;
	Thu, 10 Dec 2026 11:33:34 +0000
X-Mizu-Trace-ID: b9b9f884ad27ffb6
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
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
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <5wx1v9aj.ritesh.list@gmail.com>
Date: Thu, 10 Dec 2026 19:33:18 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <songmuchun@bytedance.com>,
 Mike Rapoport <rppt@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 David Hildenbrand <david@kernel.org>,
 Michael Ellerman <mpe@ellerman.id.au>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org,
 linuxppc-dev@lists.ozlabs.org,
 Chris Down <chris@chrisdown.name>,
 Alison Schofield <alison.schofield@intel.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <1E705344-0E1D-41C5-8A95-6D7A658C1959@linux.dev>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
 <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org>
 <5wx1v9aj.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 16:17, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> Andrew Morton <akpm@linux-foundation.org> writes:
>=20
>> On Sat,  5 Dec 2026 11:26:20 +0800 Muchun Song =
<songmuchun@bytedance.com> wrote:
>>=20
>>> PowerPC radix currently uses a private HVO vmemmap population path =
because
>>> the generic path lacks several properties it requires. This =
duplicates the
>>> generic sparse-vmemmap page-table walk even though the HVO layout =
itself
>>> does not require architecture-specific handling.
>>>=20
>>> First, PowerPC uses the regular page-table allocators for runtime =
vmemmap
>>> tables, while the generic path uses vmemmap_alloc_block() for =
intermediate
>>> tables, bypassing the normal page-table constructor and destructor
>>> lifecycle.
>>>=20
>>> Second, with 64 KiB base pages, multiple sparsemem sections can =
share one
>>> vmemmap PTE. The generic HVO path rejects an existing PTE even when =
it maps
>>> the expected shared tail page.
>>>=20
>>> Third, a PMD-sized vmemmap mapping can also span multiple sections. =
An
>>> HVO-capable section can therefore encounter an ordinary mapping =
created
>>> for a neighboring section. The generic path rejects it instead of =
reusing
>>> it and disabling HVO for the current section.
>>>=20
>>> Fourth, the HVO path maps the vmemmap with PTEs, and PowerPC needs a
>>> ptesync once they are set. Its radix__vmemmap_pte_populate() issued =
one
>>> for every PTE, while the generic vmemmap_pte_populate() did not. The
>>> generic path now calls flush_cache_vmap() after population, which is =
a
>>> ptesync on PowerPC, so the per-PTE ptesync can be removed.
>>>=20
>>> This series removes these restrictions. Patches 1 and 2 address the =
first
>>> issue, patch 3 the second, patch 4 the third, and patch 5 the =
fourth.
>>=20
>> Tested, thanks.  tl;dr: I tried hard but couldn't break it.
>>=20
>=20
> Hi Andrew,
>=20
> Last week I was on a week-long work trip and and have only now caught =
up
> on my review backlog. As you may know - I have worked with Muchun in =
the
> past on reviewing & testing the powerpc MM side of these changes.

Yeah, your reviewing & testing is really helpful.

>=20
> Please note that I do intend to go through this series to review and
> test it on our internal PowerPC systems.
> I hope we still have time for this?

Merging into the MM branch doesn't mean this is the final version; it's =
just
for testing. Feel free to run your tests, and if you run into any =
issues, I'll
push a new version to fix them.

Thanks,
Muchun

>=20
> Just a small request - for such large changes affecting powerpc MM,
> please feel free to nudge us (/me), in case if I have missed it. =
Although
> IIUC, a series landing in mm-unstable itself is a signal. But feel =
free
> to correct me about how the patches move through various MM trees, if =
I
> am mistaken here.
>=20
> Thanks a lot for your help!
>=20
> -ritesh



