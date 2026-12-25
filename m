Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F49606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 21:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJzFd4T6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwyn44Xnwz2yDD;
	Sat, 26 Dec 2026 08:00:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::a33" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798232440;
	cv=pass; b=YxdS3CztY7b7m2TXO2PyIlOmN2Umd1pqGNqXG52xeKExZzLRmfbG97E+gQW4Y3FDU67Ktfs/GNJUsnQ1ebFJXJLSofyKkP7mjy55lA0MT6SEO/dqR3crhVFACKVv9xWRwo4FTYTov10MxIx5g6Yl+pxQLhDZqthmmK5yM6P5uyCHm9IraXZDpSOXos4rAT/fehzViDvCJtrg292Lv4IrQX4rDkcg2uACgcPa06dgLx+gTRLluA6mPyz1LnrfdtoaOVjAR81K/aIIFRLQXaetQA+OJnmYYYK2Lrjppw1hPRZBX594DLHftQCR2ViY3f6tdNzXt6MxLPzi1F10LX9NlQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798232440; c=relaxed/relaxed;
	bh=7U8c9eA76xBqC8PUcXPzM5IQr/xq6ByZFtSU+AmFaGI=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=iJDrvt2lUwd1+bzussR9ILvaWHHG3y9uPfc9Lnxkz45K9V1C9DwQSjuKoCMdMrf2lBqNAsyUGO8yZXObpYOMfhdTZnfZA1I+RRZm19ReBPjY1usPCWUB9yXTX2pXYQkn5wDwjhLP4K3p0FB8ANMdS+mxS6S9+WR8/X8TSMeOEYxEb0Cdz9FY0OpZyQfO5n6RuVJh+fCcW2htGcQoV+d4inZX2eOTX+v/lrxEBwWwAc3wDCTubpNSx4JlqygYMJvYsTa+f13l+2dXXkP55KIsgm1EpoaBMfKU65LMONHqfE1DcLClLYYec2liQQ+/Mhcab3UahUf40GU111IqLil5bw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJzFd4T6; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::a33; helo=mail-vk1-xa33.google.com; envelope-from=janntasticmug@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJzFd4T6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::a33; helo=mail-vk1-xa33.google.com; envelope-from=janntasticmug@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-vk1-xa33.google.com (mail-vk1-xa33.google.com [IPv6:2607:f8b0:4864:20::a33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwyn31tZGz2y8r
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 26 Dec 2026 08:00:38 +1100 (AEDT)
Received: by mail-vk1-xa33.google.com with SMTP id 71dfb90a1353d-5f1cbc9f25aso1087200e0c.2
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 13:00:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798232435; cv=none;
        d=google.com; s=arc-20260327;
        b=pOVUGeb2VJZTq0j8yOc+0NfsJQVRX+k9VOGh7MjtueT6amUafCKlWdc/hlWH9dEm/a
         fgMqxd/7dN8ufuCrAKvfJESijf1oI7Wby2ySXjawkzheJkPFIiNrXSmdXugsg2shD3aY
         xlHvd2NGh0xgoD6IU45Fgu5kHAGeJfVAQ5GZtfD0n2T5LGxzo84RCAUuC6kOecKH9Xn0
         Q6P2Kb75YUli4u3lpmjB3TDcLH4TgTFtrbgW5JHYFcJM0CWrpuEHz8AAqQgoCLOF907v
         tIGH2v3q1+lEYt41+nb6BKMcfpsQSdonvI/af6sLWEUr3eucGmVUxftO89ATj+wxc1Fo
         syhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7U8c9eA76xBqC8PUcXPzM5IQr/xq6ByZFtSU+AmFaGI=;
        fh=5CeLm/oUT8kB9JuSewYJD2QKFQOqqQ339I9jMZ4/WsI=;
        b=VMTWbC3YRh9j9zUIMBUyjxRVsVFJsKPs8TxbxPWNEuDp+rmriTRQU7RLDACe+ML/RA
         Q0UrMl+uWswo2RepHML/aKNyBiyPqfeTaY8CS+6FSMC+zQWIfyNPNvhiWVJXH3ocGgMd
         q51oVDTyomxf1uXa+MrcYhui4zI0O+6J1NT4/wLeGkyeVEuVeZwCuipT2Rat5G5Dz7S9
         6KAGnMf4h1TqmT+8OpaQgXCLSGObs72t6ViISYCOXqOrOeYYdI40yRru6fQOvteDwgPn
         Ap9otIEYHKRkAGoQNDrzYcHq9aSEWvDMxzRNsDkFa12TCtHI/U6hR/cKhWv6JOmvV7gq
         tNlg==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798232435; x=1798837235; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7U8c9eA76xBqC8PUcXPzM5IQr/xq6ByZFtSU+AmFaGI=;
        b=HJzFd4T6SpEajPIu24XZT4o5ydHKCAZU/fQWAx4p0EuTEjV2zQiP8jo3iXp5NqgJcj
         gduLWrBM++8QSklKssZ2s/ZB+PqtVPt4NpHffkBdnq3Y7KnBKpU8Pjsszb56wk80+WXq
         v5q0ILa6IANwOHx2Zvgr64+nQkcgHBaNOMSzmBOpbDZ6h+Xsw6ydRSZy/a9SbrzFED4T
         1ICzB9GATc1PQhNbm9RY4IFN25sO8Q+hhC56NkdaB3BV4acFn2DkvYcfKvfcjxJZIqmg
         FubIezzkGgHWuWp+dXxNd2bbIoQsmGXMQ9klX/g1e9tmYu0T1WTkl09KmfN09V3XEwJN
         l3yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798232435; x=1798837235;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7U8c9eA76xBqC8PUcXPzM5IQr/xq6ByZFtSU+AmFaGI=;
        b=VOA6BcdbdXdj746eKvxcq23zXhyNPgjCa79F7q7OoqTKZygZcTlMUHuUWcovkWReE/
         M9YBCXFBWZZ5v0lZ0O6dIaIJ9LfikwSutsm/VsJ7dKCZsotjEDKwMY0VjsqmEAYstIIb
         U0z1skcX4FsLZ5adV8mzmjBd01ohkQWr/u8VTGDHe6qkv8SF4+m9ZelWHKoHNbKtSBof
         aQkpmcO5xoHz0YR1uFK9j0u0gRWcee2vK4D7hmu4QiWjPTJi53INz32ys4Nk3IePk3f9
         8wE8j++oKoYkOuCoT6DEhDB/T7g0mexZ+qtm+U54wraM9fSoh1IzrqarzzyZ47cZOmGm
         shSw==
X-Forwarded-Encrypted: i=1; AL+hErFh4M0hCL9/OEKL+fPeuUDv6/1UAo6Pmn+Ovjq0H1DKMigLDkzKRQ4VfNYQgdHMpAtfNpx7Tqgwc/WSTG0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGNKkosBZhVqzT4pnTa4XHxtIA/lEOLydLZPdnPX5OOVjyshzyD
	mVyyddUbFN6+DH3ctrMPEvLZ19tTN+ocmkm8w4ayjJBJzTQlT3ai5z1FsIL+eCrm92E+2G7aFfN
	esnoVpEGO3nR28nh2WsQPBmOELkv9UrE=
X-Gm-Gg: AZFdTZcDZu/8286Lq/cRcZMwZy8qVtIXZoGaWV1JIIjULR+3XPi8XLr/xeRumKWwVHS
	MH0mHkz7Dq19hvtmOTac29osffjMPQFZZfD0Mr2PdJLLLkJez6OqfmaiUOEtCaZdtTmTYXJVn+H
	ehWmROS321T5wVL0pMiQw09JC9a2jzYAxJRlF7MjlD82OPPv03/HEGgxC/anbIjBcdt6YR1NaC+
	RCJCxcKN4XD7iG11zTCvqxyHOwcchORSjoAdr3mwVmEXKxmWDblW24yfzfPgO5T0t6GoTkrchoe
	gEf/Y8rE1K9k8PtRQ9tkY+ctyDCx96XGKv1yfz73PNuh6IIKgsAzQ5YAh3mqmM1Avg6/+uvK/DB
	okoC2PLoSH+u8V3LzX7WJjGEr7nSMqaXl+6ULa8XGdDMdoc3BLsaUqEE5KZFkEh6GF2arxXBVrA
	Yi8g==
X-Received: by 2002:a05:6102:2b82:b0:7a2:7ccd:280d with SMTP id
 ada2fe7eead31-7ddbff8d27dmr3513605137.8.1798232435543; Fri, 25 Dec 2026
 13:00:35 -0800 (PST)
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
References: <CAE4y3e+qSEntDi4ZbOfbyBdfDdwiVnKSwn5EQ+TVCqCAra6dPw@mail.gmail.com>
 <9422d3c7-b4ef-4d1b-ab70-181cf3536577@kernel.org> <axV66teSWm4kywf_@kernel.org>
 <6c5c03ea-d151-8d1c-166b-42210a61edef@linux-m68k.org> <b69e0f8d-4dbb-98b5-37ee-4b90016f6590@linux-m68k.org>
 <CAE4y3eKn+tvQQzB4dSaoJuX81AsC==TmHZC4JjW7smrUg0cUog@mail.gmail.com>
 <CAE4y3eJ7YtiHZngzR1RrWmr0MOYquZ_e84SyFawcLDhEw1NDXg@mail.gmail.com>
 <76858757-c4f0-41d8-b1f9-394726b79290@linux.ibm.com> <CAE4y3eK=96gy6ye6YsW=V6LyKdozZOf4iOQyObi9YB3fvigKtA@mail.gmail.com>
 <e618949d-e357-4b7e-a453-a2044ad6f6ba@linux.ibm.com>
In-Reply-To: <e618949d-e357-4b7e-a453-a2044ad6f6ba@linux.ibm.com>
From: Jann Goldberg <janntasticmug@gmail.com>
Date: Fri, 25 Dec 2026 15:00:24 -0600
X-Gm-Features: Aa3M54oFIYclCeHmqxkkAqIrBvuS37owrIfN0DLWkLWw9cPRNkR6DmV8OEZRoNI
Message-ID: <CAE4y3e+ZOmYyD+0Kic6GfgfiPr6Key8Xj_+GaTF6bjFOt9MThw@mail.gmail.com>
Subject: Re: Power Macintosh 9500 Regression.
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: mpe@ellerman.id.au, Thorsten Blum <blum@kernel.org>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Thorsten Blum <thorsten.blum@linux.dev>, Finn Thain <fthain@linux-m68k.org>
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Maybe something like below? (Completely untested)
>
> ---
>
> diff --git a/arch/powerpc/kernel/prom.c b/arch/powerpc/kernel/prom.c
> index d218c8cc1f73..e98802d912f0 100644
> --- a/arch/powerpc/kernel/prom.c
> +++ b/arch/powerpc/kernel/prom.c
> @@ -378,7 +378,10 @@ static int __init early_init_dt_scan_cpus(unsigned long node,
>          if (IS_ENABLED(CONFIG_PPC64))
>                  boot_cpu_hwid = be32_to_cpu(intserv[found_thread]);
>
> -       if (nr_cpu_ids % nthreads != 0) {
> +       /* Only adjust nr_cpu_ids when the new value is permitted. */
> +       if (!IS_ENABLED(CONFIG_FORCE_NR_CPUS) &&
> +           nr_cpu_ids % nthreads != 0 &&
> +           ALIGN(nr_cpu_ids, nthreads) <= NR_CPUS) {
>                  set_nr_cpu_ids(ALIGN(nr_cpu_ids, nthreads));
>                  pr_warn("nr_cpu_ids was not a multiple of threads_per_core, adjusted to %d\n",
>                          nr_cpu_ids);
>
>
I have tried this patch and I was able to boot the system. I am out of
town at the moment, but I can give you lscpu when I get back.

