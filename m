Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A745C606A325
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 03:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=YuO6mejk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfP4Z2l0bz2xMt;
	Wed, 02 Dec 2026 14:53:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::1029" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796183614;
	cv=pass; b=Xb0IvGC2PqDjPAMuT6BPMKlgFpLHoccjPgFSJZaDrHeBzDy0kuzWDtQPubmrRHAtc6NONpxlaSoV3VWX6OtTtGqs9HmlgOBJEVARnwXb8E2tL5YB9rf895yTEoUxjvOXdHfaYln9EPF1boksa9OlilQZn6BTSrrCsA9FQzUMQwmVO9NEbFJEBOHsaB60CzO+CJ8BRIdm5tfcPhzm9kig8wk2LShiorskWEf8gikdNNUJxJT6qAN9iE8vy0SwUvXQ5euBm0giOPTKXprbXRe0u8T7pDVUN32rYiN3Tc1Do6JqnGqEx6ncb75ZvL8GTikl9CCy1pmjRNjfAH4MLm4w6A==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796183614; c=relaxed/relaxed;
	bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=D0lea4vx97D4gDTPDUc2EiWCgidIvsRnEMGmv1uI8Pz2QufCDoZcUTZtGcxz/tTQSL1mGMz2jPFo4yLaVyOmCTFyoJm/76zJrI0ZXNiY9vvhmUZdncmcb6QyP5OP9iziV4ROeXhChW/uyDTS1XpZZOoggHOeVrFVlrRjyPQZlmTxHL9VL5Drdqp/ObwOOM2922iWt8J32QEY1w3VJjvpGlhV87/eX8Zqy2uCTX+w4uKNMxiVh03x3QEyx9ZEB2D1XU8SdElKeLCFYbGTfoRM+D3VZ71lEdhu1chyrAS95nwozbNH0tQ0oGydUa/T6HOmjQF3SVNQ8ejtXm0com9fQw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com; dkim=pass (2048-bit key; unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=YuO6mejk; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1029; helo=mail-pj1-x1029.google.com; envelope-from=paul@paul-moore.com; receiver=lists.ozlabs.org) smtp.mailfrom=paul-moore.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=YuO6mejk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=paul-moore.com (client-ip=2607:f8b0:4864:20::1029; helo=mail-pj1-x1029.google.com; envelope-from=paul@paul-moore.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com [IPv6:2607:f8b0:4864:20::1029])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfP4X2sNQz2xdY
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 14:53:32 +1100 (AEDT)
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b413997581so8589701a91.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 19:53:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183610; cv=none;
        d=google.com; s=arc-20260327;
        b=QNM5nNSQTAOEq1Pgfv8NE5GNfmslL+VxDpAZX+vdIxNHmnhvN+Vvt9gEl2sCQoRBRW
         Wg43eMxqMOqUMvIGc8RxEyXPryVrDVcZs7rj2rZozFNuKD+owItOS8Nhwvg6W1BLCjue
         q8gy95DVJ92KTv1uQG4zYH4kcltOVeGZh29cKuB6X2JNDsne5f9DAhzM5ZXFJaJNVTbG
         0kn0KvYo4Eycv4Enx2GYUpomSWJ2AVHVj19Q0pOi9PTYRRxwXFqNpS9NrNW6wI44VKm3
         5SK5gisN0uMhmMqoUrP7DUg39ZHWcaWsX2OahRYd07edLiQIOqMXwSZ6BlVg7g8QlK1l
         PoLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        fh=iRMtXiISwrHJdQ8JGechU8so5atQGr05ThPFnTXGibc=;
        b=EHxliUzg0Id50kt8iWiFP+DbrL9e1P43FqTVGtlH6ywpBJEPdfo4Y69nho2tWAjZdN
         sRnyPn0f9KFpmqBgTq+/WcM860D/LyCXGmszxYfClw0bwbAW+K991aDN8JH5MuVNZolu
         IAbS3MW+mpqxCS6Vz5ehJYvvNGY4pPn4OLJCaC84U3ZGn8XdhOsyQeRSs2CaucVSU29k
         GU2TZRVfOaNHIKoVior8pBdmAdpbgWe23jB5aDT0XLfK2MmOrDWiXiMCT1nLWJS/NkiO
         /tMkHQfZFUsMGnCnC8tFHKRXqN3hbITez57iDS5H1docjvdxR/r2p4iRLGOE247VQvA8
         p/Eg==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183610; x=1796788410; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=YuO6mejkSHA/JSxUqoX72A9P2iyLnnn8/gACd1OLxMon+Mc8+zPxrPfZQJf23luZJX
         g/ftAuKblSYh8H1gvSKajy2jtVhCPHnCyRCf6ZUDjNYtCCh97+kS09syESuKkjEekfgE
         2/39ouCnXcW1byVvtdUpD9YZD7mHLA0RPKILS22ptmdIorpqGdZ/swZlkpjWe1QQpVpx
         2KbWCO/hqaun66sONWf2H7tPLpKKRMpeesPVLgo4DV7aDttixIzXHIxUBmlw1jcatpQv
         6Ndbfp1/Cu3pCHN0U1rP407r9KoKqXFREGO091c9fd0c90de8StywhTpnW4noO8TEU9F
         oipw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183610; x=1796788410;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=G3fTHdzY5ondQLbpSJVYAUIZh+J5Ky1gz49MtDf8yiRAuzRIH2kQd6RN+8gmWdj6Xu
         DGABwj/qIl586mlxMBpspaPeKCmzoUcNF6TpgmgZ5LHuMS3hvKWK0i7KJVK0s+HW8uqy
         sWFgx3CxWU8glwprDjRCE05eoaT57oFOd8/TkQ4W2kZRyZRkxgoSVFsqhd9tPsnzRgDk
         3wrDYm4Kv3Od1S3aiV3kML983+eC7pI0aoqaWrrG2mYHQoxItOkUz8/7ZBo5YrpaJ5Xu
         LndsAWnoN7VBTRUNOkca0S9X5WNPhoeM3zgBoDNBj0cxIc6rYQvueRgfqV2Tp8YmzOFK
         hmmA==
