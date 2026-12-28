Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E8C606A683
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 17:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d9kBEqaJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jykH93Sgjz2ygm;
	Tue, 29 Dec 2026 04:44:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::112d" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798479861;
	cv=pass; b=ftFv8rkrhhIhX7stwGrWWfDVH0l/jKiu6I/+OTohX8undIrrWiKDr06oxTjwKizYEXTnc6Qe1V8nR04wQnW1YL8CNnxwQa9UBsvc3OpfFPcxf3kerip2O1yRVEJ8VCmXT4dmClLXpzuyygwz2P8zr2nrKF6W8LsD/vZPln1O/tdG2pgFJDj+Qg9c+tIPDAx9xoMALstnItyl6psTSRtxvgDztTZwqzS4zD8QSFdzY6R6z22QRkl7EHdn5KEmKyR56oKLn4B/3WCHHiddMBX/5fUh6t0/wzvN/tfS2cSCveIMV+XkvIoiQQuwNyEd7siHrhX3ElD/AODhZ6Tj5/gv0w==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798479861; c=relaxed/relaxed;
	bh=Df4W9l641cDaEqCQ/drabkrPhDWf9K/ES1W5B38b36w=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=dENBW5ZhwfGNxqRUbPFfm7mFT+2H0jbrl8RvZumwrmIbYleYwcPSPft2YIQ45V7GKN7upQcJDWkuZk6J8RVc4xQ+dbFzuV8fIu6pM/jfwIm7L+o4qmxkj/fCzA4XPswIkUdWQp+tjep2HjzhpyIZczyPSQYm6GaZbODTyxCn5OdNgZ02qu72mfNs0aWSNrzaCh5doFn/xD5AZzyyLxvHfCFvsMOZhKyM1A982UR4bGOBjvYNw/+e0LySjKzZpsGcU1FvVPYy+6R/lJjQZ3GWGYS1uQ50xETMYwjr230DsHDIKyB2Fdat3LdeLkPfHY69hZSOt7E54d5YRHn7BRu9AQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d9kBEqaJ; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::112d; helo=mail-yw1-x112d.google.com; envelope-from=bestswngs@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d9kBEqaJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::112d; helo=mail-yw1-x112d.google.com; envelope-from=bestswngs@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-yw1-x112d.google.com (mail-yw1-x112d.google.com [IPv6:2607:f8b0:4864:20::112d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jykH81xxDz2xdR
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 04:44:19 +1100 (AEDT)
Received: by mail-yw1-x112d.google.com with SMTP id 00721157ae682-8b91030a189so45779437b3.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 09:44:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798479857; cv=none;
        d=google.com; s=arc-20260327;
        b=Vciw/G69QC4jDXONn+WnzeNtchw2HowqleqqHSoq4fpkRnF7FVJfbwt98ltL2DTuks
         IHegLAADPWy4ZfJREIZOrsMWeC2MAHrI/5JDkANymt/O6Z3ndkXN2AEY4G1TPGXIq+Xw
         FO4fMO8U9rtgLNkDTggaZk2Codr90K9F6a52dDyN4eiGybp0JSM1OIMW+asY4PM1Bakt
         lxbOhjGHUjcSJCx9bFr5M7qxAOx+3y09jHDZ03izUW6mClFbaOWW3H2Pcdy5LGIKup07
         Jv3ixpEHRgjNTqi/w4X2jPqnt+SYhqT4+aFMPRdUxPpiAAm9LXPb4HixqlrHjPFpdD0t
         u4zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Df4W9l641cDaEqCQ/drabkrPhDWf9K/ES1W5B38b36w=;
        fh=HIpcrifLztRk7vSeMX6oJJ8df16Zh+cbG1mBGf68A2w=;
        b=TkxAjb4NM/eMZ15urwZkrVpBANQ+CVkqpOxkP8E6VdXnOSrCwt/ffEW8tKXzFTckpI
         2DyFxybU/4j4122xeA/bxQBnrYV8OqeXz4ge2Nntq3RqKrsywbzkUDZgcFC33065OesN
         gyWaO41Wz3Gd+mWi0tyw8a6qmkwE5zq0cC5i/lLf0sAuly9ED064KpqwssCY3811/pe6
         clVtoZJqAXl8HLx8dX1nc6AzuHtbE51Kf80AZHMkZwwqnx0Z/0N/hsGYPLgTkhQ5/5iD
         2B5KbAyuy2cFUzG5M131I9tTUnWa1haDjN9PRxLWoaW6LCoslAYCKEbCDFWRKaS/A9mI
         2+8A==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479857; x=1799084657; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Df4W9l641cDaEqCQ/drabkrPhDWf9K/ES1W5B38b36w=;
        b=d9kBEqaJMpNb/kj+4pXnwM7vnAKfFitC9EKg38f83bM0od+BpL7nkkhCSZwT210cvq
         TgTPVEWTYJEN6rcKf0JHpRf73xWZb1pANc4FElUW4pOPAvMQNWUzc/gaP4I40zYpodTX
         kWfKRz4Ybw0F72Ffiv177s85x6Tj9Z9M6ewU2+34BlBo2uakdsXXcPjdYIkZjyC55RID
         dhjzCATPX+zEp3SGsDD9XhYbo8GxytfPKPP8JtuQm7lMTUdgXo1F9LZ41UuBP3vW74Ce
         Kv28edGbnTNO1uhiW82Ph1VL+l51hL72AdP49dtEdW2UaoVt1wbeFgyOcFL0cM+hKMm3
         +gzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479857; x=1799084657;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Df4W9l641cDaEqCQ/drabkrPhDWf9K/ES1W5B38b36w=;
        b=NaK3DN3k3nYrN+U6hXxBGmGI8cnZ2dtlm0Zslpl5dINQMCsCnctBIyr0R3R5sTOAEn
         NkrovNVP+1Y2eTTK5nr3CNZPEkIqMzqRK1v7PNI8jtskao3Q7Ht7ssrnHkK7ElQg/i5P
         V+CRgUJToHZkibxGdEqGC1ARzzPU33Krkfr6u3+TPE5cyDxMaklv+2bPK/jIUfNkgjvs
         SxcJ5BoJ743ss9uvQKgb04+QZr18eMophC8zcJbFCg0A0EkUhhwGBNyaIljnHAB/op48
         jj42NObQsB5iPqfAKw1PiKEv1MP+hrgEW/NxdlAAJnGE5VnT3dC/MvuAJGzPGEFigSK/
         GoTQ==
X-Forwarded-Encrypted: i=1; AL+hErEaF+PBixyfb3cS3SqF27MFZ1+Q5hTrXj1xu1txDH5Y/wh/1+YR1CxIjOQNZOuliKdn/rfcydFWSTD4xrg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHFbr6EmyDabdoYR6ZS/2+nk9xOZ+gXDR+zsAZzAoDpuYUWcx/r
	/pw8PjkZRD1CY5l6KlXc75yJHADMtarNaQwCiQRNmywJ2yDyxpmrjR6nVyGAWdv5JKPBZR85Or1
	xbJ82gKOgyI2N8fHfAmHZ0MsuMCVB824=
X-Gm-Gg: AZFdTZcpx+XKDOfSmX3uSTT0R1l68c82zH9aUx1ZJ4TQ/J+PWS9QToUOB+UWCaSu772
	fAblmNBZIQ1KClletsVGfGhYkTFiI9IUs7ZZwIupBnaYBbz0b5YXKmFn8Fg9G2AntcFCsJZHVCu
	/1fAmSugIokXrIRVEJzosRZ6MEC5AHx/822XmyY0KR3izl9097/z14iYtKIshIbeRdgMslrDKvJ
	V96aik0/iMzxuKB50lv0sUn7RyDEVvHRaNMTp3vvDqDPkUtD3kbGPFJo0x43BGg+Y+TsoxrH2aT
	KuswKz7PppdtwzqIRhE2s/OBa6piZTShvvXypD46qPsexJCRb1d5px63ZlLLl9n6Abq5blnE7TV
	v223MNIWn/X3hacv8rW0HSZqpNP6JTmgDhF9pxyL+a2xBAmImFthrral9ibVJhFda3xjWWB65pD
	l8vbxKaIOVKcYAS68=
X-Received: by 2002:a05:690c:c511:b0:8b9:3d8c:bc07 with SMTP id
 00721157ae682-8b93d8cbd1amr44397957b3.8.1798479856866; Mon, 28 Dec 2026
 09:44:16 -0800 (PST)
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
References: <20261217184504.3315792-3-bestswngs@gmail.com> <ayrdK_V5BGsc-SIc@kernel.org>
In-Reply-To: <ayrdK_V5BGsc-SIc@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Tue, 29 Dec 2026 01:43:39 +0800
X-Gm-Features: Aa3M54oGiPwYhZ_QmcCYR7fcw-whFeIXKpDpJZ06zJu96K3d3d7d1zLHDaGVeG4
Message-ID: <CANgPUi3oqeszj2o6E49E6nxWPTtrU4222yX2Kfa=QFc92_dzBA@mail.gmail.com>
Subject: Re: [PATCH] tpm: ibmvtpm: Initialize waitqueue before enabling CRQ interrupts
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Peter Huewe <peterhuewe@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, linux-integrity@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	Xiang Mei <xmei5@asu.edu>, co+f1852cd9e7afa305@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 4:27=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.org>=
 wrote:
>
> On Thu, Dec 17, 2026 at 10:45:06AM -0800, Weiming Shi wrote:
> > tpm_ibmvtpm_probe() registers the CRQ, installs ibmvtpm_interrupt(), an=
d
> > calls vio_enable_interrupts() before initializing ibmvtpm->wq. A
> > VTPM_TPM_COMMAND_RES entry arriving in that window (such as a stale
> > completion after ibmvtpm_reset_crq() re-registers the queue across
> > kexec) makes ibmvtpm_crq_process() wake the zeroed waitqueue:
> >
> >   BUG: Kernel NULL pointer dereference on read at 0x00000000
> >   Oops: Kernel access of bad area, sig: 11 [#1]
> >   NIP: __wake_up (kernel/sched/wait.c:106 kernel/sched/wait.c:132 kerne=
l/sched/wait.c:153)
> >   Call Trace:
> >    ibmvtpm_interrupt (drivers/char/tpm/tpm_ibmvtpm.c:551 drivers/char/t=
pm/tpm_ibmvtpm.c:579)
>
> I guess this would be enough, or?
>
> >    __handle_irq_event_percpu (kernel/irq/handle.c:209)
> >    handle_irq_event (kernel/irq/handle.c:246 kernel/irq/handle.c:263)
> >    handle_fasteoi_irq (kernel/irq/chip.c:768)
> >    generic_handle_irq (include/linux/irqdesc.h:188 kernel/irq/irqdesc.c=
:687 kernel/irq/irqdesc.c:702)
> >    __do_irq (arch/powerpc/kernel/irq.c:259)
> >    do_IRQ (arch/powerpc/kernel/irq.c:269 arch/powerpc/kernel/irq.c:308 =
arch/powerpc/kernel/irq.c:315 arch/powerpc/kernel/irq.c:313)
> >    hardware_interrupt_common_virt (arch/powerpc/kernel/exceptions-64s.S=
:1652)
> >    ---- interrupt: 500 at plpar_hcall_norets (arch/powerpc/platforms/ps=
eries/hvCall.S:126)
> >    LR: vio_enable_interrupts (arch/powerpc/platforms/pseries/vio.c:1712=
)
> >    tpm_ibmvtpm_probe (drivers/char/tpm/tpm_ibmvtpm.c:655)
> >    vio_bus_probe (arch/powerpc/platforms/pseries/vio.c:1240)
> >    really_probe (drivers/base/dd.c:707)
> >    __driver_probe_device (drivers/base/dd.c:869)
> >    device_driver_attach (drivers/base/dd.c:1211)
> >    bind_store (drivers/base/bus.c:267)
> >    drv_attr_store (drivers/base/bus.c:125)
> >    sysfs_kf_write (fs/sysfs/file.c:145)
> >    kernfs_fop_write_iter (fs/kernfs/file.c:351)
> >    vfs_write (fs/read_write.c:575 fs/read_write.c:667)
> >    ksys_write (fs/read_write.c:719)
> >    system_call_exception (arch/powerpc/kernel/syscall.c:42)
> >    system_call_common (arch/powerpc/kernel/interrupt_64.S:289)
> >   Kernel panic - not syncing: Aiee, killing interrupt handler!
> >
> > Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
> > registering the CRQ, which also avoids resetting crq_q->index after an
> > early interrupt advances it.
> >
> > This change was developed with assistance from an LLM.
> >
> > Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to suppor=
t IBM vTPM")
> > Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
> > Reported-by: <co+f1852cd9e7afa305@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > Cc: stable@vger.kernel.org
> > ---
> >  drivers/char/tpm/tpm_ibmvtpm.c | 6 ++----
> >  1 file changed, 2 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmv=
tpm.c
> > index 51c7e2add3d2..08efc48a5a5c 100644
> > --- a/drivers/char/tpm/tpm_ibmvtpm.c
> > +++ b/drivers/char/tpm/tpm_ibmvtpm.c
> > @@ -625,7 +625,9 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_de=
v,
> >       }
> >
> >       crq_q->num_entry =3D CRQ_RES_BUF_SIZE / sizeof(*crq_q->crq_addr);
> > +     crq_q->index =3D 0;
> >       init_waitqueue_head(&crq_q->wq);
> > +     init_waitqueue_head(&ibmvtpm->wq);
> >       ibmvtpm->crq_dma_handle =3D dma_map_single(dev, crq_q->crq_addr,
> >                                                CRQ_RES_BUF_SIZE,
> >                                                DMA_BIDIRECTIONAL);
> > @@ -658,10 +660,6 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_d=
ev,
> >               goto init_irq_cleanup;
> >       }
> >
> > -     init_waitqueue_head(&ibmvtpm->wq);
> > -
> > -     crq_q->index =3D 0;
> > -
> >       dev_set_drvdata(&chip->dev, ibmvtpm);
> >
> >       spin_lock_init(&ibmvtpm->rtce_lock);
> >
> > base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> > --
> > 2.56.1
> >
>
> Br, Jarkko"

Hi Jarkko,

It looks good and should be enough.
Sorry, too late. I'll send v2.

Best regards,
Weiming Shi

