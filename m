Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 220E0606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 02:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRZMhemh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk2qJ1JqXz2y7W;
	Tue, 08 Dec 2026 13:24:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1332"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796696684;
	cv=none; b=hZADS3lDSv/vLCszuEY+rMIUj483IIJ8YchcvBYeh2/4EtEmBAjbQlpDhKE8guOY033jftyICCHA/tLf/oGHwuGucXqDeJpuTZZKq051uEZFD03ZSHUXTZtekmIHJUIBRt+U9BFLf4nAPg5bh+znt7DsWzIG/2fjnrfRuPyXlqUhl7Y5VwZ5ebV/zZIDKLDSy5fDQQZnBbry0ZiXdaAOGtKMYvaPTO48WR2HclHovgb7QZKBxQuBmSPLuWWQmCENLVdOiBmmx2TStwO6nmm5fCFVNASNDnVv29qkUCeUYoVsHXX6ZrnecbQkuhL0/tN/D466zNjAl/mYcb8dJq5L4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796696684; c=relaxed/relaxed;
	bh=tR4KooWGL3uqtZvXeGFoW3ooxwT+AAp71tYfX6vDgxg=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=SYAalvsyEbNRUIhF4TKNfZAAD4NdJV4gai/OGlfxOzjeDhMrsObGyCJwMjzfQ+0KkDuc5PK0talofCKJd5rPq0cJmxwlt8HemUi0a00jwhVnSs94uH9I1KV/hYitCiduWldRaNmBCL7ioJeMJke7giovhIfiqmND/mEoEeGUI7883NBXX2JGlc61rq/cWyhWxhlAmuFK2tI1wPxqhJeI0ysrOJMFgqUQB2jyUYS+aYWrNusuxsrsbcDwYP5Wo/Ke4f4pi9cItAWjqbzQIo34xRbphLxSnSjtsjhdoB4WgqqvbTJhpqu5ZOZ0BvDWIB7fyNum5dWGQx/AdrwVMY25Lw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRZMhemh; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1332; helo=mail-dy1-x1332.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRZMhemh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1332; helo=mail-dy1-x1332.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1332.google.com (mail-dy1-x1332.google.com [IPv6:2607:f8b0:4864:20::1332])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk2qG3mmBz2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 13:24:41 +1100 (AEDT)
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-386ab9ab619so619060eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 18:24:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696678; x=1797301478; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tR4KooWGL3uqtZvXeGFoW3ooxwT+AAp71tYfX6vDgxg=;
        b=xRZMhemh1pBQfOCU555kyEGnmtBp4UQo0V2OK4uV36K7uDNDdmxpgg719iyIvIOoqC
         yPjSktRlGmogyO8aK2wdZd+FvVaiekEsqAc8hTfcRUVvVWWVSr4s1pwwdu0ZI5uC31/Z
         PO8pAvtbCaTXWNqXQOAoyHvhKkO6M5/NBLZ3Q0Tli1Lt7NbX3phhd8stabF/NVjM95Zc
         V7D7GKcvzJyuWr/r+R3OLixD69Yzo8B3a42k/YLcxInogBsablCATYQQLmVgCsQmFetM
         vjZk8/V3a9Z5m9xe0oF6V636oEXy/1zp3pNaMQyek6tndHa3+S5xsIsOL0HErpmX58Um
         WpUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696678; x=1797301478;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tR4KooWGL3uqtZvXeGFoW3ooxwT+AAp71tYfX6vDgxg=;
        b=GwcA2Q/WtAvX2rRA3zOxz0bgSLMzsRSBksq7wKsA0qgyRBTg/rjgBabc/XHkHLSCFB
         L3zoTzWR9B99oHaheQaHmtieJrBirVu7u7OjtR8PT5K3+fPNLH8mV6fVP8/DdpH6cNCS
         zKpO4G4Ds8RMsbS6VbnogO7Qzvze7axWFFa8x7qQnRNEDoSjV/c+HhaR6zNNuAMVj4qd
         PaokX9vX6jMqNWF6CcuJBb2ib3DoeVQDpMq0NiHX7w82Oxfc33tw665LJ14DSCFWb9Kd
         EA4S/uO+iI3SAcZ9wVbUB/H9X9FC0xmKskvZJy3EW8t++7jWKZb2imqXRCdi7BfetffY
         BLgg==