X-Forwarded-Encrypted: i=1; AL+hErGa3iqO1yNDakYTtN8ot8+UsEZcZzvExOOw1RMLYJw4AxESSNh1cpGF0akD5chwG+hXdZ6F7rwL6fF9+yY=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9ybryLbklOk7YSi32UH41tmWig1cz5+oJgBdg1/fWolRtiGGNe
	V0qTb2h2FNIMkpeJZ9d/pkyY76UkpksLvpcvv3+u/gf+gi7TVzWjZY4ZYb8/WHwnAAcedW8tfAi
	RrJWTS5gqgm1V55xp/SE15DJfMHiEUxPlY/ESJ3OT
X-Gm-Gg: AZFdTZfsx0X75KzCaBV1LL6xdyNg1Lt/PNSrnL7/lm4g2orEUcxrekIRm1bIlaDNaMR
	7AlY15XRaIrOLgyrbIqdGiS7IveHAM1nE/i/lUdXXaie6sTrdh29f68H8ni9avNppXh+6W93P7/
	qjN6bRLF7cJg7TgXWU55f+fwFdnYzlkvF7zd8sJPBinp+rrBaHLITreEkJqnxFne6CdTw82Ror6
	SAKBzZVJW02sZBdkAa4Ko8hWOjNZCer7Z1/SnD+vthfnY6aH+qeYNIBH4yoYmgemQv4KlZlvsp4
	d5pDAUtjZlMxiUgv+WkUXGQrKAUb2W6z071Pgqi3c5iVEU4E0ASxojNNe/glgVryNroEwvXa52t
	cOAg00kZv0K03wysTP7qhMoq50t3e4+X1B71XAQVAsbK+9YHIAlwI9OsPzO1i6ys8PGV2
X-Received: by 2002:a17:90b:1644:b0:3b0:ae41:2711 with SMTP id
 98e67ed59e1d1-3b41c911824mr38227005a91.24.1796183609731; Tue, 01 Dec 2026
 19:53:29 -0800 (PST)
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
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org> <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
In-Reply-To: <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:53:18 -0500
X-Gm-Features: Aa3M54qXNLa11mW5-PL34ooS1lFeTy3AYUCTJ0H2BEELNWwT3VEgSOopmIOJVkY
Message-ID: <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Juergen Gross <jgross@suse.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, 
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, 
	Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, 
	David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, 
	selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Move from the deprecated mmap hook to the new mmap_prepare hook for the
> policy and status files.
>
> The policy file only sets VMA flags and operations. The status file remap=
s
> a single page, so use the PFN remap mmap action to do so.
>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  security/selinux/selinuxfs.c | 24 +++++++++++-------------
>  1 file changed, 11 insertions(+), 13 deletions(-)

Similar to the vma_flags_t patch, I didn't see this get picked up so I
just merged it into the selinux/dev branch.  If you are merging this
via another route let me know so I can drop it.

--=20
paul-moore.com

