Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8290D606A68A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 29 Dec 2026 09:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QT9+xgDl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jz7fZ2Nbfz2yjm;
	Tue, 29 Dec 2026 20:47:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::530"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798537654;
	cv=none; b=Zmc3YHjOrJk10xqIXMd4nD9C3ThdB7DssXps3Er1lxmGBcnEwyedTlb3YPLHxwRsphu3W/2zYdqdQZpbUo1nJeNuZmBWCMUoPKhdmx+PRXF3ch1LeYLGxKEdFVlsoxGR7qSxh4BLlse8NKOjaoaqDvHyU1omffBCbr0R5NEMa/MbDC4Yl3fSISOH84KpvQ1Hf/sJH0ADOyesaQ9MRPE1Mx5WCwJsqbCBMXbYtzdlaOuF7uRMIKfoBf+fo+HXGungrftfaKEbkGgpdFgmWMvUTK1nVcD3OtEHan7JKyQcJaM1m/8yGRV9vAA/tELL5z8FxpL3pQy4x9O7w3GbV58bHg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798537654; c=relaxed/relaxed;
	bh=9qP/+hUWk7Oxwt6GmpCp42R7oZDd7IFqoMdHjCyFI54=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=HuJ8jDYLcFl738Bz+xeQ+Z3Bz7EnFrM5NQsachA8BBzgYXdus/C1HKvAtd746gRAcEyiXQsjf1CVW+8/CoRWam4j3NdZJZgF98sVamsqYweozDO1MJjNDEhd7xRu32PxF7ui3g09teNOuFHIywVxX4byodLyikWPSzxD/uQK4o+6cMyVj3JSmCLcaz4K/tcDydjFAfKzp8jjkKKG9nQmH2Sqce7YgZwzkqoliBij4JlFH0tIblKGOHudFo0htyPtIDtcel0fMzG9HjFHPeHzQbqzvYMHFvDIiv3J3XhT3axy2rMb6wGw/mJi5Zkq9oOPX73hEvad32I9EP99qlALgg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QT9+xgDl; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::530; helo=mail-ed1-x530.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QT9+xgDl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::530; helo=mail-ed1-x530.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x530.google.com (mail-ed1-x530.google.com [IPv6:2a00:1450:4864:20::530])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jz7fX46H6z2yPq
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 20:47:31 +1100 (AEDT)
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so4035591a12.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 01:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798537646; x=1799142446; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9qP/+hUWk7Oxwt6GmpCp42R7oZDd7IFqoMdHjCyFI54=;
        b=QT9+xgDl9oUFRrgdaetqs+XdRKqx4LyFWQPwtdhQuTucfZd4noxn9CzvV4Z6DdM0gQ
         FBVIfMGXEKoNUWs9lOXUD50PtrrIG0qgEcL0ZFiJnz59UPS85XVGJhpRuI4T93rrllcx
         ua7CI6qFBqiOcpJa2tP8180LbdBQ3FhTopLP8eD3nnJfyg4ZQae7g9dHwgHi4EecqCsE
         i2cqz21UKVdGQn/Z3BkKEfZzYW5MBQLMmvv+RyO3rZrGnYqUP8PFoQMT8Aiup8gTwCaV
         fiUgfVntEolNJ6GC7V36L6RIP6kozpGUdrVxJepft9KQMSr17XVToDcpwQV0Cy7eLO51
         2WDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537646; x=1799142446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9qP/+hUWk7Oxwt6GmpCp42R7oZDd7IFqoMdHjCyFI54=;
        b=HrazS4mcpFY5ffHIXoyt55kzfX82YFu7g5HoDJGfWgcWieQmIFZZ8Og1DaNM+fUCKl
         1+kH5Q6FQEIuLQzcXKUucgOova2CbnLmJVvPg9vMw5Orm+vqklhva49Az5uLCbqYWhHv
         99Rs7NinTYtIVLHd6SwzW1gbog55BywQUiBmQ0mtXN0vhJRo1GFVxPKccBX6k2hjbdwW
         pFFCJ62nedVsOK+ftbFBYW4annEDPSywwnDsPbE2JrSKqNWjcLiCNMihbW3wJvXEHuum
         ldme6hhT35+gW/5McrSOuAp9q7d1d+enBgT8r507Sbg1MjAj3sUOPD5P04pmpctUCtQv
         Xz4g==
