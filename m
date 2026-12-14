Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55DB606DDBF
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 09:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhPxFsuY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnvTx1fdnz2xMt;
	Mon, 14 Dec 2026 20:08:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797239285;
	cv=none; b=j1SurS1R4FHARcNlBOqjrfuzubLJPAyt2rmU5/yPRMuqgKELAdIrN50Gi2NHZdrVTuO1AeNIG6lxVcKT2/qkr45qKcYHAeELUnZKErmt7JrE9gwMEafxYrdQjmCxWr67+eBO+nZswkeWhV3cwkVE3D8feH3Cl0mak6wUc3PS9m6eu58HiXcZA8evXK/IJnxqzbSE2RH1QYCU44/9EJi07r64/88anwh0qvVphsepnYn3ckShCtfnFxYlKsVjFF17lzDhaDvXRJTamO9WvNMmAjn/Ckzc+JEBnM8cDYlS2GvT9/lbzcea30GmnWzXoIh8Jkvbst1Qk3EgqvsSGBmFNw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797239285; c=relaxed/relaxed;
	bh=8Zu37hep6L7PiqJ/4Fbwd7VYxsB18ynYhWlsdnkkvpE=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=DDR/bRsKwKGPaeGaPievWPN6pW4bovhwTQieq+O9pxDPE6uYn0pwl4NqTY9v7mt9Ep9Ayv60xPG3oF7Uz6t35KDYRt8QCl8Uha82SUagjZMOz0a/oP7oKiX9G/UC6OfTPPJHzSR/y9zHIH1K72G+1T/NIJCF25ZUyjWb+eK6r6xEhQT7HGgBQsd4ZQkeCI6pkt0FNPxwys4A9MOnMYy4t2Vm9VBmUTfChmcqX8zDawjU0tTkNDWu7GccETG/2GyygslMzcpGcVFHQPRayo7b4fYKnsmmLcVk78+YxAg+Snyo+MfpeeFIBpNaoEDYLaWrZMusIw3BsWUDK6pZqM8ypw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhPxFsuY; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhPxFsuY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnvTw1gFVz3cBT
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 20:08:04 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 671CF43522;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A80331F0180E;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239280;
	bh=8Zu37hep6L7PiqJ/4Fbwd7VYxsB18ynYhWlsdnkkvpE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FhPxFsuYCOJlzl6SirJeiUw9Uo4PbptCMAH4z9VA92GNmKGXltm1GGJmqg+ffvA2M
	 G0R19LgVEB94ur+AgzVyALd7SasYXfDblh9M8MPJM1xusel9+kyn+kLiWzElYeew+d
	 i4BcFCmgwUut38xDU6H8V7s8XIe73gKlxGHXp/o5M7eW8//6eety54El8jqDqNrrAm
	 5Ig+qE37a/YuhsqOzp+bTgFxNhES7U7nX6T+63B1cdtvyzTrOTDLipzz7Gk/dEGWa1
	 HSo9HNV7c5Zi6Q/6B4nWpkBao+4NljY6IfuTT2VPOBbLTo6b5+tHsw357mROXVpBLQ
	 pPa9O+LGfc/rA==
Date: Mon, 14 Dec 2026 10:07:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linuxppc-dev@lists.ozlabs.org, Frank Li <Frank.Li@nxp.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Mark Brown <broonie@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, linux-arm-kernel@lists.infradead.org, 
	Shengjiu Wang <shengjiu.wang@gmail.com>, linux-kernel@vger.kernel.org, Xiubo Li <Xiubo.Lee@gmail.com>, 
	Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, imx@lists.linux.dev, 
	linux-sound@vger.kernel.org, Jaroslav Kysela <perex@perex.cz>, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Liam Girdwood <lgirdwood@gmail.com>, 
	Takashi Iwai <tiwai@suse.com>
Subject: Re: [PATCH] ASoC: imx-pcm-rpmsg: fix workqueue use-after-free on
 unbind
Message-ID: <20261214-mellow-hypersonic-oarfish-c02cdc@quoll>
References: <20261212092952.2753714-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212092952.2753714-1-haojiang@stu.pku.edu.cn>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 12 Dec 2026 17:29:52 +0800, Hao Jiang wrote:
> imx_rpmsg_pcm_remove() destroys the workqueue that probe() allocated while
> the ASoC component registered by devm_snd_soc_register_component() is still
> registered.  The component is only unregistered by devres after remove()
> returns, and that unregistration leads to snd_soc_unbind_card() and then
> snd_card_disconnect_sync(), which waits until all open PCM file descriptors
> are closed.  If userspace closes the PCM descriptor in that window,
> imx_rpmsg_pcm_hw_free() calls flush_workqueue() on the workqueue that
> remove() has already destroyed, so the freed workqueue structure is read
> again; the flush then continues and dereferences it once more in
> flush_workqueue_prep_pwqs().
> 
> The problem reproduces on 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y: the
> report below was printed on 3 of 3 boots while the platform device was
> unbound with a PCM descriptor held open.  The allocation stack shows
> __alloc_workqueue() called from imx_rpmsg_pcm_probe(), and the object is
> freed through the pool_workqueue release worker of destroy_workqueue(),
> which is the only destruction path of that workqueue.
> 
> Unregister the component before destroying the workqueue.  With
> snd_soc_unregister_component(&pdev->dev) the component is removed from the
> card while rpmsg_wq is still alive, so any hw_free() that the card teardown
> has to wait for flushes a live workqueue, and destroy_workqueue() runs
> afterwards.  The devres action installed by
> devm_snd_soc_register_component() still runs later, but the component is no
> longer found then and the call becomes a no-op, so the component is not
> unregistered twice.  The probe failure path needs no change because no
> component has been registered there.
> 
> Fixes: 3c00eceb2a53 ("ASoC: imx-pcm-rpmsg: Add platform driver for audio base on rpmsg")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_DEBUG_OBJECTS_WORK=y, CONFIG_LOCKDEP=y).  Without this change the
> KASAN report appears in 3/3 boots; with this change the same steps complete
> with no KASAN report in 2/2 boots and the guest shuts down normally.
> A reproducer is available privately on request.
> 
> [   14.930786] BUG: KASAN: slab-use-after-free in touch_wq_lockdep_map+0x1a/0xd0
> [   14.930825] Read of size 8 at addr ffff88800c21e170 by task reproducer/91
> [   14.930888] Call Trace:
> [   14.931016]  touch_wq_lockdep_map+0x1a/0xd0
> [   14.931032]  __flush_workqueue+0xdc/0x860
> [   14.931158]  imx_rpmsg_pcm_hw_free+0x3a/0x50 [imx_pcm_rpmsg]
> [   14.931179]  snd_soc_pcm_component_hw_free+0xd7/0x150
> [   14.931217]  soc_pcm_hw_clean+0x186/0x2a0
> [   14.931248]  snd_pcm_release_substream.part.0+0x15d/0x180
> [   14.931288]  __fput+0x1f1/0x4b0
> [   14.931351]  __x64_sys_close+0x50/0x90
> [   14.931491] Allocated by task 82:
> [   14.931545]  __alloc_workqueue+0x78/0xb40
> [   14.931569]  imx_rpmsg_pcm_probe+0x86/0x2d0 [imx_pcm_rpmsg]
> [   14.931817] Freed by task 0:
> [   14.931868]  kfree+0x31f/0x500
> [   14.931879]  rcu_core+0x3f8/0xdc0
> [   14.931991]  pwq_release_workfn+0x444/0x610
> 
>  sound/soc/fsl/imx-pcm-rpmsg.c | 1 +
>  1 file changed, 1 insertion(+)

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





