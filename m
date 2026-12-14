Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E98606DEDD
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouLjTuL5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnvTw056sz3c9l;
	Mon, 14 Dec 2026 20:08:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797239283;
	cv=none; b=MFWoCwE3l2EZPlxDJoKqTOscjUXYldwciTMx+DTsiCLiTTnvRGYPzaamZv86FbD+9E1U2ECeOJojVZ6ZKcHNtGQX4wFDU7MlUO5UJ8I7xOX6hhqc8ydXYsnJr/AYkf4jqrZXJOv2qiar7+OoMHBlsw8ZEiYytRKp+gV3BtmSXdVr/Cf1FuZEDl63INwS9ZDGuoSN9ngOg3AxSzutKQF+huzrfj35WBvX5xdR2JzhWZ0B9s0d4NGt/e41mpZdWUMXzCsp5Bm6QyuhCPaTTIZg0nauQ2KlbBN1jSZImeHw1Z0CoPADOnTWHUGeP/O7FcpZQDJxyo48xqbyEf0jgrRxag==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797239283; c=relaxed/relaxed;
	bh=7H3tla+O+dJflKNdNcqui087oKFHI4rOnYxokBAnPVc=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=VHCxmNd4LOEe+CXpwxVxCsk8FyeZZPiJpa5juc3v45jCfTtybStwRGlam9zTfV2br5GHc7lTbKsdtWsrRkNTpkk70Z9PNnrk30nqqZyFGClozedsHlgQg9IPVee+1MZryGsGZMjX5KWZXq9kUDl3CdBLSPp7Q2ovvVNFDqAXV3AIXZF7vIHfgMuxznq5SNNb5G6ut5Vk6JtZ2sVkOD7jV/B71QX+mU6NqyNcnOI8FlLaKxGVkAujPWxqkfdOPsFnSqT1RAcmrsWWb5/7v8F1k32kPlQBUVMavNlbm/orFEOwSVeQKfz+aUumPkp5K41kJCh86SdRlXZ/ocYVa1QPUg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouLjTuL5; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouLjTuL5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnvTv130wz2y7p
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 20:08:03 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DA04E451F0;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F346D1F02808;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239278;
	bh=7H3tla+O+dJflKNdNcqui087oKFHI4rOnYxokBAnPVc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ouLjTuL5KK425oC09yOcqvMu3Kz5fQTYv23ub9tUJDrsgB9JfNccx0xzrW51ZWRQg
	 6dQ5PA7hqCmS8aFw1F6pNm3duDj80EJYgI71Tet3A7KjR1fF7rFnUDuHEkuoLgI82Z
	 1wwoZuvN74Ks9+ByBKrskM51O/ngOWRzYnGh4CHqitFsOlRr0zwxbflxzMxp6rLEI0
	 6bD/cJ4B+2Y9qkObfwB4Oj8qql0vCr+Qc4QA/mSln2HgyeVR5PHLBBNOgFl+cBtih9
	 PhYKjqaMGbc8toyRCY2OF+jXpAsy3NtB7Me7nyv96K69VMaxlkJzFC+sbesQN/aOzy
	 ea+9wVIuDgpsg==
Date: Mon, 14 Dec 2026 10:07:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Christophe Leroy <chleroy@kernel.org>, Kees Cook <kees@kernel.org>, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] virt: fsl_hypervisor: initialize lists before
 misc_register()
Message-ID: <20261214-fascinating-chubby-albatross-fee41b@quoll>
References: <20261212150033.3832595-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212150033.3832595-1-yuanfuxie@stu.pku.edu.cn>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 12 Dec 2026 23:00:32 +0800, Yuanfu Xie wrote:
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





