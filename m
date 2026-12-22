Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE4A606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 19:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6u5FkBT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv5DZ1gdkz3bcJ;
	Wed, 23 Dec 2026 06:44:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797968670;
	cv=none; b=GOR9lT+ae9Df+YH06SYzDjvnyFJuqeDY6KtCc35YayEKOEua8U9ewGM7HjJubgmEWHgTDm8Lu+MDEHIYNQCTcPaX4lH+fZvcqzmVlp3+TI/SWvD3j2sY3oIZYKGW+3WgUZ49LKTb/qIt4dXfJO/o6gFHO3La9BC4bXS0FpswUmSVrlaFGm39uOOGCu20RMFEtf+wBdIwcXBI5D9ZZSRNkmdddZFJcKqan/WbIAaM3edQmiNjrBNpvLkSlHGETU7DumM09kN+IsnBXpT9+SA9wgc4xr5IbRJmZr9T5L/H6dVQbQ1v/Kw2ZOmmK3PHdFtwngqvnO3BcLfwojk9r0bkOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797968670; c=relaxed/relaxed;
	bh=F2O4udRsxgfnaOk4vWxn5mg5dp60kXN/ZXr+q9e5Y7k=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=orrJddbyyn2nBuPxxiU5i04PHOnVxqtI0DcpocuTbj/t0X6CwqsIXrb01mv0W2pILwgI7kiHhX5yUHJxMNaf9CS7pMGqO1r6sywK3+h0TP/M8uePkdHTpvDk0S2UiLY+c12iT7BdOHmsf6pscat9Ht7ekQV3nAW491rmKBogOOUQimn0MnDcKP4mVPjDJanF0wR9VuiNDSgWQ7dod9e/0Zrkq4YLmr0xRqrrAF+u8jW00QtMnD3JfpXCzKAeIKC6SVp8hnNaMMvrZCs38dtwHZOKdv9vz8ab/U1W/dIsoOxsA9TZuAZyjXNdaP/7ZNxXbV9DdXRCsu1ocx8+2twsOQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6u5FkBT; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6u5FkBT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv5DX5CY4z30VT
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 06:44:28 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B9AD760098;
	Tue, 22 Dec 2026 19:44:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFA191F000D9;
	Tue, 22 Dec 2026 19:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968665;
	bh=F2O4udRsxgfnaOk4vWxn5mg5dp60kXN/ZXr+q9e5Y7k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=E6u5FkBTP46XuTzAtPO54vSiw/43OzHEZmzAM7mGOwMQqVsxYpkjBwaLVpn/DFPXu
	 USONNUnvXCrpaeQaLtbUP7qvDxaa26Cv+RiyTAniMtisS2eKjkf/sZGps23nVegU/p
	 xBwvWmzquDJD2sGUNnKQlF11TW7vO8cnJt7mj/EReHU/RqXi7Pv5s5cNF1MpsLTR7Z
	 s2VtovpCLzRt5fBh4pcwCN2nfUh/soSF+NBkO9vRJoj8LFQ43y3iqDV5iorAz0d96X
	 xNAn00i4GdBztXD4ecPuaMMyc1Hotxr/I5iDRTIwtOxFA6Gv4nKtufsOte+Vri5wro
	 6qcx7oLVQqdgA==
Message-ID: <47c28667-09f9-457e-83cc-9ab53d863e4f@kernel.org>
Date: Tue, 22 Dec 2026 20:44:17 +0100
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] powerpc/io: Use machine word accesses in the I/O
 block operations
To: =?UTF-8?B?VHJ1bmcgTMOq?= <8@tle.id.au>, Arnd Bergmann <arnd@arndb.de>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 Ritesh Harjani <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Segher Boessenkool <segher@kernel.crashing.org>,
 Julian Vetter <julian@outer-limits.org>,
 Madalin Bucur <madalin.bucur@nxp.com>,
 Sean Anderson <sean.anderson@linux.dev>,
 Andrew Donnellan <andrew+kernel@donnellan.id.au>
References: <aeec8edc-bff3-4d0c-8b9b-0e7b49852cf6@app.fastmail.com>
 <20261222142045.21101-1-8@tle.id.au>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261222142045.21101-1-8@tle.id.au>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 22/12/2026 à 15:20, Trung Lê a écrit :
> On Tue, Dec 22, 2026, Arnd Bergmann wrote:
>> The changes look good to me
> 
> Thanks for looking at this.
> 
>> Not sure about the reasoning here: EEH is only used on memcpy_fromio()
>> but not the two write-only functions,
> 
> You're right, that sentence is wrong as written. Only memcpy_fromio()
> goes through eeh_memcpy_fromio(), which looks at the last four bytes
> read for all-ones. That check could wrap a generic copy as well, so EEH
> is not a reason. I'll fix the message.
> 
>> and I'm don't see why powerpc would need an ieieo() here when the
>> other architectures do not need any serialization.
> 
> Patch 2 removes the eieio between the reads for that reason. What this
> series keeps is the mb() at each end of the block, and I kept it
> because I could not convince myself that it can go, not because I know
> that it is needed.

According to kernel documentation, memcpy_fromio() are guarantied to 
copy data in order, see 
https://www.kernel.org/doc/html/latest/driver-api/device-io.html

So, unless we can make sure that this function is only used with guarded 
memory, the eieio is needed to ensure ordering, no ?


> 
> readl() and writel() here are "sync; load; twi; isync" and "sync;
> store", so each accessor orders itself against what came before. With
> the leading mb() gone, a writel() that tells a device to fill a buffer,
> followed by memcpy_fromio() of that buffer, has nothing between the
> store and the first load. I don't know whether that matters in
> practice; someone who knows the architecture better than I do would
> have to say. The trailing mb() looks redundant to me, since whatever
> accessor comes next starts with a sync.

As far as I know, the twi/isync sequence is an historical debuging 
remainder from the past, it is there because otherwise you may not know 
exactly which instruction triggered a fault, see check_io_access()

Christophe

> 
>> The way these are defined they are only meant for memory behind MMIO
>> windows, not for registers,
> 
> That is the other thing I was wary of. lite5200_pm.c and fsl_lbc.c call
> _memcpy_fromio()/_memcpy_toio() directly to save and restore blocks of
> registers. fman clears registers with memset_io(), and ocxl reads an
> AFU's global MMIO area with memcpy_fromio().
> 
> If the powerpc maintainers think the mb() can go, I'm happy to move
> powerpc to lib/iomem_copy.c, keeping the EEH check on reads and
> converting those two callers. I would rather do that as a follow-up
> than in this patch, which only changes the access width. Or would you
> prefer the conversion instead of this?
> 
> Trung


