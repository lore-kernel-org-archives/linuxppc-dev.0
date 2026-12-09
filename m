Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1F2606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 05:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5yjQCmO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkktY3QH2z2y7W;
	Wed, 09 Dec 2026 16:29:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1233"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796794197;
	cv=none; b=EJyU+GXiQPFYRRb0BTG/9Os127UbERKNoVAufLxnQyZBst4csPWNv9qGcGwAs8fsHyrsTDa4ArFfj2jVzMW7/8GV4idf8QPr22VYXSYV/mGWzgTSa/s3r1O2xReTdh9zgf/ia548SK8xZdy6q0WScy6SfF48+uc7UdMiRIfdWFpHOev6A4t/97lbrZ1qKbtShKZN5jM1GPFzoaI/lYjiz8z8h61XKRj350/Oy070W+h6jwokBMMO5lwzjQPEvBYeWlw4Vt3wnvsgkUJ8dI9J4l4JoteDFhZsh2l3ZOY3sgCEBjRbeq161qI9CmaJHFRmt8/YGmodPVd6JWOZo0aMDA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796794197; c=relaxed/relaxed;
	bh=T4mCY3T4Mz38x1QN7YFC1KuhIEfXLkmP89Ap53zm3/I=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=XnAi9SNCxC4b6uGsn0qI3MYCrUXVcjvNAQX3U0TqRzhW+7YnWqMrg5QdpiA55IgjpWWtE/IynxFgc/kdY4FdrAIRuGDyrdklPjA0CbOqGJyTRRQ6EogXPEtce5axEIbQNrnapnWm6W+4L3kmczGKT+B6md2kY3Y1alN+5fsslpJAEwu88SCb/L+KAbKRWGUa8RZMhgVL5cjYXHi8oI1XETHU1O78Utvk11X9sQVYDB4xavMkRdKDROcdWV/4PB5MdxQ0ng/d6Y1hIVxnQxPIxRDF8h86z+CIEzsJ6+NLv/z3xbQzIXkvtv7To7wCIIC57Nbn/j6L464mzcrI4SEmoQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5yjQCmO; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1233; helo=mail-dl1-x1233.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5yjQCmO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1233; helo=mail-dl1-x1233.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1233.google.com (mail-dl1-x1233.google.com [IPv6:2607:f8b0:4864:20::1233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkktX3n5rz2xyj
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 16:29:56 +1100 (AEDT)
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1056615c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 21:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794194; x=1797398994; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=T4mCY3T4Mz38x1QN7YFC1KuhIEfXLkmP89Ap53zm3/I=;
        b=Y5yjQCmOrVLiP2TMtOGR4Lvnw/YG/4Mh73ssrOmNFIwpvvbZXDgVbLOtW2qvRorkZ+
         q3QFVk/BMQqWUcM5oyO2WOQgbk5Y+FiKG5xL3FQMDjRMQLXk4q67FdC5vI7DVlV6fGcC
         RczYJXHZpy/M9vXgWdXeT4jz7RHPBxDaD54aDx3SpLi0BSXAt7RysLx8zVPQHGrQ6xXS
         tL5CNWrEntxCDyUi+w8P26eV6qY+RQ38mMZZaOgQhUunR9UmFhdKR4EvmnmVtfUc2U7F
         8CX0CufKMaEL+HrFF2Dsd7OT5oz0LtfjZFA8jXNXUl34eeotQzYtnpvWcGqRv7HuijAc
         Bsng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794194; x=1797398994;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T4mCY3T4Mz38x1QN7YFC1KuhIEfXLkmP89Ap53zm3/I=;
        b=bDQUFB/7RUlClkFvs3TWFAgkGpFJq9lPm77WNM8D4Lg4EUroabfj9FSDOzplrg22CI
         N2B6gswcQuO6dp+adDUzSH1LX4sc7xmojICnuvCv+edPwAV/7Y327pugi1t3RYhqUAfM
         15M8ZI+XkYeeEUqO2lrm9D/4BE8yidFWYSDk7SWQIq9IgwcX5iFUdk0SGuoeYQHxFqSM
         pi24i5+oaZ4bsNBZ1J6tZb906hIyYV5hCF+PeBgu6Io4hLEGVV0EvFPD0n6etmVV1/f3
         4oMk3jPSwuerW3UOJCAI2Xev6epHS+DvFmdq9MdYNmDQEvYT+SVrx3DUnPjBkRrdDPp8
         5Zgg==
X-Forwarded-Encrypted: i=1; AL+hErHax0AV8focN7dOyq34xeJdEqo+vJ/vVEHh59DPmXoYT+S1xCbcS7E+1D/KZsA9LdKNXZHBYDPL0rZixHU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEXHbKXPwB8p23wcdMP0OcIJxhUuuhe5AB6hXK8G+xZEHUtbs+S
	SUCMoGF57lB7p+6ftfjmn2tojI5x9Bxp85vOOYO1CoBmerG+I89U8q/P
X-Gm-Gg: AZFdTZfBS6wAP6b8ZGgxe/pddRdM2PPBcvqaFgSZtzUb7fTQDVdUhyROLd4teZ+PcCG
	IErerm+fzuN+Hl7dzydmKWzF3xS58xldkIuH41qAJ/2CP5+yL1KvONYfPxVRyjyIhSOr4/b1fXA
	ebzFkBYr/kuQLWXCUnKr63La6c/uRnEhJJHrV0l/4JnE45qY9IG8W5Lk1Rr/GY7Mo7CG/3C9/Yf
	NYcuI35FjtOmeRoVT5SU/cISqxrwEeQXo/O86uz3Vgu/uZzs0Syn5bupdpbJzIc8yBoRnJPeofz
	FQwpJN9Bd44jCmc++FC36dEawMDWpyQIEAyXjfHDddOFsHs5ZbWo5Hda+CAb5GxGhOhhhdHVPfg
	lceIa/GnTmfgRexkRm7BUoHEM1WCbasfVaL4czNOEpsVod43A18K/Gy9ZvfOKrJL6sCAmMfH8O7
	it6RgdL9RkLldXGqYlOeE7RJzv7ZvSJMnx4ZeiVeaGxAC6NX+bLRlo+odGAWeJAeN7rmFab8jk8
	ixCtaG+WdNYvUoazmJ73tR6uTU+Bae4dXROvcAJXrYpnb9soQkbWEbQ04gsEq3EAk2XecWUZuTQ
	Vjr2N0CqhzTTny5zsKVgh7rVz18=
X-Received: by 2002:a05:693c:415a:20b0:386:a0cc:b97d with SMTP id 5a478bee46e88-389bc2085famr1810662eec.4.1796794193806;
        Tue, 08 Dec 2026 21:29:53 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2683fsm4275063eec.9.2026.12.08.21.29.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:29:53 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Thomas Fourier <fourier.thomas@gmail.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, Olof Johansson <olof@lixom.net>, Jeff Garzik <jeff@garzik.org>, "open list:LINUX FOR POWERPC (32-BIT AND 64-BIT)" <linuxppc-dev@lists.ozlabs.org>, open list <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] powerpc/pasemi: Remove pasemi_dma_alloc_buf() and pasemi_dma_free_buf()
In-Reply-To: <20261127091206.13045-2-fourier.thomas@gmail.com>
Date: Wed, 09 Dec 2026 10:57:42 +0530
Message-ID: <ecbruipd.ritesh.list@gmail.com>
References: <20261127091206.13045-2-fourier.thomas@gmail.com>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

Thomas Fourier <fourier.thomas@gmail.com> writes:

> dma_free_coherent() is called with the wrong arguments. The two last
> arguments must be the virtual address and the DMA address but the
> DMA address and the allocation flags are passed. If this function were
> called, it would call kfree() on a DMA address and dma_unmap() on the
> allocation flag.
>

I don't think we need any of the above. 

> Remove pasemi_dma_alloc_buf() and pasemi_dma_free_buf() as these
> functions are not used.
>

This is good enough to justify that we are removing unused functions.

> Fixes: 8ee9d8577935 ("pasemi: DMA engine management library")
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
> ---
> v1->v2:
>   - remove the functions instead of fixing them
>
>  arch/powerpc/include/asm/pasemi_dma.h   |  5 ----
>  arch/powerpc/platforms/pasemi/dma_lib.c | 31 -------------------------
>  2 files changed, 36 deletions(-)

With that, LGTM. Feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


