Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B330F606A33E
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 17:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=rIujCGzg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RT4Ssyxm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrYzR2k4Fz3bsY;
	Sat, 19 Dec 2026 04:09:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797613763;
	cv=none; b=Re7Nimc+oLIS6rS3uSDJX02YzUCC19g9atpz75L5b8zczkLkSeXhXbp/2urCnSVcJAveogGwKlajbSyo+alduEVhy8zLNVWjqhT3EL5K3dssWnA0Xd+BlAILxeMNpxGRYJOqtQUXWLzf+T1+Hq3b+OmQEOmzyxXfkqOvs1m8eMpVKTpZxGCTeQGbQ8Yxv40Ua1dWBB/mtuo4gHg7choPN6D7xNUDNDLXoc9FKGRTmji5WFNRlB88cOz12Q6zOrdWs/XqwXRKF/8HvzvXsBn86c0LPzVJjLdaYe+kp3FdL8LjmMzORUkWR249BHUie/FYThgGK0TSstg3ZifqjCLbsg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797613763; c=relaxed/relaxed;
	bh=V4GjlQpo86DvAIBtS7+iWxy2LsV5J0aIMTCSKu4CNYY=;
	h=MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type; b=Xy0TtsgXY50mgZ3HbG4deb2JcMi3NIuvzwQeMa6LrNu0yANzNrGTtbzW0ZlINCiNdh/XWeO6Le1UXRW4NotFbksdat+vbVnwahTma3lA+V8959v4v6C+FHiaDYGrwAsuoKvaltv9nkpjLqxUDF+A/vGF3taqo5Nw0spVjibERgFVTdwqVSJdXVFRe3n3zjSpF2PvT+fUPNnADvZL4zr0sSqH4FSjWH8ivEmDvanUG/WOdxxOGQfddLxwr84GfZ6Hz3J7ifhN3ha3MrYs5AI95gBaaVN7muc02lmkgokOsvZrcPik0z1LbdgUG6Hz+GDs3tLUypaH+uFmNyFw+HQ9UQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de; dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=rIujCGzg; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RT4Ssyxm; dkim-atps=neutral; spf=pass (client-ip=103.168.172.155; helo=fhigh-a4-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org) smtp.mailfrom=arndb.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=rIujCGzg;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RT4Ssyxm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arndb.de (client-ip=103.168.172.155; helo=fhigh-a4-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org)
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrYzQ4tWKz3bpM
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 04:09:22 +1100 (AEDT)
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9EB951400201
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 12:09:19 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 12:09:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797613756;
	 x=1797700156; bh=V4GjlQpo86DvAIBtS7+iWxy2LsV5J0aIMTCSKu4CNYY=; b=
	rIujCGzgagssIT8GX7VdrpNZWmUUx45Ce5MTYF/2Yd3tO3neYwsh1tLSBX6PDtbC
	1J0ZRbIdIbaZ/zBFHgqDZBHGm9rGTVSXT7/SNT+uEI+DpUmWrq+B9waQ6S7r5UV9
	n7So/irRJAi2F7LKNIx1neR5H58/6r75zlhVul6OvLzxgQN1fE1gFsQFIVTwAEEY
	XfZqWaRqzAN90YCtudRgYvmJYgbe7qVbXku/5zug+B/yUNzJ6TN8ptqjJkU9ykfY
	fkBj5Dakz12VtYHnbnas7ETe3EKSTUWZU25aLL034/vlC/R0/1DH51S3s1cQLu6E
	MLynQlZdOmCZ1G6U0npm3g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797613756; x=
	1797700156; bh=V4GjlQpo86DvAIBtS7+iWxy2LsV5J0aIMTCSKu4CNYY=; b=R
	T4SsyxmpBofy5GcjDQH91r/7ZFbRH/Arzmu90K2vA0gJS2hV+En+9q9LjUfB+g+q
	swouZLh9tKBPKmxX6ysu5DNtWTgFe36Scd631VZEgcJwyFH1VwYTgzspKWiKCA5I
	h/cOGHF5Dla8cxpeoo1iomB2VrIRsroYndlmExilq5qEGThWtXHulgamH6igXQjW
	5d67Gz6Gm4cXM78xyWJTCte1ufkQpkrP/8iGlOuW4J+XqsLppVw9ehO0IQdoqpqd
	0nciAB71COVJOKyLysnTDMcqzrhFeVOp//WUcgAtzKQ4wx6yPZFcnJhe/gsOTJJW
	5PFVRn2OSr8FQQGO+JFlQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797613756; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==;
	s=fm3:rsa-sha256:sbwseP0hHjOonR2/JMrObKpCDAOe8enVK/+rktqrr2volNr
	XFg6Cgf8/63xbyRnw7G7D7qOS2p5zrE/WLn2aKULk6JJd/L3PxFT7/S64DhDEeuz
	Zb3fbMzuYoR1znTMVGICe8Wh+PxAzCd+1vj6L8H0krH3jUzoT6mpPzXG0n2FlZ49
	R6HOtNbowRakgYk59KY10/Us5W+HCfcZ8YGgnZc/0Zbys4GmXlPifdWDtbMUZkV9
	5xJYDcM7mZCCjn95O1aDeVpObc9EhjRsBROk3PEjg8VUuocvdliWjYbXuzPtUB0X
	WChmF72xuBtOQtHmSBnRxGGPxxHSpGUzDC81kbg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:99YZjzrNpHvZIe3XGuKG80hNKK5P1IpK28TuB7k84os=:g3P4+Kd3+yE1Epr1OAjp5JgENwAmkLUlxKjFxlWPf7w=;
