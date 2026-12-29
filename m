Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75772606A687
	for <linuxppc-dev@archiver.kernel.org>; Tue, 29 Dec 2026 16:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNb5+19s
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzKBw3hfbz30B9;
	Wed, 30 Dec 2026 03:57:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::b130" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798563464;
	cv=pass; b=mxmn1sO7nTWH/QzODVS/07lo8J1+HiOLT0OjIQkvMFyqo5g/vpcPkEJlWYiW5Se5W64nGkkM9YPU0ZfjLTvmid8hr/T4pZCFuCrZYD8TY3HNbIOcLfb5rUYv/ZXQ1auYq1XLPYgnItmSMRltULalcw9xFPVPCnMzW/dffm9zXtLRjwjs6/Nz3Eo4EgK9/ADTzsemW4UrvN9oBzuIDcyVNga0061F2bFj0ttxg2CnXnndWBHiVDCru+63bbHGOepNIw/gkQVXFNeNhsFrGNOuFIBkiYJkQmdpcTYpzl64tdHcy+Jnnlwy/rKtYNh/XeZI5ByqkYhd4a5Gd08WFagCQQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798563464; c=relaxed/relaxed;
	bh=zc/NbFAwQdSo8OCwMnT0d8nPGqErPNOQDHZnc0JDJTc=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=JrOAPP7ESKxI1K2rQHnlodAIQEbW5UU83/Yo/TznHvqM856eoGIJ1V29LufRGvk1eEq2P2lnXHCIGC8FWPO5Mjg04nkV+Egx0nGSPFjVksE8lBWo4STpCFUqdLQBcEJS1labAYp5S3fYhCwRROvH5FKjWFwN2FCLWczunlytPC6X4JLpgLX/BxAvtIDoDkCKgoSTp+Wn1D/NnpgRw1AOyHkcC0yWwdRUrnc32kauyCzZM8W460s/4D88E50QjfihE/DgBEvuLwPJ3ZQCI72+o+o64X4mCmrKrAMmIhDZSi/c2ntXgHMDHZP3wo1eyljQ8G+7vzRfiTA4dH8nMRj8zQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNb5+19s; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::b130; helo=mail-yx1-xb130.google.com; envelope-from=bestswngs@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNb5+19s;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::b130; helo=mail-yx1-xb130.google.com; envelope-from=bestswngs@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-yx1-xb130.google.com (mail-yx1-xb130.google.com [IPv6:2607:f8b0:4864:20::b130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzKBv0BHyz30B0
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 03:57:42 +1100 (AEDT)
Received: by mail-yx1-xb130.google.com with SMTP id 956f58d0204a3-682570df1feso2225718d50.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 08:57:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798563459; cv=none;
        d=google.com; s=arc-20260327;
        b=Q3tGZTf1WbOtRs/BnDozgeqY73lk3IHgmkFwPG3jFd1bJ10Z1fWXnqFBsdnD9lU4XE
         K76eqjhYoOSLTIhxgxoMx+S8KbcEK5IRnfymsYem5yN4uc8DBYXqnIzGYheXCcfpM1ht
         DwYUoLnViRAVYJzL5RA4oPMBzSEPu1w7iGC/BApmyK2Q5wnwnmjgn4aFE8Qb4njG3YJv
         k3p+ISOdhPbI6qcFRb7F3ovMQRBSLNEl4C0k1lqb0TQsci5drtKE0JFefRE5WNS7ZTKv
         k7TclXhTc2TOzQZ7s4owAZWkip6EXquUw49zWK82QfsYlDMSHeA2KsnnarAKb5Foz5RK
         sxwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zc/NbFAwQdSo8OCwMnT0d8nPGqErPNOQDHZnc0JDJTc=;
        fh=WvSbDsT1pspNyHt++4kX9INKcr6v87ltLa8XE8U9RKE=;
        b=j47bVhE4T1k8xlLa/XM19YzIL2iEMLO/1yfGQiCAHmMyvsO3TrH+qgmi3suwphd4Cb
         Dlbg46A/OxYDqzovLKeNjLR+bNzqYraDvWQttGFP7pTBbG2wGWeNHvtlLKBPyQSrlw87
         49T74w3mnxdUiUYbfs2eRK5AZDDLpqoCH6zn/haCkM0KYBSkSfSHZAWs6R8mUqC4DBgP
         1klCFaWXUBFZdPCKDtj1Hb1GFP76DYtc2YdCncKpoyTBlzsfk1/i1N09qk6vXaN4zsjV
         tLEVwQYhUnPKFnouHPUllRYVJ6kOvEjMsTq8Tzz8bMTTiDoTpxd3HWxu88I2KEVuqkG6
         UqSw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563459; x=1799168259; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zc/NbFAwQdSo8OCwMnT0d8nPGqErPNOQDHZnc0JDJTc=;
        b=wNb5+19sei+b5xcQrWlqG5Ws0llfoVkytLtW68hpXqk/efZKg93H5LFFXQEjTKrnCY
         HcibNI6zHIad4WXbDkC1DAmqhLl+VCgiHKd+ANqUez1jmD1ikMK2QxeuwlXg9ZfY9gY7
         0y0banLOyGK2fNRH3HQrG3maptVx66K4Ns/PnJjLqHNiGbDLrk9tNG48zVEuRQ+dbQx7
         cAjA5d42nyTg4FE5DtRPscUp0wDUAAAb3IEzxCdI9cYlSnc4pVw5kgseuw0kZzVFxzvO
         ZEqTf5HZ0qRhyNjJoMQtEPbsTe+Dj9lQtOu1Xya0WHjRrqcgaVKH1DxH3ILXyydRVMVk
         W8lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563459; x=1799168259;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zc/NbFAwQdSo8OCwMnT0d8nPGqErPNOQDHZnc0JDJTc=;
        b=n7b0/eEYuFunovpVxU9F0bP4SpzgE4ymx3oD0H0L+7Rg4xdt5Vyqu//zzXSgRl7q3V
         Pq3QSFFTmj+z2QZc+Lhk3VMDfxBOjy7XDGkbelXgDcERfIxARRfYoRnQcAiWCR05pdRy
         BQhVSJqEyHRIffnDJhiQ9NPHbTHChmmF5rihdZpGdSZWdFTf6dQkt3JQVSr2QdMPOJvm
         20O96/COart2tmwsCxzc9X2rt9+lPPSbEs5kR4iESF/xgU0qwo50cHix0x/MyJcXHK5K
         mR5nEX9uyRq8lji7t2nKXSsnR/vZm2xAS+sRUYfV5jzKXm22zHicxP1GMu8XO6gfVcSJ
         WHbw==
X-Forwarded-Encrypted: i=1; AL+hErGyw/OcX4+RA5hRjJ4Jd9wPy0H45QZZ7EiFsKYiTczM3JwiY0VMgpJ3/9A+I98IvRLif61cevTltFXfeWw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEQSjx6yo/LJgyRV1akXv29iFd82dZ0ykjqH+v9K2ULgj8NqrrZ
	ymWAjdXcnSqr0nhmcYPKO2236nCZnQXagLQYRBoIuK8ckVE3TMLARfnnw65DTtvSYI/mVuop/PB
	zV4uSfJ7YSJaabGGWOmnVJnDU4E6wNhSdu/uDVWY=
X-Gm-Gg: AZFdTZejp6jpkyLprC7wPu5DxdNQBRhkOI23ZLoUYWe0860EPhmZRIYrE6161nlsV7x
	nEVcSXH17ZaZZew6UFebh5gIhi0Bnx7wpCX9sF6X15Qgubl7N46LM2oSsTta30sUmiQz40PokU8
	lVS6sU5klVuXA2OEbjHhPnb4dZ60an4VKKAE9xtiupN0ibG7ssddb+SLgCzUtOVt9A1kgeBQvkA
	EAFFzx8DkMdNkuf+2DUUuruIbIyt0jJScmF7IC9lL1U2JRIZ1bJgUHyo+oU7UkD+HGGVMMBS6Wh
	GBukhPnJetLxWgG9RucQaOibDoiwR+oT3aNDpIZcKTFnGCizonZvkurLz/ubT8422wyPpuxy+2f
	Xl+IxDGLw9N+25qqTt4PwASZ+zaBVV29i/zx6Ht3blVUmK3XwybSI3TPrRhzQcVi5ZyKcLWhqcx
	Bd4bMm5fnBj/vEh2k=
X-Received: by 2002:a05:690e:190d:b0:67b:f935:8639 with SMTP id
 956f58d0204a3-6820eb71ab0mr8395052d50.63.1798563459063; Tue, 29 Dec 2026
 08:57:39 -0800 (PST)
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
References: <20261228174911.1571684-3-bestswngs@gmail.com> <azPNKQGfRZ9D6_0T@kernel.org>
In-Reply-To: <azPNKQGfRZ9D6_0T@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Wed, 30 Dec 2026 00:57:02 +0800
X-Gm-Features: Aa3M54q6MGc5TKl35AGj3gjNTAzUrLggjFZQ__JEvgw-hMB2pkXExoAtsN-Lpso
Message-ID: <CANgPUi0BDDOhREfR5MM-giPCOvpQMF826qsHoDAnuKyn4jYprA@mail.gmail.com>
Subject: Re: [PATCH v2] tpm: ibmvtpm: Initialize waitqueue before enabling CRQ interrupts
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Peter Huewe <peterhuewe@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, linux-integrity@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	Xiang Mei <xmei5@asu.edu>, co+f1852cd9e7afa305@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 11:09=E2=80=AFPM Jarkko Sakkinen <jarkko@kernel.org=
> wrote:
>
> On Mon, Dec 28, 2026 at 09:49:13AM -0800, Weiming Shi wrote:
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
> >
> > Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
> > registering the CRQ, which also avoids resetting crq_q->index after an
> > early interrupt advances it.
> >
> > This change was developed with assistance from an LLM.
>
> What should I make out of this comment and/or take it into account?
>
> You did not read the code?
>
> Br, Jarkko
> >
> > Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to suppor=
t IBM vTPM")
> > Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
> > Cc: stable@vger.kernel.org
> > Reported-by: <co+f1852cd9e7afa305@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > ---
> > Changes in v2:
> > - Trim the backtrace in the commit message down to ibmvtpm_interrupt()
> >   as suggested by Jarkko.
> >
> > v1: https://lore.kernel.org/r/20261217184504.3315792-3-bestswngs@gmail.=
com
> >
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

Hi Jarkko,

I did read the code, and reproduced and tested the fix in QEMU.

Because Documentation/process/generated-content.rst asks to disclose
tool assistance, I added that note: an LLM helped spot the init-order
bug and draft the changelog.

Let me know if you prefer I reword or drop that line in v3.

Thanks,
Weiming