X-Gm-Message-State: AB4q+uF5eTk9LDgvRAFjWNuKfisWpYevg7wdCyUnLImePz2RpemboZsY
	iU1Z4iZUIPVfCBy2dUPB53/LyMjoFZ0nqKMG+XpI9o0DYaXB8c4gVoNk
X-Gm-Gg: AZFdTZfz+jOzn+t27tsm6BF4DfOBHNWCXEUEfq5ZFmUiv/z1qCipWHr69nxgiDMDVYE
	KHCg3GPN1xE4qU2K3J7b1z9JCR9REKf2WGsLzQSFXmcth/OayV+JZ8cjs1huXNdSzsupQNF+WFp
	xB3YuO00FwaPzvRrnDbM5n80LTCTTOkwrVWkF8v/rdK1H9mb6Wc80FWs/SsGiUQQR16tEsw5NEP
	dGwexPEsFpMArDBOguD+7snK1y0pU8Nwcbc4n/zIf6RQ3hmhupJeKMZiZNRGiOFLV9vW95HS5K2
	iktwgptk+/+GH9C9P/GVw2o+XsdddH1PlFTRd0NeQp1oKDCuvEz/IuDdPcjP7duAilTe9QSVgcE
	gLp9HOXO7B/jY91XPsEIu2PhIKGebAcwqC1fVdYgW2CpjoZ41G1p4g2gvg5AZQk37psi/k5Os0D
	RD5HkozN9n59moFzj37dsmlfCyYx7q1eA0KN1GZuUUyijmjrSeV1YSQhGgIyhZHDPxCbN1LTzZQ
	Wq+Osm4GpSH3zoMSvpxYYIXH5+C9rJ7Cy/sVHrKI7xt4tXRZXPN2WFa9bqWP+FwqVnbPih0gnA4
	34frZu5skIxkDuxLzKdc0u13umU69UK+elIZ9sJjxsb6IQ57meeWTWYyRTe4WqQG2qecLZiuWxx
	cnsvRrh5tKFDVMxrJV8YRnarog4fDU0NRbjRALt6oZBeg/jHyEMcMm8JdCmaVoip57Lues829SY
	s1Csn2oMNb5tWD9NY86wrgXPI0/huLuwiRGSrnr84m
X-Received: by 2002:a05:6402:2422:b0:6bd:2ed4:d103 with SMTP id 4fb4d7f45d1cf-6d2ffabbd70mr11194128a12.33.1798537646293;
        Tue, 29 Dec 2026 01:47:26 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6dfc85045f2sm254071a12.16.2026.12.29.01.47.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:47:25 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: bpf@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	hbathini@linux.ibm.com,
	chleroy@kernel.org,
	naveen@kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	lukas@lukasstockner.de,
	pepe.schlehofer@gmail.com
Subject: Re: [PATCH bpf v3 0/2] bpf, powerpc: Fix two PPC32 JIT miscompilations
Date: Tue, 29 Dec 2026 12:47:18 +0300
Message-Id: <20261229094718.825342-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229001500.742424-1-utkuerol71@gmail.com>
References: <20261229001500.742424-1-utkuerol71@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Follow-up on the out-of-bounds part, since the CI review of the related
series raised it as a possibility:

  https://lore.kernel.org/linuxppc-dev/1596cf168f1ad8603d53fa2d9bee7fdc55a46b2391939e37b384d1b908196e4d@mail.kernel.org/

With the fold in place the JIT computes a different offset than the one the
verifier tracks, and the bounds check is passed on the verifier's value. A
socket filter that reads a map value at verifier offset 0 reads at 2^29
instead and oopses:

  jit_enable=0: retval=0, no fault
  jit_enable=1: BUG: unable to handle kernel data access on read,
                pc in bpf_prog_...

Same program, same kernel, only the JIT toggle differs. qemu-system-ppc
(mac99, G4), KASAN kernel, unpatched source.

So this is not only a wrong-value bug: the bounds established by the
verifier do not hold at run time. Reproducer on request.

Thanks,
Utku

