Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DF8606A331
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 07:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ex0I6kBQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmdjp3sjwz30WF;
	Sat, 12 Dec 2026 18:43:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797061438;
	cv=none; b=Vw8SnM94uGmeWMyQ805VfnQB2dp59VtvAyFhXW1OVyRBdOZc54qbAJ5TKdfyEHFdCtjMTpPb1vDKxYecNwQXH+QdA2wdcyLSTHIxsa+k5AMqnKEk0ED8p1GH+kMgg61avK4QQ0GrkLPrem0va96HNUnRm5b421S3iO5oUQROmMf+djrhK6N3z9+BJKH7lIzfa0dpeEEXLhNj2NoBGsm6syCCp6l+3fj/ByCSNXLrzrn+ehJ/ewHyhZQ3FZQNk+Bv25/DuXRot5TPKYT9rExi4Yp6mcVDoIiflKxOOFHy8WXNMfZVfYjgzBFf/+e+g50kiBGvXPwdmrE34yo9Hdi63w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797061438; c=relaxed/relaxed;
	bh=u5ZSLKGl6ub0nXszZF9VUiW0f2PVRWiCd+QV64uD+5A=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=caEbeA7LfeU/kxe/4RVtdowRYvjLRt26VEvL7wvOYsVYbX+FfwZxtWbrl+nlNK2vu6zlLFptyqrCLLnDVndxMfIp9K9RbIzCirHoZiFWWMS9BcfGYkCeEePeEEtcMVRaynWmBhPEOFElUVCvUuvUOOdm7IDoyBOAYxdXz0UBYZc+CYIEFIB1DKb2mZIMfmNTuLn4J9ErLW4n+tnlq8wz9ibolp1khRQIchuuQ4mmuwU2s/TbFzO+0mq7Ma4QJDsfBQEmrNflNlPAN9effOdv86C8nJZIlJlg2Fdt0b38Rb5yYF0KjEPazjbYCyI726xTVqC3IKFhif4Txo4wFAQKxg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ex0I6kBQ; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ex0I6kBQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmdjn3YSzz2yjV
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 18:43:57 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D61C242AA2;
	Sat, 12 Dec 2026 07:43:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEBCE1F00936;
	Sat, 12 Dec 2026 07:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797061434;
	bh=u5ZSLKGl6ub0nXszZF9VUiW0f2PVRWiCd+QV64uD+5A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ex0I6kBQn3MxoRzXnrKvgFA1SefBk/E6Y4ArsMf7usSMEofEcl1i6pZrRPjo46bRX
	 KBRz/DUJJdLvdEbkYorvnMNa7vIEeoqieaMRBcCuwnAqPW5qzIBFv6NqHFMwjj4BZY
	 JiD4U63l8P9ulNPdhGvPY/U5ZONwvVAZfYVjtykqo4v49ivBVHsoVz03QobB90oc7m
	 yKS5oOcThCDj3eeYIPVvvpwy25LfkhilROgk1B8NKWGtjxOqHVg8x2pOJX/UUt+oW/
	 DmAYVrWMkqE0VMcIfTxoDhcf+y6VGKkbdZ6Cz1q3o1K1B5JWn9jysUwT9KFXWDwO7J
	 RpfSHm7+HbLOA==
Message-ID: <130ee037-73cd-4b40-9948-47bd65c5cdda@kernel.org>
Date: Sat, 12 Dec 2026 08:43:49 +0100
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
Subject: Re: [PATCH] i2c: cpm: request the IRQ after mapping the registers
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Jochen Friedrich
 <jochen@scram.de>, Andi Shyti <andi.shyti@kernel.org>,
 linuxppc-dev@lists.ozlabs.org, linux-i2c@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261212034723.2882734-1-yuanfuxie@stu.pku.edu.cn>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261212034723.2882734-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 12/12/2026 à 04:47, Yuanfu Xie a écrit :
