Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199F1606A327
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 23:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLcHQHvh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlpB51ftjz2yVP;
	Fri, 11 Dec 2026 10:02:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796943725;
	cv=none; b=FjM8p4llQ29TrrtNJUvYjk20cr7aqcCx/i3o8XLuIAwllzDo20bL1Jv4l9WaI+js2PJtSaV8aHih4pEJt22jgyOi1UZpbTTn+rQ5FWVDzS3Z/pn+iV58aC6JGdX3RotFVcCREytmB8ETTSfqj3u1Ce7R7AhjqKoQ3ugKiAeQR20Kabny9piRm5y+NaFn7k0uSkXWuP5MofHUspufJmDUDXXe2Faiswf+5cwgqU9GY8pwYgO8+xv9rrQMwKvZVHq2/fSyI37GDA1Ruhw86WFhji6bUp4uSUSWv6HAhNm8tasFV5mD/NKf+P5gjmvwsXaN+fj4rpDVgQp3Mgjz8mm/lw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796943725; c=relaxed/relaxed;
	bh=kbtp1xEKP+T+yqV68F7xXFkiJPjNflvP3fC2LWVga2k=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=CimVDLisPya31DUaIwIH0lQFuJZu34gElFpWuRE7TJIDFWpadoWCXFSpU2GM51OfHN3JaBcq+vydMuwkuM/yyzYGDmncNEbF1ZIda/cE9gcG9b/TI9TtT8+7dAJxXHwkSoHeLdzoC1AnwuT1DdK9HFI0ErJbOjLlRdnRh585YZx9oSRVI05TZF0X220y7T2WT9y3BADdHk6OZyCvZ3wpDBOq7h83RttzP8oTTOWtxxfaa9YOt3i/XJpLB9YE/YNIkECAEcM3EmTrpBkt0IzOyOZce3p7GPIBjzkv0T7cLNSGdsnvUuTZ6s5S5KV72DIycbhuRK5k0XIFKT93Frqsrw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLcHQHvh; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLcHQHvh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jlpB42fcDz2ySk
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 10:02:04 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id C147C60CC9;
	Thu, 10 Dec 2026 23:02:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E9C3F1F00936;
	Thu, 10 Dec 2026 23:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943721;
	bh=kbtp1xEKP+T+yqV68F7xXFkiJPjNflvP3fC2LWVga2k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DLcHQHvhViP5cCPh4xea6kLvi/vFWDoUbOFeuiEkGRHPrzHztuCitODPIHqjrGKHO
	 dZ5Lkm57ZtwAUwykcUlaDujV2zQFgz1pKUbhTAvXpXL08WdQINlwvp+NxGRWJG+Kq9
	 9Jdhge7NerDe7v+Zg5CxEClh3JF0+D0MsDeixYyd5+kYkVyAOav657smXDsqHks8Y0
	 qyZgF7rgtXpkq4WkIrJeAXVAVyND9R5GHeTqnXYkivKXnhMm2Ikh6NiqraOGQePzg6
	 2isQrOjJpwBBYdSZM407aPAk7Zii979tGSgyUXDQ6Sl1LCgaag3aEfBkMng2KDw2tZ
	 6prHkiShJe57w==
Date: Fri, 11 Dec 2026 01:01:57 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Peter Huewe <peterhuewe@gmx.de>, linuxppc-dev@lists.ozlabs.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Kent Yoder <key@linux.vnet.ibm.com>,
	Ashley Lai <adlai@linux.vnet.ibm.com>
Subject: Re: [PATCH] tpm: ibmvtpm: free irq on probe error paths
Message-ID: <axsvZaSHPfS7f5p2@kernel.org>
References: <20261210075521.4174162-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261210075521.4174162-1-yuanfuxie@stu.pku.edu.cn>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 03:55:18PM +0800, Yuanfu Xie wrote:
> request_irq(vio_dev->irq, ibmvtpm_interrupt, 0, tpm_ibmvtpm_driver_name,
> ibmvtpm) in tpm_ibmvtpm_probe() (drivers/char/tpm/tpm_ibmvtpm.c:648)
> registers the interrupt handler with a pointer to the driver's
> struct ibmvtpm_dev. When probe fails after this point -- failed
> vio_enable_interrupts() at :655, failed ibmvtpm_crq_send_init(),
> ibmvtpm_crq_get_version() or ibmvtpm_crq_get_rtce_size(), or the CRQ
> response timeout at :681 -- the error paths jump to init_irq_cleanup
> (:694), which frees crq_addr and kfree()s ibmvtpm (:704-705) without
> ever calling free_irq(vio_dev->irq, ibmvtpm). The handler therefore
> stays registered while holding a dangling pointer. A failed
> tpm_chip_register() at :693 is worse in a different way: probe returns
> directly without releasing anything, so the irq, the CRQ mapping, the
> allocated rtce_buf and ibmvtpm itself are all left behind. The remove
> path does call free_irq() (:353); only these probe failure paths miss
> it.
> 
> An interrupt delivered after such a probe rollback reaches
> ibmvtpm_interrupt() (tpm_ibmvtpm.c:569), which dereferences the freed
> ibmvtpm_dev while draining the CRQ queue. With KASAN this reports a
> slab-use-after-free read whose allocation and free stacks both land in
> tpm_ibmvtpm_probe() and whose use stack starts at ibmvtpm_interrupt().
> 
> Add a free_irq_cleanup label that calls free_irq(vio_dev->irq,
> ibmvtpm) and route the five failure paths after a successful
> request_irq() there. Route a failed tpm_chip_register() there as well,
> which also makes probe roll back on that path for the first time; that
> is why the cleanup: label now releases ibmvtpm->rtce_buf and its DMA
> mapping, which can already be allocated when that failure happens.
> This mirrors what tpm_ibmvtpm_remove() already does and leaves the
> successful probe path unchanged.
> 
> Gaosheng Cui posted a fix for this in November 2022, but it was not
> merged; the error paths still lack free_irq() as of v7.4-rc6.

Should there be co-developed-by or why this is relevant? The same
fix?

> 
> Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to support IBM vTPM")
> Link: https://lore.kernel.org/r/20221119104642.3964551-1-cuigaosheng1@huawei.com
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

The commit message is too obfuscated to say anything. Address that.

Br, Jarkko

