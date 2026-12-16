Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C1D1606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 06:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BjAU3zjH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq3Xd6Sfpz3cLQ;
	Wed, 16 Dec 2026 17:14:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::56"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797401665;
	cv=none; b=DAMz89leCpQ4ipGtYEPF7cqnHuSofh+cVJC2mSDN7XoE1qRECwGFxe9dM2EnOlfynXN6h15kEwyIjweB3fLuvABi30FZ1444/ZNU0QENiyudFjrsI6nJ8p/ckd/xOkrsI6I7ucDO6CNRDINnKlFDH4eIVldJ3MiXVFlRY1vgU3v+7+uKJs/yHa0SYe9yPpiugxlUgltM+xwnALLKRNOXc+jZHPVhBciXyyf14hM7vGWbSzKpkqSnGptiwMSmcXIxeebwKuhp4cItqbGncQyMEZgzw6mHm6HY/MT4pmAS+B8pxwGD5CwO/EbyPp2FM+NPsohkGo8DULyk4AVsJEWS8A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797401665; c=relaxed/relaxed;
	bh=KA5Nqa+v8MP1qwnMkyCW6Ui6WIq/k25BGBULA/jMSec=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=HtCS/1ztcL1D24imLLx9x/Sh86Y+T2flKvLrDe3v9k0GWt+P2cuSi+drEfrCKOBb2HHOeCQUeu4t0LZvT1o+Ds1iXUTEV91vmn4784iZvqyo+RLHzCgV5KPkNwWdUFiU1G/WGAPBMCnDpv5Pas7qwcwv04VqROOPznsGP+X41QtVHYAlmx7p15ezbgEiutIlKAAGTnN1rED1EPyzQGH5kJZbSimL8IKpDwnOIZKTXML1Q1MHldUioPMWiKo0plq+G8QQD1E71SN9woFZQRED8LZhfw6aqt0LIo73XpyfrcuwxixcXcqudAo7vpLdc2p/INb4nrBWz+SN8hnP6TrLAQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BjAU3zjH; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::56; helo=mta1.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BjAU3zjH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::56; helo=mta1.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org)
Received: from mta1.migadu.com (out-86.mta1.migadu.com [IPv6:2001:41d0:203:375::56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq3XZ0b40z3cLN
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 17:14:20 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=izs7dh6hA/1Qs87oO33m3eHFhcA1Hu7Nmcos0iWUSxc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797401637; v=1; x=1798006437;
 b=BjAU3zjHY2qHWdE8jschK0tIYlPPkEAjH8qr3OBjqYlU8O4EyYdJvL1mEBZhv8+ZPRdPHF0C
 zEqAtghWOXDdxeGo9jy1IGr/+FXUmEaY71vTsUs2b4nQtRQm4NR3Cs7MfJc1oDHev8T+sCMWVoB
 9pvnQy3zI6HCqGws+T4QEGi4=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id ad5b82d2621ed8db;
	Wed, 16 Dec 2026 06:13:57 +0000
X-Mizu-Trace-ID: ad5b82d2621ed8db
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
Subject: Re: [PATCH v2] powerpc/mm/radix: map only the requested vmemmap range
 with base pages
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <5d534d2b735518722e336f2129ba6b0b5412cb6c.1797398758.git.ritesh.list@gmail.com>
Date: Wed, 16 Dec 2026 14:13:39 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 linuxppc-dev@lists.ozlabs.org,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Christophe Leroy <chleroy@kernel.org>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Donet Tom <donettom@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <CADB6739-49A5-4074-A3CD-3FCF0BE7B605@linux.dev>
References: <5d534d2b735518722e336f2129ba6b0b5412cb6c.1797398758.git.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 16, 2026, at 13:37, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> From: Andrew Morton <akpm@linux-foundation.org>
>=20
> On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
> failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
> vmemmap allocation fail, and kept failing after the fsdax namespace =
was
> destroyed:
>=20
>  WARNING: mm/sparse-vmemmap.c:268 at =
vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470
>=20
> If the PMD_SIZE allocation for a vmemmap block fails,
> radix__vmemmap_populate() falls back to base pages, starting from the
> PMD-aligned address rather than start.  That maps vmemmap pages =
outside
> the requested range.  A later hotplug overlapping that PMD finds PTEs
> already present and hits the WARN.  The device DAX namespace then =
fails to
> probe.  Skip addresses below start in the base page loop.
>=20
> This can also be reproduced with the following sequences
> (with -m 2^N + 1G):
>  ndctl create-namespace -r region0 -m raw              -s 1280M
>  ndctl create-namespace -r region0 -m devdax -M dev -a 2M -s 256M
>  ndctl create-namespace -r region0 -m devdax -M mem -a 2M -s 256M
>  ndctl destroy-namespace -f namespace0.2
>  ndctl destroy-namespace -f namespace0.1
>  ndctl destroy-namespace -f namespace0.0
>  ndctl create-namespace -r region0 -m devdax -M mem -a 1G # this =
causes the warn
>=20
> The rounding came with f5164797284d, before "mm: Generalize HVO =
vmemmap
> population", which makes the left-over entries fatal.
>=20
> Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start =
alignment")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Co-developed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> Cc: Donet Tom <donettom@linux.ibm.com>
> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
> Cc: <stable@vger.kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


