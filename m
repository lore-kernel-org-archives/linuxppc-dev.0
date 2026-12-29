Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F31B606A685
	for <linuxppc-dev@archiver.kernel.org>; Tue, 29 Dec 2026 15:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZM3GIAF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzGp95yySz30DH;
	Wed, 30 Dec 2026 02:09:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798556977;
	cv=none; b=h6bpJlXz1YAb9UQWM4Oj8rj/98yzn8wrR/c49/HHDm5KUe/Z2td5rsOAGDkkn6cY4Rfxd0udKBfwtYo0Lc1I/l6SamtoVuatdZxpuRMq7/SyJJPwhBFAQkmgUVWpAxXYLX4QHTeFRbx9zmzvvtaon5g5wJQzJ8fHp+xymMll5vIAFiAMeK+xi3Y+A+cjbtuN/VbMy1xU7a61kVCe5QonyX35O10bd9Ocb2Pc9TGVeGpR4PXFjauaUVkwDdbUYcIi6pz1RVDrW5EStp1Tbdd5Amv0e727P1kUYkkXl7wsCSjmEgGmqEjwqGqn/BH1034rmn5MjNHIC+yN22ccgDaDwA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798556977; c=relaxed/relaxed;
	bh=zXIFrCXvDY1GWYYVOFpsDNXpbsJ2nTX+e+dX3Ao/9v4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=T6CgTq+84pgL0dqNkvySJLABqJQoKmOGUAd+YP0mC+O1heCRnj7jQOYRC8SeNSRxZXcIEOfN5sQG0hWc1clliNipdZSovUhYdin66d07pwx4TXGi1qm5xc7duTp1/H5jCwYwTIURetmkj8dNwYJvxSd5UjpaIetGOiCzhxBzbAtfTZdavDLWNwqbp3yYJR7l2EYEOjincsyTxYq4Vzg0bdrVqIG/0Dh/lGqr6qpBjKAH3plKqiViB7ih4SkToaYy4ZUNYLCAD1mnHah5RAFJ+vhFopGMhnlf2RmLa48hxGOZ0yhpmu+2FVKTTnzoeUTpnsa/55dFaTcZqILc0f2p2g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZM3GIAF; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZM3GIAF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jzGp86P3cz30Cj
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 02:09:36 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id EAD226181D;
	Tue, 29 Dec 2026 15:09:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1FF171F000D9;
	Tue, 29 Dec 2026 15:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798556973;
	bh=zXIFrCXvDY1GWYYVOFpsDNXpbsJ2nTX+e+dX3Ao/9v4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JZM3GIAF3sIeRKLlq42oOPsSqKxC8Zn82uvT5/bOB9+0T5VIY3xxROcczoK0BxvW7
	 AkHUdyJruqZxrb9rkDfJDqapa1ffTDvhg6UNx0yZhtNoLVmFGM5Xox8Rav11QBms+P
	 9MXGIW4LtGJIoW0Itmbl7Fj/IlRU3MQ4nmoqgY8kSWH/nGAs1VFbkjs5VIzqsfrOvj
	 6zzwTecExcUC47bak7YblEdrzcET8/iFmURV62cwp/lGhnA4AFjh8EQUJORg+wYeR/
	 ExNbbUSddQuCr2htn8WDqVi36pWlG3cjln7glbRsfFvCetSQjAEmiM3GKgBRL1+cey
	 ku9CKtj3sqhGw==
Date: Tue, 29 Dec 2026 17:09:29 +0200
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
Subject: Re: [PATCH v2] tpm: ibmvtpm: Initialize waitqueue before enabling
 CRQ interrupts
Message-ID: <azPNKQGfRZ9D6_0T@kernel.org>
References: <20261228174911.1571684-3-bestswngs@gmail.com>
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
In-Reply-To: <20261228174911.1571684-3-bestswngs@gmail.com>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 09:49:13AM -0800, Weiming Shi wrote:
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
> 
> Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
> registering the CRQ, which also avoids resetting crq_q->index after an
> early interrupt advances it.
> 
> This change was developed with assistance from an LLM.

What should I make out of this comment and/or take it into account?

You did not read the code?

Br, Jarkko
> 
> Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to support IBM vTPM")
> Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
> Cc: stable@vger.kernel.org
> Reported-by: <co+f1852cd9e7afa305@bugs.sh>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> ---
> Changes in v2:
> - Trim the backtrace in the commit message down to ibmvtpm_interrupt()
>   as suggested by Jarkko.
> 
> v1: https://lore.kernel.org/r/20261217184504.3315792-3-bestswngs@gmail.com
> 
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

