Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F8C606A322
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 12:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwUzlCBU
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjhT26JJwz2xNC;
	Mon, 07 Dec 2026 23:37:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796647062;
	cv=none; b=B6mzTid8CkNKL88o5SFWilLcd2p/th5sj2Vzj2RkVG20oFd3dp4+H1VL8uOdwub8ZrZ69bZ/P+i/3Gbbjw8sfq+GzBb4tPlQrFBcKgSGaq/qIZhCdmORiZjYDsW1OdXuicxvIft+7h23+WN3o+OQrv4zQ0HQ79MAHt91AvmiJiOBjTZLLMBajx5UcYhJxUd8A+D8JD50y40D0KQwqQSjGhEkk4YHCcyhMUG4UG/tUP19v17e4Q4lXK0zPxhE6KLoJAHJkPSm3r4iAKcTwIQA+WdKtueQVoK8HcZRn/dGOZJJgKMA4/N53+VrJfYji6DjkV0HZV3cILw6gfSAHewLKg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796647062; c=relaxed/relaxed;
	bh=FUlZmzFV6snTaCWjOfpzs9i+WGJggts8vLekgG8Im4M=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=Mif76SV4k5DVnka1WmIwBkiRfZKyj+ORufMeFX4j0CuppTiKkuLkhkfetsQmYMMqRW+oNrvgUpRNUy285/Vma+yubpFRXoYmyo0VzXHOjFvubreDq7jvY6gG4E7YuthYZTnwaGeiPQsEocffAyGO3LOOuleKo7UGeva10EiH2PZO1G5xa3NCw4eiIXzQbg22oDJRB2vYviBc/TLbgA8tu2OqP+OfE89Mto1/f91ealiSkQmKSDOUP7xBl3zqxr7x9720xheHt6MyORqKto4YCN3MXHywk5UJ1D1GQ8XZZxCEo8BYd1K+vl6lEEZ10ZD5RoI86Nnnn0WvTZB/Sb5LDg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwUzlCBU; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwUzlCBU;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62d.google.com (mail-pl1-x62d.google.com [IPv6:2607:f8b0:4864:20::62d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjhT21GMhz2xLh
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 23:37:41 +1100 (AEDT)
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f066274caeso18578575ad.2
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 04:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647059; x=1797251859; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FUlZmzFV6snTaCWjOfpzs9i+WGJggts8vLekgG8Im4M=;
        b=LwUzlCBURlEIZwVSYZlDYsRlzekDSjduRnkfERIrJHbK1yWFCzEXbkXDRJoDoc4qJE
         52KKon/yj3DIbW09jUr/RchjWYN282FbWFkCuLiv+TWgneBJB9p0u4JVock4k+ucDc3g
         NtZNI77A+ZV55zR80cBxToXgANOC5ngMfVYK+MfWctOfb6d2DqU3UhSHBipw/A5B8KWP
         zCxeGerfr7VqY4u5H9c7yEEEl0Ev/F5DjacbYOrbPJevplCg4JHstjt4Hxh0oZsKuBTt
         EA+OQysedPuDMVTISZbs3v1sQarAT8o1tQjot22csY9lb1nqsTOMuZ8Hw9EDy2JRe70V
         p+5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647059; x=1797251859;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FUlZmzFV6snTaCWjOfpzs9i+WGJggts8vLekgG8Im4M=;
        b=snYkoQgWjzuulf85U5kVbecj59xYpT+JzgX2RmGLY4dDLXrlJ6GPzzUGeHOryxcVOS
         lReIOFto5YtFex6ykUkPoAicxS/uA9NN0WYB1o0ZLETwbXQG8Zhkg4C6jIuoJDQ8KcGP
         MX4h4gYz4TOj7c5pudMht/0seKid7UMjJM0hxDCCk4xuVeztv7u+0lWx9yIQXhIThIwa
         nLhR12lkICHcOnKAhnr3WGDwfcUy9qR4eezCf/6trZ632mbcFRuYzdOdu8o4mmAXysUy
         UPWBEALp67EbL7+ag9yQW1DiS+6XX0AbqTW6E6WXwCVn1RzausaSwSn4BceDYfHxRR2R
         nNpw==
X-Forwarded-Encrypted: i=1; AL+hErH6isMMMq6IEFQNZRaRCwEd4CCEeD4W9sphxi205mBQDMwOdPx7GSo+rVD2hewLpITX92+960QIyWE+iDE=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEs4DkBK655ZJGYcCXV/1aHgtupSzEBrJOfLOkQBcfbG4u9lIsg
	AWruDGkvnfioLcsgunk41nboNu1us/a3aTp+1p9HtXy76umFiCQQYmmG
X-Gm-Gg: AZFdTZfXHmoLKiT5cTb54n+8hKK/Puu9UqXYx6juEVEYT3uZ1P1sJIBzm0CPap3UcgB
	a/mtH2MVUCajBO3boemgW3cConbH5BDbLY4FTOM8nKD+BXOWQrw6R1mvO5xA1eb3s1wuR9tL/5C
	YgwhGUDGUuUyxgVquSf6vLp7HK6fy8fub6chtsFdSe4BT/Gi2WyC22AeDZdQ9gura4TBBhmDxF+
	00TwzKBUDxuMHpxlLSnWq+gx15gDtjwUK6Y9QWjZY/uFH1CZpNut2ujbwbwlaFSZyxAxilU/iFs
	1tCRxAUD3ulEDxqaunpta6JGRw2yabXq+fen+KdKZWGv6xW4VTWAgUjLHASH3gdrv1fgEXeJmUO
	B/08A8uvwrHl7YAi7NF4XEP+lyB/WckRZeCBEBqjeOfYTIJD88k/T3oJl10kdbyIhv0momqtKql
	wyAmGtLmFps8fHAJH2YdMkR10NtCC44ABa1LX/q4KtRVg7EV+0nhfOrIomewrowfjPO9OTkCbo6
	S4VRfIfHPCu7gVzEoGk6o9iatnGYCsrb0c5q+I9x3aMik003d/3BG3voOVr3MgqCJyZaKV7HwCR
	C2u5gX2MpdaHsuWsGPF9ISqC4KPY4Naa135J9GO8GZGr4m0Z
X-Received: by 2002:a17:903:1aae:b0:2ea:8265:7320 with SMTP id d9443c01a7336-2f1ba24f41emr122540085ad.56.1796647059103;
        Mon, 07 Dec 2026 04:37:39 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941759sm50136705ad.51.2026.12.07.04.37.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:37:38 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Narayana Murty N <nnmlinux@linux.ibm.com>, sourabhjain@linux.ibm.com, maddy@linux.ibm.com
Cc: oohall@gmail.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, sshegde@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 1/1] powerpc/eeh: Fix NULL pointer dereference during EEH event handling
In-Reply-To: <20261205053302.59009-2-nnmlinux@linux.ibm.com>
Date: Mon, 07 Dec 2026 18:05:28 +0530
Message-ID: <wlpluv3j.ritesh.list@gmail.com>
References: <20261205053302.59009-2-nnmlinux@linux.ibm.com>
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

Narayana Murty N <nnmlinux@linux.ibm.com> writes:

> During EEH event handling, eeh_pe_report_edev() may be invoked
> with a NULL result pointer when the caller does not expect a
> PCI error recovery result.
>
> If the associated PCI device is no longer available, the error
> path unconditionally dereferences the result pointer to set
> PCI_ERS_RESULT_DISCONNECT. This results in a NULL pointer
> dereference, causing the kernel to crash during EEH recovery.
>
> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
> ---
>  arch/powerpc/kernel/eeh_driver.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)

LGTM. However I think we should get fixes tag added too.

Fixes: 1010b4c012b0d ("powerpc/eeh: Make EEH driver device hotplug safe")

With that, please feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