X-ME-Sender: <xms:t2gla4xSNvzuGlgyh1cEQHP8ovsiM2OvBo96KPUFx_QN-O8mwnV55A>
    <xme:t2gla3HB6Y0GRU8RSl2wdVtB4x60FHUfnHOW3zZlEAOWt9Y7Sr4QuptG6E_ImVJP9
    eXxU913xAJMgXvUcM2x0IEQhm9M-8JGGXvnuPvHbb0FwEvP3iSOKPE>
X-ME-Proxy-Cause: dmFkZTGilCshAPEgHxHL+NzHzEQhenMf4NtdNLjlyOPg31R2CVqb3VdWUVgVZEhhqUbnLE
    3crtzoOY4rTHSuHTI9uQ3vWTEVAhV+tXxsDlYxImIEQfvYHNsLkMoCj6Ba4egqkvsuuLkl
    yD+cZHMygrOUKheE3s77q1+NPXNposIUJ6NQQu9N+d5hzDFf+n6lo5klUPhfeY+HCrv5py
    swut2DwTeIhE9T+VcKd3xKDXj2ihD0+cgloUlBRKQdGpaBnOZVsBckDjD37W+fboJlmUcf
    DUZJ3s+FLspp+so2LbEyTJ34V6NRQRuCI7hmzWMJX6sHCGq/wdnExreuuotwVUvj2CbXGC
    Xuh5FwyOJ+WOR7AzgSY3wiZPZmCqp40Rt0BLKD+JX4G1Yb5HdweMGryKWo9O7qFcfAZRv4
    xQMRRDcUC424laMjYn8HqI5bzMszWTT/187ytMwSjoWvnrfeddITSrz6GHAX9Dq2L4gU/m
    +sXHY5GjKbVeVtaCaP1Xe68aB9zqgBj9RvhcpCmdqc05ZZRgQNVvshy2v+wh5USoGRyPv+
    G7Ngl/mZJ9d7Ol7nJ/WSFNHM64EV0J9uo8IcSZ3xV0OnJcik3ZOfWmvi5GWO0JLmE3aaYr
    PkGG3Kj4ho/2REFRxMpATgwCayDLikuE7HBJT3fUO4oVoKM3Foe9fXfz2FZA
X-ME-Proxy: <xmx:uWgla-IYt1MZVK-IgbZIe_M9Em2jZpXbk0DwyEHI4MW-laWeIYgpKw>
    <xmx:uWgla1vjxq8KDRCf3djsqpozuH1ewfQdVMNctyNLQBc6sHY92-qu7w>
    <xmx:uWglazAjUuzzSyKDSqMbWn_9vdDPDpkn1Y_p6w-nlrmL0qiTmATCmg>
    <xmx:uWgla16btrt9YUmpnahN37xuk_vgihb45zXH5oT2etXNZAEn3TP40A>
    <xmx:vGglay-qu2R-HreSTXME_AfZrq7P9ANg330eYZYb1ZvBYzPaQ1zvSsLs>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 716C032A009C; Fri, 18 Dec 2026 12:09:11 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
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
X-ThreadId: AXFcaBhkz6YF
Date: Fri, 18 Dec 2026 18:08:51 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Helge Deller" <deller@kernel.org>,
 "Geert Uytterhoeven" <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 "Andreas Schwab" <schwab@linux-m68k.org>, linux-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org,
 =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>,
 "TAKANO Mitsuhiro" <takano32@gmail.com>, "Chris Zankel" <chris@zankel.net>,
 sparclinux@vger.kernel.org, linux-parisc@vger.kernel.org,
 "Max Filippov" <jcmvbkbc@gmail.com>
Cc: "Helge Deller" <deller@gmx.de>
Message-Id: <7d3f7bef-9d4e-40ff-83b3-3fee523c7644@app.fastmail.com>
In-Reply-To: <20261218130054.3105-2-deller@kernel.org>
References: <20261218130054.3105-1-deller@kernel.org>
 <20261218130054.3105-2-deller@kernel.org>
Subject: Re: [PATCH v5 1/7] uapi: Fix struct msqid64_ds for big-endian architectures
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026, at 14:00, Helge Deller wrote:
>  struct msqid64_ds {
>  	struct ipc64_perm msg_perm;
> -#if __BITS_PER_LONG == 64
> -	long		 msg_stime;	/* last msgsnd time */
> -	long		 msg_rtime;	/* last msgrcv time */
> -	long		 msg_ctime;	/* last change time */
> +#if (__BITS_PER_LONG == 64) || defined(__x86_64__)
> +	__kernel_long_t msg_stime;	/* last msgsnd time */
> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
> +	__kernel_long_t msg_ctime;	/* last change time */
> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> +      defined(__sparc__)    || defined(__hppa__)
> +	__kernel_ulong_t msg_stime_high; /* last msgsnd time */
> +	__kernel_ulong_t msg_stime;
> +	__kernel_ulong_t msg_rtime_high; /* last msgrcv time */

Just to summarize what I commented on v4 before I saw this:

I would prefer to keep 'long' instead of '__kernel_long_t' here
and keep the x32 case out of it by leaving the '#if
(__BITS_PER_LONG == 64)' change. This basically is what
you had in v2.

    Arnd

