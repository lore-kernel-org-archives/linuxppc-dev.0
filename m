Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C1F606A33C
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 20:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnmdAq1O
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv6BC557hz3bb6;
	Wed, 23 Dec 2026 07:27:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797971251;
	cv=none; b=NMh31mf26Kc1Mno22DzHX2+nLWF6RfCMmOhgrtREv76edyhMvrj4iBPC+p9+BeZtLhbXDxXgzJXp+OaiTFosE6/S5RaxuqvkVB5MFjUhbL0yxBXZ5Kcv9xrhleH3qwNMBXCFy7fDHRj6dAe4j24+s0G58o1acvZ/eclhehi0EnsCwkvk/CSbZncIXkucYfE+67H0fMg6X9Hp2odutMs10HokWbrto/zzQE6V2YG5x1vxTKmkLiVXZ7Av4T9v3eyC2yuxX+S5oYp08dkZF4waptJziQ6GDbf14eMwG8eZc0VWuazZJTsi7zIpJQ8wWFnFG4oC13VfXIrnHQ+i6wHcWw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797971251; c=relaxed/relaxed;
	bh=gE/dq8n/urBXDU0tH/pLgxArZjrpClq/CBauSNeoTM8=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Mmw1+ynLA+RjN9Ld0iTdJfHb4cvRq9CdnQhAdsq1Nmf+6RSAumCjL6bzwalpwJSaJnDNsDEA0h1g6DQV+Q3A2Anx9x5BllROIM/TeWd3m0B0fny30n/80CVAtMfSZwYTan2uPMVoabIzCJr1VSfZQvnCQOPy9R3OHi+pyB3lfbz8abdnTIDRMS3E18RHxxQouzXSNIHZFGMiIQp/tgIYJvGCWiyf+ZhQkMtq5YFJEQ6wke6haJ5BwSb5lXtFSoPiFzsFDiJucLXevc4xiiSQBXBvpKzVXuVZhuapgodOGQQxpJk89wgurPLjDt17kkzTRBGCnleqy6B4PnyE9Xiwpw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnmdAq1O; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnmdAq1O;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jv6BB1cpxz3bTf
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 07:27:30 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 6BC04601C0;
	Tue, 22 Dec 2026 20:27:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8FFFC1F000DB;
	Tue, 22 Dec 2026 20:27:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797971247;
	bh=gE/dq8n/urBXDU0tH/pLgxArZjrpClq/CBauSNeoTM8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HnmdAq1OfIuQFo7qEUrbH047ytAheBvPgDTQfhAOjyGngl25TUW5OtwsZez/jfKpw
	 D/ASVTLEu5ocbzLIm0uub2HOoHPo+FrjASDGhNc5dDsmYHB0ARQ/N2v5Hl+zMu7bW+
	 kG9bjsc3whlpf/zOahfY3Y+npaHHNvdF7ohKdLfL7FIS4lybQP/bf5rYQWvUXmq5lD
	 QulPWg2HOU5NRZUWjhNDKH2sQkw/Ix7tL7+xZP6LM10SvzV6yX14bZo1AyNmAKsCkW
	 3Z0YbDZJxFjcGWs3cQdOv9tcIf0FI+OBIwSAtWyF82sTyAarAqR7NGllMwFkcYshdY
	 AATiYZLyf1OPg==
Date: Tue, 22 Dec 2026 22:27:23 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Weiming Shi <bestswngs@gmail.com>
Cc: Peter Huewe <peterhuewe@gmx.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-integrity@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>,
	co+f1852cd9e7afa305@bugs.sh, stable@vger.kernel.org
Subject: Re: [PATCH] tpm: ibmvtpm: Initialize waitqueue before enabling CRQ
 interrupts