X-Forwarded-Encrypted: i=1; AL+hErFEsfa2IWHnsW5AOW7Y5q0s+yHnJSPrnigPkFcZKKsM6LUaxmhlYzPRCxX4YcYZrRRV1pWe0JfH3rnJxI8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF2uVDjAylpj3Cm0gwO5iwmJLNJRwz5/ka+TwvWBn8cZ25Lr9if
	BhvbIbmPDGztKzqar6r3ds41Xb8MwkkTVV4t8E1DHdBMmU8MC75bjKil
X-Gm-Gg: AZFdTZc4ddiGnx/iin1EVGmAqrJy/mTdMtMrKPK+QHe3Oh/RjulveL5Mho0uywOJXkU
	jjcZ5VEBCisG/LFJP24X0J5nt7nrNfXF9+sBnsdnl7WRW9ct+aQYULzo1fOrz38lkGvHNRFnrvk
	Rd2aWxiZn86UywRqdmflJjh4vESuCUpVqCisSjMq4J2ahHH7vzPjeCXUymlmshsomZDVXwn2Txw
	qa9HHMCpOVqev7DM8rXRrykNKKzm0UQwx9lRNQicUyrtFtCzQnQFm+lDpY+ijZ6Ih8JqWUeZZhG
	BzXXYjP6bbmFt57mVCnFy2VGeNPTsu1p0/fFfXnpQJjX3DrkMN7p3LMBGposMsJ82UrQsHxD4E9
	LD8pihQftDYwCdZTt3BY1xvq+zstQtgM5IyC1gycWpgo1VGd8wg4yDExQlSj3WTLtIhHXc+x0d8
	BRP8mHdD7zpra4qUADOn/DE9I3LGNKHoaDBfkotOb8UTQ1RCeYccM8LL6MzgKvXKfTisx1pAv6U
	eRTEMsEL/EAVmg6LeBMZGn6TpZbYMKD3DPwdR9AUEhtNHHcOi54O+/Yns94AsNAQR7kQnGX8aa5
	PfveG9dn9eTiLJuUMBTscNX8uI4=
X-Received: by 2002:a05:7300:ed85:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-387520b0abbmr16406212eec.7.1796696678436;
        Mon, 07 Dec 2026 18:24:38 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm54581315eec.21.2026.12.07.18.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:24:37 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Pengpeng Hou <hppiscas@163.com>, Scott Wood <oss@buserror.net>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org, Pengpeng Hou <hppiscas@163.com>
Subject: Re: [PATCH] powerpc/85xx: mpc85xx_rdb: use IS_ENABLED() for UCC_GETH and SERIAL_QE
In-Reply-To: <179635177244.74470.16169435946819783993@163.com>
Date: Tue, 08 Dec 2026 07:53:22 +0530
Message-ID: <pkvcv7c5.ritesh.list@gmail.com>
References: <179635177244.74470.16169435946819783993@163.com>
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

> On MPC85xx RDB the board configures QE pin multiplexing before the
> Ethernet or serial driver probes. The setup is omitted when the
> corresponding driver options are modular.
>
> Use IS_ENABLED for the board-side decision. Leave the machine and
> register mapping checks intact.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: 04e358d896a7 ("powerpc/85xx: Add Quicc Engine support for p1025rdb")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> The patch was prepared with Gemini and revised with Codex assistance
> (Assisted-by: gpt 5).
>
> Built mpc85xx_rdb.o with Clang 18.1.3 and W=1, with UCC_GETH=m and
> SERIAL_QE=m. The build used the CONFIG_TARGET_CPU=8548 make override
> rather than the default 8540 CPU that this compiler rejects. With the
> same resolved configuration the QE global-utilities block was absent
> from the preprocessed setup function before the change and present
> afterwards. No board registers or pins were tested.
>
>  arch/powerpc/platforms/85xx/mpc85xx_rdb.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Thanks for catching this.

LGTM. Please feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


