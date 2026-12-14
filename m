Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C84608D48C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDrlJCF2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnvTv13tYz2yjg;
	Mon, 14 Dec 2026 20:08:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797239283;
	cv=none; b=oKcsIG3BcMxN6f4OoHAB1qxzk5mzuv7q5ZrYPA2jUugrZl9iX8+JFh8Y+ry+bljjuVu/LWBqhKM01XgH9/CLFZj8jXKQwA95MWbBtz1+KQdZ0B5oPQsYHRUu4wytR2xBCyYqMCoaia/dJfaIfJoMs/oivYHdriXhM2Lk6/RRWZb1JcsSoMAwCpD9s3mtay4YRIYIXqrl6EEAmb1mbu9uMIlExLi5gXPRxsUuPr1rgTaB8O6zxB1hx5y5NXXDRrkknZ3N3T1HOCoXUNJSyGfgs4e2fzea516b+Ygfam0P+UXwt0G6D1ZKQWDa25IZSAyauOi5pJf5JjKa1VQtZQ2MtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797239283; c=relaxed/relaxed;
	bh=jHCRQa5NGgDCglvL0Q/xNM9B0MqA9U3fxiqcbKfXCRQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=OW7c93JypvA4mzQIgLpFObz24QqnCXOEGdkuIbZtK5zCgOReblHF8Y5E2hBRVg//hB35LAm0to6dagVQmqs2IFSCwXwPRi6zk5yPzdiV4X71YHDT9MRc3uK5NunnN6YI3ElOGYYbspRtYZDGI7iJnMlL4ArRnU5j5/qn+h30dZUmHIeltZuJtscD4k3ZRppeU3isrtG5qFxPugl5ww7eMUiajYDpWM/sdsqAT0iKMTXfskGQyymp5THWUGIkDPUpNm/UKnxOp6Gb8fyOZ7m7NVU9kyc/k9TGn6HqqY6LL7wYp7C3tqFNDjvK01jDMkOGIhS3+dW0wGROy337b+BYOg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDrlJCF2; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDrlJCF2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnvTt32mxz3c91
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 20:08:02 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1B89C45324;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BD301F01576;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239278;
	bh=jHCRQa5NGgDCglvL0Q/xNM9B0MqA9U3fxiqcbKfXCRQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CDrlJCF2Iwq9xEc19FQoCwoL3g01v/ql9D6r3UElQnysNNsuARIudwJYv0+BzOAJX
	 ebRYehBubpEE7fS/u/ndp5lLf1/DUnaarVxdOpgChEUKKZl5i+z9ikOKXo0AulptfS
	 rO51rYFUoBwoL2lZHVYXBs0H3emxcJwGiMdCws125plLHd9fKmeKozoYjoZg84ZHiS
	 mmzA9cYLyUCowo+euPocp0/p9XuTbnNDF4qc8D3t4SuoJHBT4eLGDr/O5Nf0b9Xu3H
	 CXV3JiqkRhdmd6i9cHtRjsqO2WH+PknRVgIYL0OADho0wt3uBRZy/3NQVlYKf9g4PE
	 RMfJhu9NR5Bmg==
Date: Mon, 14 Dec 2026 10:07:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Christophe Leroy <chleroy@kernel.org>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Kees Cook <kees@kernel.org>
Subject: Re: [PATCH] virt: fsl_hypervisor: initialize lists before
 misc_register()
Message-ID: <20261214-terrific-meerkat-of-downpour-ccc999@quoll>
References: <20261212150540.3853554-1-yuanfuxie@stu.pku.edu.cn>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212150540.3853554-1-yuanfuxie@stu.pku.edu.cn>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 12 Dec 2026 23:05:40 +0800, Yuanfu Xie wrote:
> fsl_hypervisor_init() calls misc_register() before INIT_LIST_HEAD() on
> db_list and isr_list.  misc_register() creates /dev/fsl-hv, so the
> device can be opened while both lists are still zeroed .bss.  The
> first open runs fsl_hv_open(), whose list_add() on db_list trips the
> NULL next pointer:
> 
>  list_add corruption. next is NULL.
>  kernel BUG at lib/list_debug.c:27!
>  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
>  Call Trace:
>   <TASK>
>   fsl_hv_open+0x9b/0x110 [fsl_hypervisor]
>   misc_open+0x1a0/0x1f0
>   chrdev_open+0x159/0x370
>   do_dentry_open+0x253/0x850
>   vfs_open+0x5a/0x1b0
>   path_openat+0x96d/0xe40
>   do_sys_openat2+0xbe/0x160
>   __x64_sys_openat+0xd0/0x140
>   do_syscall_64+0x116/0x5f0
>   </TASK>
> 
> Without CONFIG_DEBUG_LIST the same list_add() writes through the NULL
> list head and faults as well.  Move both INIT_LIST_HEAD() calls before
> misc_register(); they have no failure path and no other initialization
> depends on their position.
> 
> Fixes: 6db7199407ca56f55bc0832fb124e1ad216ea57b ("drivers/virt: introduce Freescale hypervisor management driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/virt/fsl_hypervisor.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> Tested with a QEMU guest on a v7.3 kernel with KASAN and lockdep.  The
> driver was built out of tree from the unmodified v7.3 source, with
> asm/fsl_hcalls.h supplied as a stub and a test module installing a
> /hypervisor device tree into of_root; a kretprobe on misc_register()
> held the load for 1.5 s, and a process on the second CPU opened
> /dev/fsl-hv in that window:
> 
> - unmodified driver: list_add corruption and the BUG above, 3/3 runs
> - with this patch applied: open succeeded, no report, 1/1 run
> 
> The source builds with no warnings before and after the patch (powerpc
> cross build with W=1 V=1, mpc85xx_smp_defconfig, gcc 13.3).
> checkpatch --strict is clean.  On master b3b75d4f18c4 the order is
> unchanged and the patch applies.
> 
> A reproducer is available privately on request.
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





