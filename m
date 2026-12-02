Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CAE8606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 09:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gc5X5HGM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfXv56CD7z2xPb;
	Wed, 02 Dec 2026 20:45:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796204753;
	cv=none; b=gMAUHbaTmt2vyH3kF6DKguiFIYNtuuzTCLFBz3dO2WCMCFHcFuz2QNpXdbngn43PS4amwKuTH7/e3Y5s0woePTJhs3BLBfcVgNoAYTl0ysVB7X46eVhq6KoXk9vyVVjhZHBFhzar+s2rCFeR99zZ+FZt/qUESwEoq50IQKHMY5puu8H5ctpgLFm0NEjiZYYwfFHxt67ldrCsldsF/b8c2uRFMhY4Lq3CfVOGEx5COE6/tqDTPqKd4bnCG0cmBpEAvFTrQNEenaYew7G6tS9SmUWdB0KQgb2dWoltG9VsJHXX5sBMl8VA1CvXCBthYunOl2sGKJDnf8fZ/j4DepHvhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796204753; c=relaxed/relaxed;
	bh=8/uFexDqFyy6jZmFtl+iLLFgVaXQmfgpVj0Zml6b7OI=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=mW28xhwp1wE2XdTkg0amLlebx7M6h8enUvc5Fp6HhG94BESVaicF2T5ZMf3N+KaoemdPMPweriJFa6QEYcCq+OQ61UWBwwTgf0zmSnl6/9rkpAjICH0HQHRFJdVsh8RT/wIIU1umdKlzOciHL1d0clmtY0J6zW/OQtLfpPxhCHoTvvJqTRfcGJlyVzBtGQJtx4jJi7KfisV/bZeU+hgCANq3CUkhun+5nQjPh97KFkZRoZlpFLUOPGJA8yXWrQbw6NQUD4bWzEfGBV7ReuQJqxC7GYkQ2i2DkmCufjW+YAqOVWhmEwlIgG3E46oTGBRQUWNCdS1YX+PE0zhZMHvEeg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gc5X5HGM; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=baohua@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gc5X5HGM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=baohua@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfXv51Vbpz2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 20:45:53 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3CD28455A0
	for <linuxppc-dev@lists.ozlabs.org>; Wed,  2 Dec 2026 09:45:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 238AF1F00893
	for <linuxppc-dev@lists.ozlabs.org>; Wed,  2 Dec 2026 09:45:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204751;
	bh=8/uFexDqFyy6jZmFtl+iLLFgVaXQmfgpVj0Zml6b7OI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gc5X5HGMTooOjVfPDkLN8TrsY4i/nhdhit2fsNJr+lEx3nomNSjkON75KtO1lECkQ
	 Vxdrurhw+13t/uR7BuSnaiuQ3o6z1w4EWTB0/55Tht+BchPkrRtYAvVU/zW5rDrV22
	 jI3WHd5yrpXm93vfKnF6ZsElE84CqYt3SEo4K/DEJmhMw3XIfTwPfOduJf/WLCy/k7
	 QtNRXGfB95cat4p/2igRKtbVxB9Yt+gCR2k8DoJ6nggUsZ6bQHR5fc30544dAudsPW
	 VBzxHXGZ+SMUlY7ifKQWOmHQ+caEFu1JJ6rsYnlpsUxAbTaC9fOWg+Fz6GKCQooCTN
	 u4Pf56+eoJB/Q==
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55d2d380f6aso136305271cf.2
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 01:45:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGwAOyou00rPEKuwIKipNH/RYXr/yFS5HLU/pxLx1Q77R3PCJgMcVyT1oZz7XNAfPHu5oAPjE2OH/oPU8g=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8hs3fmFiF9U866Xoje0NXACrpqetEpGESKnA9PSN5E5lCipvfP
	ltmhlIsguMM490VpIooxDHYOLljwUUCNCJ2pSCOVOG9QqgvMPDUf/HYGgLnYHnrq+Nr8EPrJIqC
	ElQPeCmXoj791VlBFrspRGX5YkXGUsj0=
X-Received: by 2002:a05:620a:46a8:b0:949:6476:91da with SMTP id
 af79cd13be357-949ba99481amr7406336185a.31.1796204750388; Wed, 02 Dec 2026
 01:45:50 -0800 (PST)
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
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
 <20261107134953.748622-10-jiangwenxiaomi@gmail.com> <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
 <CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com> <cc385674-f679-44ff-9ade-de6f4d8094b5@kernel.org>
In-Reply-To: <cc385674-f679-44ff-9ade-de6f4d8094b5@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Wed, 2 Dec 2026 17:45:38 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
X-Gm-Features: Aa3M54pMkx5kpWHVjteZdGggumNKDeNAA3gOZAGZD89G_XaFvvxx6Gab1aSkpvE
Message-ID: <CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches for
 vmap() if possible
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Wen Jiang <jiangwenxiaomi@gmail.com>, akpm@linux-foundation.org, 
	catalin.marinas@arm.com, will@kernel.org, urezki@gmail.com, 
	linux-mm@kvack.org, dev.jain@arm.com, ryan.roberts@arm.com, 
	anshuman.khandual@arm.com, rppt@kernel.org, leo.yan@arm.com, 
	xueyuan.chen21@gmail.com, chleroy@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, ajd@linux.ibm.com, 
	jiangwen6@xiaomi.com, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 5:36=E2=80=AFPM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
[...]

> >
> > Hi David,
> >
> > Thanks, the analysis is right. This patch sets VM_UNINITIALIZED on the
> > area until the mapping is complete, so show_busy_info() skips it the
> > same way vread_iter() does, and clear_vm_uninitialized_flag() orders
> > the stores to area->pages and area->nr_pages before the flag is
> > cleared. So this race is covered as well.
>
> Is this patch already upstream or could we still add Fixes and decide on =
stable?

It's still in mm-new/mm-unstable, so I think it's perfectly fine to
add a Fixes tag?

