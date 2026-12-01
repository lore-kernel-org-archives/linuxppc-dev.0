Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2E9606A332
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlWIs9es
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdyhk4SM1z3cVg;
	Tue, 01 Dec 2026 22:04:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::135" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796123094;
	cv=pass; b=Yx1cY1K+dbDH6VjIyXAtEQazxL+Mq8mZLnEoIT2dG1I2y9ZdfDIKZr4FCk8LXosSdPyqnPF8425kwXvwEUdUj6IhAE+tJfMvqzl2rKIdR2MiOtiy8xd3ML44330ur9ByLu9JnUtQECz6K0EFnxqLAVgmAPumcSl85E/+cU5vw2NySClc88njrbjmJqjHNjdewjZDFBDIzo4scBvbXIcjFyfs7wD4C7OvaYyPDCzXU2KwCDOBILVX6sb5jRucp+VMJ/1ACmRshlx/Qu540B8uSLdz7/aLDSDaERaY/kYv5zHtEYFf0nWYAqFw9KQn6zU/GFoyM2YyXrvzLjoU87OhXA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796123094; c=relaxed/relaxed;
	bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=SIFmTyajfZNT2Ef4ekoonUi7gi2tv6x8BBlbliFWD/kxjeQtzrtPQOBNL7gLQuY0to+8+tw+VfAoV0cWFOmURHb7kD7p69aqnP5oCDuaNi5cydt/hYQSE4gBFLmuL1Y5iq67AepudAecuRcSayAGEnrVea0ZPLTmWOgktv/UNyi/VTkHHdmy+tV9YkorR0wOBCrPBhpZbMJB+I8qvSpfMJ8BovZWC2s+VwD0UrvLj8XXCY688iN+d2vMqGdEKNZliwti2bMrdhtJDYax5TEBYrc2W9m/egkcBGoAUeeBJnAhqhQXdynqhtEoxSIH1p8NovvEA6rDts2HBaCu9eg+OA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlWIs9es; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::135; helo=mail-lf1-x135.google.com; envelope-from=miguel.ojeda.sandonis@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlWIs9es;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::135; helo=mail-lf1-x135.google.com; envelope-from=miguel.ojeda.sandonis@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-lf1-x135.google.com (mail-lf1-x135.google.com [IPv6:2a00:1450:4864:20::135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdyhj3bfQz3cVK
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 22:04:53 +1100 (AEDT)
Received: by mail-lf1-x135.google.com with SMTP id 2adb3069b0e04-5c34ba1de84so197554e87.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 03:04:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796123090; cv=none;
        d=google.com; s=arc-20260327;
        b=hOOZjlgQhD7m/INzWA35Oss7cDjaFuFKKtnqE2KF0LMUF5Bt0CpjF1f31T6UY8kkzH
         2a3UlRw03FqmReHyt4r4FekJQgDI5w+0M0tD/S/N0p+x3LPQWWgYGR+NHRjLZQiEyNhn
         4iI0S7udHj8E8kosI2dElZIg5H1KslOXdigF9UBb5xZ8Vs0cgQAZWu/fGIn822w8OfTJ
         kAVbfteLla4RsWHfmnsPfm/Rm4yG282PkOICp4NUhry8WkAKpTePeFfrEhbiU3o7k7ma
         tkzg+YbEWTrroyWKFn47SJIw0SS2sXbZ9TViydpcg07Pke/ySugDk7rZa4bIDrJhjgl0
         TvGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        fh=hCAJaPfEhLyFC2Bum7WnOGvkylxwsaS7raetMCFYlUI=;
        b=laJm+OltWWpyaIKgOGyplGHJIrtX3bMkBHNiJRo4YOsxL1jMF7QZ1xfosAQYfRhZAQ
         u7kgKSbXwaZ5AA2g+soq5dupwWW9H8CQLB8MadytYEq++AGJMxOtjT2L60M+D74b7Ky4
         SzlK81fO7fbozTKBZ5hiTp3T7/z1jZONSBikOcdVv3wcittwk5G1kY6gcEgvT+R1XCyb
         zzn7V2O4+NTvhn4RVoWb0xXeto4VJ+fzHd9/BpS+sdOLiOlw52CdHy6Kn8gGevDi0qLe
         oV+dh5DWpOWxrnZ85UpE/PLy/pfyrcUa3/MsRWvgPXeD5FMEfz8E9pzd6p5GfkMki6u/
         +qCw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123090; x=1796727890; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        b=xlWIs9esXWGvhV0xBNNYXTycgm7i88QWX9aM1RpjATfjKCZuuqxVJ/rKn934fx6Bws
         L/wlmOPj3ja25XxxIyMid9VnYI1eQJ2/Xz6kWp1iLABPbIcUH+JdPTTkrSynIvB9SAFp
         FhGeZnuuGE0PkOMtwZXPJrvNLDeIGQQR1oyCfE7oQ6HwQwv4I4qktGUgdO+Z0GrPZUCO
         wDAF2w2Yd6BxEdTzyi7pJD8c8kWrY4PgFQNMMiQLhdVcab2RLwhZpQ8d0UI0BEkFondC
         /HpX1qUKXDOUlNy8+91i0jTX3/IiFdMHK6bAL2Ex6vyZh+ePNTryG68D/k7rvESPgj0e
         kAWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123090; x=1796727890;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        b=K54+szw8O5ElQHQZxrp1JUHF9TgYCgIEc1wGaCQbVjFnQerOIIKzKQAsLB1UPExb4X
         Ds4WrJqoagLKCa5JouvIYdFpLq33Ls0Vdb1Ndd0i0eDeAjGH000lCLtpZckJxzkJgmIP
         cXpousXHJT6ezR7qw4iZ2Valaqjtd1e6SD416PoxjJKFeGNnWB/IAOKwgPHwM9eV6Ot5
         yNBJlBEhexBUGh8xP9ndjUvNHaiVmrpGK9v/nL2FtGoWoUEzGSszfsSXMitDPYgT8Qu5
         ruA6OTTY0kz7ft/zuMMEvAkwNOKDFEIFtXjN7j4gYY86/mM/KHuGynih+WtkhDBr3Q5L
         w8Kg==
X-Forwarded-Encrypted: i=1; AL+hErHzvDin9qC+tdJlNMg0d/BMoD1sHPBS3pSHDttgJPi6bccqTosjbe/x7xVwwhMNXzwPJIPAmFcdfW9nkUw=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+bHqJyPRTJBkoNKfwIcNz2MIrze0btAW6m3I8Y6YBBK5R2j8FD
	mgNWhPgmnFWndPzz5TzIeyl5kaenDMnfO9NOdeEHEgmioH+TAGOeJXeKDxC5Il8kK6KJ6Xu9lRd
	8jE/x+OTLd54REOfEl27Qj/CAu/xFreA=
X-Gm-Gg: AZFdTZdxLG67VmvhaiNGJjlI7yTIxIcbJjIf2svS1CCE3+6v0SvePOjWZQOWyVscRxP
	D1Ak5us9sCMy6nFW/0sk2gsp0DPPyhGlgv6ySzLpzaTEA/suSwQ1n51faW79p3SYNDeYofEPW+4
	mjTHG3mmQHBfGnBQZnzU1f5bA22gGNL+bJud/WblQ+o0WbrjUlRAyRHgk455cO3kx3eHKrIIeb3
	uKDUl+Z4J1GkkwJHGAcUYnI/KM4+L6Ym1T+jmkBQo3gXVBWHMD65KwockNv4pRDwHq2WuaekKdp
	sEbzIAPh4rvR5+dJpQOKRrqKigNz9eSCXT5MuaOtAGnn+FJXpgcx4Gzf/YUWR4U1971Psd0GcCI
	HEFCvfDTaABQW2TBEbBAGr+kEm+BRCLJL3B3OlmQX/s+9terVcR5BwnwMdDCVzAXoqkwTNtuxST
	ahR5AyCMF69oFMPMiKx4VN1+nzBRrqW5SDgo61dNTk1ks3k8+5QuCEiRUWl07OA/C/W7VpFDOWl
	5hR+JbEu9N8UBqc1yXNDEmCXzUHcyeBi1Y4xd2V92HVfXmFi5EOtpQxUfOj6+HOpBMysH60
X-Received: by 2002:a05:6512:318d:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c1bc78eb99mr14314954e87.3.1796123089349; Tue, 01 Dec 2026
 03:04:49 -0800 (PST)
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
References: <20261201042201.3199928-1-song@kernel.org> <20261201042201.3199928-23-song@kernel.org>
In-Reply-To: <20261201042201.3199928-23-song@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 12:04:38 +0100
X-Gm-Features: Aa3M54p7tteeQlmj0a3cSz_K8javV2rt3HujXKL8GOv6GvzWiTCBXxm-Y2L0tzg
Message-ID: <CANiq72=aHwWOMrve4AOH4Xef_fRbozuSxr+i6cpukX32ia7ahw@mail.gmail.com>
Subject: Re: [PATCH v3 22/22] compiler_types: Move notrace from inline to __always_inline
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 5:29=E2=80=AFAM Song Liu <song@kernel.org> wrote:
>
> -#define __always_inline                 inline __attribute__((__always_i=
nline__))
> +#define __always_inline                 inline __attribute__((__always_i=
nline__)) notrace

The LLMs point out that this would break, and yeah: this header is
supposed to stand on its own (please see the comment at the top of the
file), so if this would need to do something else (like moving
`__always_inline` out of the file, like `__preserve_most` which also
uses `notrace`).

Thanks!

Cheers,
Miguel

