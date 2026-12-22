Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1370D606A33E
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 14:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXIAsAZ6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtxy15Bpxz3bcb;
	Wed, 23 Dec 2026 01:16:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1236"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797948985;
	cv=none; b=PIrG/lXE10hI55nVTBenIuDiYmCf17tNTM76W2lOd3gyoif/serRtlFK0OThW9ltzcNKg1bvbDjEwhqcVE7i4PntaOtQgOMuTCEcaEonE6sh/qyVqP3bexQkWWHFrmvJnlAsKvq5tAuDiuWv6hRdDHjiFdaOhDCXnnLhR+oPKZsRF+Ill7X5t/4wUqx2AX/VUDK94YVJqyr/z9qnb1wSRbCHxF7R8IANJHnEhRYOjGAPvbtmRYl6hmySYwGZRxclG5WQaeCMMHBOrEo2RF0iwB9z8JzqUdBCdOXT45PNiTligqe++GafHxtHeRt2iKT/VRKtMMjdYQuSu/5Jl3MCNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797948985; c=relaxed/relaxed;
	bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=HUraCfBVLSolq4M68GYlbaYLs3JxxL5oRVW9HeZm3v0F4yJ8hC9VuJNUWZNfHSS0Cw6PfvF9ZbZNsyFWFxIDBV/uwwAiCdsOD+zA9VCsuduZBqZX2KjATIXmBwB0NHN6W7mVF861Cc7dhfbe86UwY6gdpL2y0cTSUFzNIdjqxvmAQsa+OYs/+Qw/uZ69b/KuWiyIdgYycF2nUcQr1iGm2JYIjOxXA1d4Kd9eViesbF9/U2I5g+hcDUhltYh1MPYquRpLJYLE5frHrjcghKq0vxym+5x9MptEzzS7or7Mo1fhXfhjGMjh+781YmwQjy4O52n249RSlbD6hPXQeSHLBQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXIAsAZ6; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1236; helo=mail-dl1-x1236.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXIAsAZ6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1236; helo=mail-dl1-x1236.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1236.google.com (mail-dl1-x1236.google.com [IPv6:2607:f8b0:4864:20::1236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtxy04f39z2yjn
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 01:16:24 +1100 (AEDT)
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1071762c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 06:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948982; x=1798553782; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
        b=DXIAsAZ6bBGyArDChtTePFcdSmujDShmYOYkR/eWYDkHUoyqf86iuvnhUsZD7IaY4S
         9E6oxbsO9VWK0Ae0DJV8EedHC20NOpfGzrEbuSha/F5KjJm0pPFZCDExP1MUZEAuzAwk
         WxsD3ruTnfiHhrY+BEmHH1La7dZjZ+89cmlC7XT1DwE6T+R4EHupUuoOxi7vlJ6WdtF4
         zEoIzErqxoydLHf3xfq94S0+dpkySJkTcLtYDPAfTgbObUPDNGbSfaawfmorZ7pZqExv
         xIX7++N1Ju+JgwtZeWAzT2GqPU7ZmiTfomajcNiRUZjLXu9Hyqp7bCYh8reHqN3zvHN2
         1zrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948982; x=1798553782;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
        b=xIwYhJsUUszFkR8MOVtrLD0UBuVz6GzNZR+TKGVX5v5BndF6B3CsiGYzdSE+ZDobTO
         rvjD5TzlAHcNsqw/lW0VYlCi5zTi4EaEnxXjkgw5P5fwnp+3oCQjWSiEB2cgF/rjn8Qj
         4t8oRp45PbaxKEFnZuPK4c9bUXQXAc2pvX3w54s6M71TedJUL86gEn+v62xMTtdbmEhU
         ZdE+6+HrMo7a9FuI5tThIn0pvVWxriu7JSfrZS7Hv9FqWF+yjUfnm5fMSJKD4pTmsA5r
         yH+AG3fGpyj10aVzjC04cbh4dPiktZQjp7CR/RNVpY1KNgpy35XWSquxxUvxka2yN0md
         nnkA==
X-Forwarded-Encrypted: i=1; AL+hErGL5MHRCTiiXtE7F3K6Zgh6YGwJ2tEYGeeXmh6pjbuQE4x5PvHhTwBUDdkNyDUr4tC3odI775mWrjOVaCI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFxy/1nzyt4EIMuvp117ANUaiaTBi/LvjE1ToP+5UAYYPndy8TV
	lsjcoJWycmShS3E/i3fWhXHkP3fszuL5Jv3NLw/IEJDoNwf4449AxUBV
X-Gm-Gg: AZFdTZe9o4B8+2tWg1hg6DI0WvY4KHxC9SlAKvshi0RRgIXJZOusXB018UKxE0bpZGT
	Zr7f2FVEy7itvcoV5AC/aVETcOB8I8I/2zfmtbeigotiEi3+0IRiNyhgAAxea4Wm4RQwWUPlq24
	M/tRE4sHDEB7K/m5wpbk4CCulgXMut5BzU+SjLB5U6cbedc+X0IcN2BVH4/MntS4q89BB8jobAV
	YSszsjHM5DThCy99cmHjgGxxuQAQiyHt5zdAqoL9Sfeq3ajm41mlXQRAi/midoaO8itTB/DNM/Q
	lXPYze1mOkW2EegsA8OceiSEf/DXoWgY7Y1HwWLaDUWwD0p9GbKIHzM1KGTgVvuxWw9VGRRblRY
	JESstVL/yfVIwsAYnC84PiFcilMh/VTmTBGCsLJW0qzMOtR7a7NI6ND34+EcU0cBlwcIdMr9bdX
	VsfxUQfd97/1Va6ZvgsY2uNZwCcwR+6pvDDocxxKo9xKvDQ8dOX95Ooh1gQoOEZdBYpPNVORw8j
	rN3z3RAZzcRct5qDMXCAq4e39usI5CgZbYfqeOBNXg4HRQtHuINaCZUhQ/gcqELSj0/k3E1V3jD
	0DgZ5kGLL/tvjpHd6RlwUmDkgnfmb2oIa1HsEMT5FjRSpH0b
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr2933271eec.4.1797948981693;
        Tue, 22 Dec 2026 06:16:21 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm33666206c88.7.2026.12.22.06.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:16:21 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Alex Williamson <alex@shazbot.org>, Narayana Murty N <nnmlinux@linux.ibm.com>
Cc: David Matlack <dmatlack@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Vipin Sharma <vipinsh@google.com>, Raghavendra Rao Ananta <rananta@google.com>, Alex Mastro <amastro@fb.com>, Sean Christopherson <seanjc@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, Rubin Du <rubind@nvidia.com>, Josh Hilke <jrhilke@google.com>, Shivaprasad G Bhat <sbhat@linux.ibm.com>, Harsh Prateek Bora <harshpb@linux.ibm.com>, kvm@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, llvm@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, alex@shazbot.org, Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: Re: [PATCH 00/15] vfio: selftests: Add 64-bit PowerPC and sPAPR TCE v2 IOMMU support
In-Reply-To: <20261221080635.07eba344@shazbot.org>
Date: Tue, 22 Dec 2026 19:36:03 +0530
Message-ID: <jyl1csvo.ritesh.list@gmail.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com> <20261221080635.07eba344@shazbot.org>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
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

Alex Williamson <alex@shazbot.org> writes:

> we can't even
> get SPAPR support for patches proposed on list[1][2].

> [1]https://lore.kernel.org/all/20261204102826.6541bfc6@shazbot.org/
> [2]https://lore.kernel.org/all/20261204101403.6ab8973b@shazbot.org/

Hi Alex,

These must have fallen through the cracks due to work related travels
during 1st week of December and then working through several other fixes
and patches to get in shape before v7.5 merge window.

Will get to those soon! Thanks for bringing it up.

-ritesh


