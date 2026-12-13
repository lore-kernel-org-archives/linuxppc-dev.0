Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF94606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 06:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ltb1v/5W
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnCQC2pfwz30CZ;
	Sun, 13 Dec 2026 17:02:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::7a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797141747;
	cv=none; b=WqydCQLelTCRkohnvf/FfxaFRneP59Hfb0Iiy7eVY1BNCp3DBP8VMLCSC1BgcW9PcOfdQVBtu3c2sEZvGA7iq8/q8iP8pS/l5Ayhg4idnyCxEtkXeGFseU8Zf+AlhLCuQWLQFhqJ2Y9+ZHoVzuHDGZcfaTulBAAf2NMu7bjmdGfhI3bsaYqkbWM1n8JNXQsxmCEYg+kKyPMWEpObd4EPwRPmvNEYxnC9ZnbY2R7pPZEBLOHM3moELVb9MKJHoKKUJr7Shvf0lY39bUiAZkBcdn0/sweLsJWQwwvzi1DoFJDyClC8ZqRkyZ726jjrJicYJwMYISKw/NlKd+ANvlvGWw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797141747; c=relaxed/relaxed;
	bh=LE76LYhGuqUJvsNGLr8fAirOGlyguJSIHailOgZHUcg=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=LtU51QhBsQH/5nOUYsV2WOdfTt5nzwriQglqpC4BTrr6LlXjU0oyose1OmXnlj1USEyQMohyf7NQ5/mtiQE3+YcyH0nn1M9ZRlO3Jv8HYRlKQa6qHuKhGSUtYqPiTuI5tyQjr8OyNEzeCy3dE8gOCs7OiRE3bFERtw5iU8hGbRR1REi0+v02xPZ6KRlKxsmh080q8i7cKry/3GA1SwzFRGoM65VnAPBIHLXZe/baVeaJ50QD0fVNlzveRrRSlbYtgzQ4mIOwpfmw7YgUJZyPYgVt1kN7YaMAID9x2hJ/Uv4MWN6D2RdfFRexhGut/KrCcT//yvdUwnxBun+57T1jeQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ltb1v/5W; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::7a; helo=mta0.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ltb1v/5W;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::7a; helo=mta0.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-122.mta0.migadu.com [IPv6:2001:41d0:1004:224b::7a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnCQ767n0z2yks
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 17:02:22 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=gF86oVF+g8YAAAuYQPSHkj8rfhBYCGL/1nuHJVuXwrc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797141719; v=1; x=1797746519;
 b=Ltb1v/5WflnznXKpI3a2jXHsDU7lNyJPd1IyVMhbROOP5d2FUWRlSlCqajI6mOOU+zL+DkwQ
 1lrIcg8YlFs70hOfCgGwNeZ9lZ5y8npglv4tJxNBvdAtsCrEYaCivbbmUGsOi/o2RNxX6r3HdAE
 yPhZjlUXZQrrqzj0ey+TuYDI=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 06060f1c7f1c96a2;
	Sun, 13 Dec 2026 06:01:59 +0000
X-Mizu-Trace-ID: 06060f1c7f1c96a2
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
Subject: Re: [PATCH] powerpc/mm/radix: map only the requested vmemmap range
 with base pages
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org>
Date: Sun, 13 Dec 2026 14:01:39 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 linuxppc-dev@lists.ozlabs.org,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Donet Tom <donettom@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <EAB865A0-D5F0-409F-AA73-8A7E620FE8DE@linux.dev>
References: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org>
To: Andrew Morton <akpm@linux-foundation.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 13, 2026, at 13:56, Andrew Morton <akpm@linux-foundation.org> =
wrote:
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
> The rounding came with f5164797284d, before "mm: Generalize HVO =
vmemmap
> population", which makes the left-over entries fatal.
>=20
> Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start =
alignment")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