Message-ID: <ayrdK_V5BGsc-SIc@kernel.org>
References: <20261217184504.3315792-3-bestswngs@gmail.com>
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
In-Reply-To: <20261217184504.3315792-3-bestswngs@gmail.com>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 10:45:06AM -0800, Weiming Shi wrote:
> tpm_ibmvtpm_probe() registers the CRQ, installs ibmvtpm_interrupt(), and
> calls vio_enable_interrupts() before initializing ibmvtpm->wq. A
> VTPM_TPM_COMMAND_RES entry arriving in that window (such as a stale
> completion after ibmvtpm_reset_crq() re-registers the queue across
> kexec) makes ibmvtpm_crq_process() wake the zeroed waitqueue:
> 
>   BUG: Kernel NULL pointer dereference on read at 0x00000000
>   Oops: Kernel access of bad area, sig: 11 [#1]
>   NIP: __wake_up (kernel/sched/wait.c:106 kernel/sched/wait.c:132 kernel/sched/wait.c:153)
>   Call Trace:
>    ibmvtpm_interrupt (drivers/char/tpm/tpm_ibmvtpm.c:551 drivers/char/tpm/tpm_ibmvtpm.c:579)

I guess this would be enough, or?

>    __handle_irq_event_percpu (kernel/irq/handle.c:209)
>    handle_irq_event (kernel/irq/handle.c:246 kernel/irq/handle.c:263)
>    handle_fasteoi_irq (kernel/irq/chip.c:768)
>    generic_handle_irq (include/linux/irqdesc.h:188 kernel/irq/irqdesc.c:687 kernel/irq/irqdesc.c:702)
>    __do_irq (arch/powerpc/kernel/irq.c:259)
>    do_IRQ (arch/powerpc/kernel/irq.c:269 arch/powerpc/kernel/irq.c:308 arch/powerpc/kernel/irq.c:315 arch/powerpc/kernel/irq.c:313)
>    hardware_interrupt_common_virt (arch/powerpc/kernel/exceptions-64s.S:1652)
>    ---- interrupt: 500 at plpar_hcall_norets (arch/powerpc/platforms/pseries/hvCall.S:126)
>    LR: vio_enable_interrupts (arch/powerpc/platforms/pseries/vio.c:1712)
>    tpm_ibmvtpm_probe (drivers/char/tpm/tpm_ibmvtpm.c:655)
>    vio_bus_probe (arch/powerpc/platforms/pseries/vio.c:1240)
>    really_probe (drivers/base/dd.c:707)
>    __driver_probe_device (drivers/base/dd.c:869)
>    device_driver_attach (drivers/base/dd.c:1211)
>    bind_store (drivers/base/bus.c:267)
>    drv_attr_store (drivers/base/bus.c:125)
>    sysfs_kf_write (fs/sysfs/file.c:145)
>    kernfs_fop_write_iter (fs/kernfs/file.c:351)
>    vfs_write (fs/read_write.c:575 fs/read_write.c:667)
>    ksys_write (fs/read_write.c:719)
>    system_call_exception (arch/powerpc/kernel/syscall.c:42)
>    system_call_common (arch/powerpc/kernel/interrupt_64.S:289)
>   Kernel panic - not syncing: Aiee, killing interrupt handler!
> 
> Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
> registering the CRQ, which also avoids resetting crq_q->index after an
> early interrupt advances it.
> 
> This change was developed with assistance from an LLM.
> 
> Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to support IBM vTPM")
> Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
> Reported-by: <co+f1852cd9e7afa305@bugs.sh>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> Cc: stable@vger.kernel.org
> ---
>  drivers/char/tpm/tpm_ibmvtpm.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmvtpm.c
> index 51c7e2add3d2..08efc48a5a5c 100644
> --- a/drivers/char/tpm/tpm_ibmvtpm.c
> +++ b/drivers/char/tpm/tpm_ibmvtpm.c
> @@ -625,7 +625,9 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
>  	}
>  
>  	crq_q->num_entry = CRQ_RES_BUF_SIZE / sizeof(*crq_q->crq_addr);
> +	crq_q->index = 0;
>  	init_waitqueue_head(&crq_q->wq);
> +	init_waitqueue_head(&ibmvtpm->wq);
>  	ibmvtpm->crq_dma_handle = dma_map_single(dev, crq_q->crq_addr,
>  						 CRQ_RES_BUF_SIZE,
>  						 DMA_BIDIRECTIONAL);
> @@ -658,10 +660,6 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
>  		goto init_irq_cleanup;
>  	}
>  
> -	init_waitqueue_head(&ibmvtpm->wq);
> -
> -	crq_q->index = 0;
> -
>  	dev_set_drvdata(&chip->dev, ibmvtpm);
>  
>  	spin_lock_init(&ibmvtpm->rtce_lock);
> 
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> -- 
> 2.56.1
> 

Br, Jarkko