> [Vous ne recevez pas souvent de courriers de yuanfuxie@stu.pku.edu.cn. Découvrez pourquoi ceci est important à https://aka.ms/LearnAboutSenderIdentification ]
> 
> cpm_i2c_setup() calls request_irq() at drivers/i2c/busses/i2c-cpm.c:442
> before cpm->i2c_reg is assigned at :486, while the handler dereferences
> it: cpm_i2c_interrupt() loads cpm->i2c_reg at :125 and reads
> in_8(&i2c_reg->i2cer) at :128, an access to offset 0x10.
> 
> The line is not left masked by request_irq().  __setup_irq() runs
> irq_startup() at kernel/irq/manage.c:1773 unless IRQF_NO_AUTOEN is set,
> which on the CPM1 PIC ends in cpm_unmask_irq() setting the vector's
> mask bit back (arch/powerpc/platforms/8xx/cpm1-ic.c:26-32), and installs
> the action at :1796 before returning.  cpm comes from kzalloc_obj(), so
> cpm->i2c_reg is NULL throughout the window between :442 and :486.  An
> I2C interrupt that is pending or arrives inside that window reaches
> cpm_i2c_interrupt(), which has no NULL check on the pointer, and the
> read at NULL + 0x10 faults in interrupt context.
> 
> Request the interrupt at the end of cpm_i2c_setup(), after the parameter
> RAM setup, the register mapping and the writes that clear i2cmr and
> i2cer.  Everything request_irq() needs is already set up at that point:
> cpm->irq, cpm->adap and cpm->i2c_wait are ready earlier in the function.
> As the request is now the last step, the two failure paths above it have
> no interrupt to release and return directly, a failed request goes to
> out_muram so the mURAM/DPRAM buffer allocated before it is released, and
> the out_irq label is removed.
> 
> With the unmodified driver, the fault reads:
> 
>    BUG: kernel NULL pointer dereference, address: 0000000000000010
>    #PF: supervisor read access in kernel mode
>    Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>    CPU: 1 UID: 0 PID: 80 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>    RIP: 0010:cpm_i2c_interrupt+0x38/0x70 [i2c_cpm_driver]
>    RAX: 0000000000000010 RBX: ffff88800bce8000 RCX: ffffffffc001006d
>    CR2: 0000000000000010
>    Call Trace:
>     <IRQ>
>     __handle_irq_event_percpu+0x115/0x430
>     handle_irq_event+0x59/0xc0
>     handle_level_irq+0x120/0x250
>     </IRQ>
> 
> RAX holds the NULL pointer plus 0x10, the offset of i2cer in struct
> i2c_reg, and CR2 matches it.
> 
> Fixes: 61045dbe9d8d ("i2c: Add support for I2C bus on Freescale CPM1/CPM2 controllers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Not sure it is worth giving line numbers in the commit message, I think 
giving the name of functions is good enough, line numbers reduce the 
readability of the message.

Nevertheless,

Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>

> ---
>   drivers/i2c/busses/i2c-cpm.c | 23 +++++++++--------------
>   1 file changed, 9 insertions(+), 14 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep.  The
> driver was built from an unmodified v7.3 source file; on x86_64 the
> PowerPC MMIO accessors were mapped to the generic raw helpers, and the
> device came from a synthetic "fsl,cpm1-i2c" node with a fake IRQ
> domain.  A kretprobe held request_irq() for 3 s and a test module
> injected the I2C interrupt in that window: the unmodified driver
> reported the oops above in 5 of 5 runs.  With this patch applied the
> same test gave no report in 3 of 3 runs and the probe completed.
> checkpatch --strict is clean, and the patch applies to master
> b3b75d4f18c4.
> 
> A reproducer is available privately on request.
> 
> diff --git a/drivers/i2c/busses/i2c-cpm.c b/drivers/i2c/busses/i2c-cpm.c
> index 2cb6a233d313..4ccc5dd79ef2 100644
> --- a/drivers/i2c/busses/i2c-cpm.c
> +++ b/drivers/i2c/busses/i2c-cpm.c
> @@ -438,18 +438,10 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
>          if (!cpm->irq)
>                  return -EINVAL;
> 
> -       /* Install interrupt handler. */
> -       ret = request_irq(cpm->irq, cpm_i2c_interrupt, 0, "cpm_i2c",
> -                         &cpm->adap);
> -       if (ret)
> -               return ret;
> -
>          /* I2C parameter RAM */
>          i2c_base = of_iomap(ofdev->dev.of_node, 1);
> -       if (i2c_base == NULL) {
> -               ret = -EINVAL;
> -               goto out_irq;
> -       }
> +       if (!i2c_base)
> +               return -EINVAL;
> 
>          if (of_device_is_compatible(ofdev->dev.of_node, "fsl,cpm1-i2c")) {
> 
> @@ -478,8 +470,7 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
> 
>          } else {
>                  iounmap(i2c_base);
> -               ret = -EINVAL;
> -               goto out_irq;
> +               return -EINVAL;
>          }
> 
>          /* I2C control/status registers */
> @@ -576,6 +567,12 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
>          out_8(&cpm->i2c_reg->i2cmr, 0);
>          out_8(&cpm->i2c_reg->i2cer, 0xff);
> 
> +       /* Install interrupt handler. */
> +       ret = request_irq(cpm->irq, cpm_i2c_interrupt, 0, "cpm_i2c",
> +                         &cpm->adap);

This could probably fit on a single line.

> +       if (ret)
> +               goto out_muram;
> +
>          return 0;
> 
>   out_muram:
> @@ -595,8 +592,6 @@ out_ram:
>                  iounmap(cpm->i2c_ram);
>          if (cpm->version == 2)
>                  cpm_muram_free(cpm->i2c_addr);
> -out_irq:
> -       free_irq(cpm->irq, &cpm->adap);
>          return ret;
>   }
> 
> --
> 2.43.0
> 
> 


