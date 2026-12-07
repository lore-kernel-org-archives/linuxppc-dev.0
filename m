Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E1C606A696
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 12:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMXkZVVe
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjhGh1XQzz2xNC;
	Mon, 07 Dec 2026 23:28:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1236"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796646524;
	cv=none; b=fEO7uwSjXVy31GhcnmyLqtZuYQk1RCU0zbBh/huv1KL7/G2deSNS7CJ3qs3HIaEdidjlpsVA2nr9NCj35MZ4ZXrGjh5NISUw5wNzVhV3v34YAPs0BBLdzhA8j5mbU3JvkeM4J/HxIk65M58MyDmYm/YuAW7V20K7D2QIYSJCzyn5eDheV2o+Zc4aupCKwDj3np8zzReauNfAIUL1Mfa9zijusHjNufMnU5glkXK6z+KdHEauDDljPKSSbl6UWamF+3Ijmrryiijk9uDsrPyP4y6HbYwElUPOXuRk2hJGeeB44wFWXRHLObWeDSmw621HfhEDq09Xhc1hnrkKRA+V0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796646524; c=relaxed/relaxed;
	bh=Hb/7kHuQyx1+0hbWpnHolvWWvNankA+S6wp+kLPlKT4=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=ZBE7lE1ZEQxMNpGtCAKwpP30FEO8Bfd0HNLlZDGF0mNoZd/oBCxq/F73YwdiQLknpUZiXDOBuapsVHPcAShDs9wzmeyM1jmGITbU/lEwjWxeRZvKFnkv5LPJOJdO+gV/SZJV183boE7j7pDi/v5194UK0LhWxHIJVhDDF0wFVttzos6+PqjX6W4dDkz/LCcVnP35qGZ8rbkDLxo+EqWEmkck3vCieZIu9z2oCSWTJdyEdhDuPhClZIePX3DFUvIfkjM2ODzjuUF3PD09gE9XOz1931Ql5j3UxnrJg4unO36hh5blETqKjq/v+wOwd1YgqOpOFi41ztxwwO7LFxO+Hg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMXkZVVe; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1236; helo=mail-dl1-x1236.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMXkZVVe;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1236; helo=mail-dl1-x1236.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1236.google.com (mail-dl1-x1236.google.com [IPv6:2607:f8b0:4864:20::1236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjhGg2r5Zz2xLq
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 23:28:42 +1100 (AEDT)
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so3752614c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 04:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796646520; x=1797251320; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hb/7kHuQyx1+0hbWpnHolvWWvNankA+S6wp+kLPlKT4=;
        b=yMXkZVVe66o4x1W8lGTSWzSp9TFXwy7AQWCw9+mG3sqkcMoEXSdch46xri1sT3rmFC
         daB/bPxWyvQoVaF7jjynibaX1TyW3gQt4dAXuYz/XtSj430J9VG1CRw8LcFKeuKds2Ev
         q6w6DBIzmI2hGA/ERUzfI9mo/kLvHHLRMWpDbvFdPU8AcYRPLPp4LVdn7oDrQs54iUyv
         F9ErYXUtVA8t/aCBZmawvkRnMySvaN3foDv/ls2dDjD1NBHaUYH9DaKHrd65nXKqtznf
         sFa90GujPT8coPKYFcIYWRw5PoApVZUSEBFKKaYnpbUNwRfbMGr4LABfdqvtHeye/l9A
         CF0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646520; x=1797251320;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hb/7kHuQyx1+0hbWpnHolvWWvNankA+S6wp+kLPlKT4=;
        b=GuGUEmZOux/WoVtlScViIBCDSuy00ShZ0fc1/7xerFcCK1ipFO50UsmdKW7RvChprA
         Jxi5iWCpqz9Bt5GyDptf5hbnmLON1Fxctc4osTOGXZPHfgtxKfAotiWmJgIQ/xtbcEbl
         f562JYgkvhZ8qCF+eXBxsSELCFTW2aoq5GQY+aCuV5PH2Ad5IvzTY/wpAM8fodL9JmNd
         3iWbgaMmd6vAzrJJHHoi86jGM72IzyfacwaGye4zMwjm/SI5L0GYMpzUEQutVbQ8D8bi
         co0QnFnaS0nB3JncLsPvPqlJ/AjxhLHvNIzOajORYq/XrzleQXoeLp9OzW3//kKdAFrz
         Il4A==
X-Forwarded-Encrypted: i=1; AL+hErGFGs59xmnMX+8Y3SKzqXjtLLJafd4YBpE4VjCGpPG/HVfw1PoZdQiJh7ThNnPMWF54iUJPa7kHXBqRA+k=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z97IbDpCF6cZ0EOq4JeF1Par7Wuu4Pz/fEvIPrgd9O+lLisoyq+
	z6JcwNZM6UPBbrLdPru9IoAAXmhR1KZOS0hwt4samkVtobJNgA1e2pDW
X-Gm-Gg: AZFdTZcRqJZDdpRuft2ihrc/hSXtFA0VzwwWY/jDCMgiSWakQy3nJIbSxphnJyY4AYT
	NWORzsjFYAyTktvBa5fXhEr52JqDpcs3dY53ESV0GFBoFiQK2DJ2TztAbm9U1Qaz0Dt7srbzVBa
	4I4eYCdVepR6V9h6kYzA/WhvYwb/fDKAtnKaeLEk4oRfvAMI9bnHR1Tz7aDemPfszeUtcE0C6so
	SC+uH1scJu1EfsZr0T6UnJEazR6jMgQvm2mvxlkFfQk2M9HmkMLW99R+5h0hGP5QQje8Fz5q8go
	R1JzrLVWW+c5rD4jmSGAiqNHuagRR3ota6B64vU9taoc9iYZVp+QMyBlMBoRH0UMSDD04YCRY6x
	tMPdN8JxIzHl3qL19WTzboLvv0Ypr6sPIx5NvvUal4KS0Qv6XfxYhzQ7d9ey95kITn1iLVK36GZ
	Rgc/mMEsIfH/4wTko/rvg0mMVNo+gZsRgTbQTwRiTA56UThk6MeXamC1s8Iv4zh3h0tJuv4rNeH
	HV3kOQyQHA2V8BpMFY9bJb2nYyhbK2HkyfMe1Z2F/BVxjucuaaGdojCiEKd4xoOhVYj8zlfqAmI
	rUCx/t9YRAu6V/nfXvj2u/U5/bw=
X-Received: by 2002:a05:7022:1113:b0:15a:4155:3d9d with SMTP id a92af1059eb24-1b5d71202b6mr9852825c88.31.1796646519668;
        Mon, 07 Dec 2026 04:28:39 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm39014313c88.8.2026.12.07.04.28.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:28:38 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Pengpeng Hou <hppiscas@163.com>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, Pengpeng Hou <hppiscas@163.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH] powerpc/booke: use IS_ENABLED(CONFIG_BOOKE_WDT) for WatchdogException
In-Reply-To: <179635170533.74470.14039483594135636314@163.com>
Date: Mon, 07 Dec 2026 17:56:23 +0530
Message-ID: <y0a1uvio.ritesh.list@gmail.com>
References: <179635170533.74470.14039483594135636314@163.com>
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

Pengpeng Hou <hppiscas@163.com> writes:

> A modular Book E watchdog driver can enable watchdog interrupts, but the
> exception vectors and kernel handler currently depend on the built-in
> spelling of the driver option.
>
> Include the matching exception handling for module configurations too.
> Keep the vector, C handler and KVM dispatch guards consistent.
>

Agreed with the reasoning.


> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: 609af38f8fc0 ("powerpc/booke64: Critical and machine check exception support")
> Fixes: 6328e593c3df ("booke/bookehv: Add host crit-watchdog exception support")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> The patch was prepared with Gemini and revised with Codex assistance
> (Assisted-by: gpt 5).
>
> Built the PowerPC watchdog exception paths with Clang 18.1.3 and
> BOOKE_WDT=m. On 44x, traps.o and head_44x.o gained WatchdogException; on
> 85xx the change was visible in traps.o, kvm/booke.o and the preprocessed
> head_85xx.s; on 64e it was visible in traps.o and exceptions-64e.o. It
> was absent in those checks before the patch. No watchdog interrupt was
> triggered.
>
>  arch/powerpc/kernel/exceptions-64e.S | 2 +-
>  arch/powerpc/kernel/head_44x.S       | 2 +-
>  arch/powerpc/kernel/head_85xx.S      | 2 +-
>  arch/powerpc/kernel/traps.c          | 2 +-
>  arch/powerpc/kvm/booke.c             | 2 +-
>  5 files changed, 5 insertions(+), 5 deletions(-)

The changes LGTM. Yes, it make sense for this go via powerpc tree.

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


