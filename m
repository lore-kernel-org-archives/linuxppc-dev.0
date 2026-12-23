Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C52D606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 19:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SMdYeR9x
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvhrj4lRSz30DY;
	Thu, 24 Dec 2026 06:29:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::e9"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798054165;
	cv=none; b=jhKtPuNR4Qnv/ojshukE+6FEuAdd9VI6TRa0kBMCzPEPLzYu/uXPP+TxwE55IbrlCeD5QhFFwGypptZ0+09o9Nw2+phHsKFxZYgJI0/4TqtR607/o35fWizCxgInqgck53d3FLXr8aHV49lEVkH6nltw2fI+b5nbgNCIeBkoxjQefFSdAA1qx3etPvvSeylNXYHue5erXpyOr6AyEpK0ScgLlCmEWvtGAVXxLXga8IzVyMBWiztVl5NoNF+EbGtPpoJ3iLRcNYs8r6gIn1i/kcHpi/+SRgGxmGYlQeLsol04Uyzobt9zzpGXR6NBkeCFcor0hMIP/268/rsOZJx5Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798054165; c=relaxed/relaxed;
	bh=BhZ/T4FVSc2dTjTR8PgOsOvEjDJOcTwicbX4s1IhNFk=;
	h=Date:From:To:CC:Subject:In-Reply-To:Message-ID:MIME-Version:
	 Content-Type; b=MEbh8UQWbs6N9yz5XA3jbD6/xYRV10xTW41PNjxS1qC9h+5071GjJIIRkfvhzxFUTM+GxfJsaKU6Ljh6FkvI4KdgufJM1mrjFRMKiu56mFLZGT49yMC38S7JAwsAtge/ccbXoNzqA5kVtS/aRtaBBm9j+PXStOtdf4UA5X/SvHjoBoOqgHWRciybiks4MSV9rRoHzO+DW/Lezk5yvhh5NoIoghEB9Ult47zfChkXdVIeqQ4TR4uDyrHlGJ2DGcb+4oNyBew2114T/A8pm9oRQnQWd9JdOVGg2HwgzGC1kR8yTpf3jG+dzrOz1+cxQ8ZtNs0XOhCDJU75dPb24uolrA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SMdYeR9x; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::e9; helo=out-233.mta0.migadu.com; envelope-from=bradley.morgan@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SMdYeR9x;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::e9; helo=out-233.mta0.migadu.com; envelope-from=bradley.morgan@linux.dev; receiver=lists.ozlabs.org)
Received: from out-233.mta0.migadu.com (out-233.mta0.migadu.com [IPv6:2001:41d0:1004:224b::e9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp384r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvhrf055Sz2yng
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 06:29:20 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=r2s5voARZ1sMLsyuNJARCA7dP+ARZD0Y9pw4n9XEpXQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798054137; v=1; x=1798658937;
 b=SMdYeR9xsBGN9od0Wq9weK3XqPWcqmaN62Ssey+CQxQJEpX1FyQKYK7k2VL5dHvqpnZ6LQj1
 A1zY10hslqXBa9iAo1Slza214HnlS/Nf0XlxsnIprXHh8GDdjpoldltJUG8mMgtgvW5Ncr4+rDA
 G9lPL388BL+nWvemisK71op8=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 17afbedab8484dcf;
	Wed, 23 Dec 2026 19:28:56 +0000
X-Mizu-Trace-ID: 17afbedab8484dcf
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 19:28:52 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: bradley.morgan@linux.dev
CC: chleroy@kernel.org, linux-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
 stable@vger.kernel.org
Subject: Re: [PATCH 0/2] powerpc/64: Fix some snafus in head_64.S
In-Reply-To: <20261120172949.3494131-1-bradley.morgan@linux.dev>
Message-ID: <E542A928-7B75-4DAF-800F-92DDCF25D82B@linux.dev>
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
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 20 November 2026 17:29:47 GMT, Bradley Morgan <bradley.morgan@linux.dev>
wrote:
>While reading through head_64.S, I noticed two bugs in early
>secondary processor startup.
>
>The first patch fixes a register mismatch on Book3E where the
>secondary thread entry point was loaded into r5 instead of r4
>when thread switching is required, which jumps to data and
>traps immediately.
>
>The second patch fixes non SMP kernels where secondary processors
>jump to kexec_wait without copying their physical CPU ID into r3,
>leaving the next kernel with garbage during kexec.
>
>Tested on ppc64.
>
>Bradley Morgan (2):
>  powerpc/64e: Pass entry point in r4 to book3e_start_thread()
>  powerpc/64: Set r3 to physical CPU ID before kexec_wait on !SMP

ping on this.

>
> arch/powerpc/kernel/head_64.S | 3 ++-
> 1 file changed, 2 insertions(+), 1 deletion(-)
>
>

--- Thanks!

