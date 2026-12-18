Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C75606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 14:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0gJCx+kh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrVby5rx1z3brH;
	Sat, 19 Dec 2026 01:37:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797604638;
	cv=none; b=fjH4KNBTsev8LSL292ttBJsPSfLh4EU1ekvEGPW2Oo5g+bSUsbn1ZUCViMiAu51tEPZj+0KDq2OWTfnHPCshUEKGjhUP02UFgCoIvd+E3l2LbOweom+N6HB1qw2DTagwop5qELKvcq/MhMYro/8wkwT/qRaPvgubbC7GknwysARQ2klEHOrobLWl0xkbSOCtNoA6LNP+200wfxRXU3I2tjgTcguWLsSsuBxf+eaQOnBZbCwcZmLzi7zNSPoer4zmNgUks1ai5oSZ1bs3ihEDl9yODVizbiKqV9bUT/Ile8ja6+ns4jkHD1wOiTCWKSubj/Ns/RI2FL7UMImp+pTbMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797604638; c=relaxed/relaxed;
	bh=nAlGmCtmPYRlAiEYRR7eXs38Sfd3EPbW2eXNGqrKamE=;
	h=MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type; b=A8mMPo1touj3ENEQ9/qAk5GZMwu8bmZI0BLV9Qxsk+ubR9eINUzoxzPW8pqLMbO5kEFH+7Q5LJXRMYRFU+JEKSxNa39Rwpv5Ik+B7MCO6jlRLXXvjFkZF8RE/G+XQ4fFoHrcU6YwZguoqJOoCWZG8DIsXxDNfxk8BTZaZGDPcIc2JPmntjnhQa7ytAjrmrI/NjG2KynNVEeZRXScd6zG1rAMfJT9ojwdWf1GY7N6+IPlWfORZSk/J9Zgr42G7hbw3rKQ/b0dSpj6WhwZJKA2YKtkMO8TCV9S9V1eTsfW0vX3nez161X0MLp0t5jUWXzwbP0ri7EpXRdk31IvQcLmYw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0gJCx+kh; dkim-atps=neutral; spf=pass (client-ip=103.168.172.136; helo=flow-a1-smtp.messagingengine.com; envelope-from=geert@linux-m68k.org; receiver=lists.ozlabs.org) smtp.helo=flow-a1-smtp.messagingengine.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0gJCx+kh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.helo=flow-a1-smtp.messagingengine.com (client-ip=103.168.172.136; helo=flow-a1-smtp.messagingengine.com; envelope-from=geert@linux-m68k.org; receiver=lists.ozlabs.org)
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrVbx2nLVz3bqZ
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 01:37:16 +1100 (AEDT)
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id B6D451380498;
	Fri, 18 Dec 2026 09:37:11 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 09:37:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797604631; x=
	1797608231; bh=nAlGmCtmPYRlAiEYRR7eXs38Sfd3EPbW2eXNGqrKamE=; b=0
	gJCx+kh04c+4xOxO7O28kbhcj27j9Yla/5cZ22HCSlQn8Eqm6K5fBaj96HcgAEXZ
	OE7E0Oyfd+qgy5fHCMydOROw+fNe5P5dQQnjTQKmxjwz0dMth2AyPbyJhws3Zekh
	+T1DoeTHXqA63Rzh/mo4GQlVyvciGQ1R0SCYs0D2132jOuX3prpo8ywxp26eHT7B
	+asa7li8En3VyRiBb1Puko/j19eFMQF94qdh3FdFU1XB5bA5QTaWrTf41wWa8+Dp
	CANDhz7Ty6TMKMPNopU6nlhHhAi3WFyOZfAmoH2giBEm6MG1RB0+DNLS7tl7k+hP
	PvniHEz8R/k4Ux+w+WpcQ==
X-ME-Sender: <xms:EUUlawHhQvyYAfK9KsYtlILbuiJY18W_ZRtcZYewr9hL8XAtd6hgUw>
    <xme:EUUla0KHG6WCewkHccJuRSlnBp8s3SoD50GhkXJXPVdm1Ns5ewc8qqGWf59K6idxw
    3ri62IjIFWDZQ2M845-VgIJuyxN0b-SsDDBAl2YCl2CHiSeV6VLEw>
X-ME-Proxy-Cause: dmFkZTGmHkfFPTPewBWs9gXvkoU8qHPWZsjnud+FchTCVuGLHFR/gB8+TSU01vjpranZFn
    50T5J1/m5FXckley/hDJEqnMpMpOjJElFMn35GrUWl6foFhZ9CXRDv85dphApEnSakEDAR
    CqZSL5QafMRZUrAzuegLjyKebWmKk9/H/jLZxNOmN2bIrydriEbzfiEIrl2oU6st+nc0gP
    +SL4LvDwCVs4OCSogs2hfDcryzeih8zjO7Yf8g47ctPdGDQqBYw02thNCgz9wp/Qb7i27Z
    eJ+2xwLd168yscghmZV9n+G1UeLdeMInSM3pDGyQFxZjDPtQu5C0SRrpylhxjvc/hky2E+
    gacGYjhqv3Rqj4Pdr/5G10xzTzsEadqegzSrmlapN4ix8d2RU+yYsAcHnx5QODb+gNDRrh
    KtALAOPdTcePqTsNja9Fq7kFG1KhqVG7Wmqy1YvAwnzchtsRhZbuEtvNnDspQ7iODvjCga
    t8kdgHoC06Fhq8fOcpLXIuik2bpZVWjvIE8X67X16oMKF0H2x6MyR3PRPZbotWHFRXmh+x
    uis/T9YkyLNNVWikPwJuQxg3FUO/Hf8a4SCJXi1EMwLJtSZzTFbJHyFtSbbvTSQeNO7+1q
    ack7w547e5PsHw2NGtPMMcbX3+KFJQ6R1Sfy5MSAuG0DEjTLshmMa624X8Ug
X-ME-Proxy: <xmx:FEUla0D5m2rdGEYG3D0wcDF0NyCt9X4ULVHjXcys9jD8r74TCx6jIA>
    <xmx:FEUla1_Ev-jJa7-Iia6mTKzwiee28yRScpR17Z1yMGF2gAJGquzHbg>
    <xmx:FEUla4r70mF9_WIhL9k4fXcv6ot2JkdKCzLdQ7AJoiRqjTkZ1Ouc3A>
    <xmx:FEUla_GItffoc60vQORIKRjERtHHitcwMC0oKKA-5HunPucr55Nx7A>
    <xmx:F0UlaxiGt99VbxgMcf8O7znz5E7-nEgaNtFyX0cKkAEitzHtBciVFbZs>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C5960F800A3; Fri, 18 Dec 2026 09:37:05 -0500 (EST)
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
X-ThreadId: AynJ7ksRxS4J
Date: Fri, 18 Dec 2026 15:36:45 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "David Laight" <david.laight.linux@gmail.com>
Cc: "Max Filippov" <jcmvbkbc@gmail.com>, linux-kernel@vger.kernel.org,
 sparclinux@vger.kernel.org, "Chris Zankel" <chris@zankel.net>,
 "Arnd Bergmann" <arnd@arndb.de>, linux-mips@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org,
 "TAKANO Mitsuhiro" <takano32@gmail.com>,
 =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>,
 "Andreas Schwab" <schwab@linux-m68k.org>, "Helge Deller" <deller@gmx.de>,
 "Helge Deller" <deller@kernel.org>
Message-Id: <9b36c068-552d-400a-a73b-bf5449c8c3fc@app.fastmail.com>
In-Reply-To: <20261218132811.70a09a6a@pumpkin>
References: <20261217203946.4540-1-deller@kernel.org>
 <20261217203946.4540-2-deller@kernel.org> <20261218132811.70a09a6a@pumpkin>
Subject: Re: [PATCH v4 1/7] uapi: Fix struct msqid64_ds for big-endian architectures
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On Fri, Dec 18, 2026, at 14:28, David Laight wrote:
> On Thu, 17 Dec 2026 21:39:40 +0100
> Helge Deller <deller@kernel.org> wrote:
>
>> From: Helge Deller <deller@gmx.de>
>> 
>> The comment for the msqid64_ds states that:
>> "On big-endian systems, the lower half [of the 64-bit time entries] is
>> in the wrong place."
>> 
>> This is wrong for some big-endian architectures which have an own copy of this
>> struct and store the 64-bit value at the correct place in high/low layout.
>> 
>> Drop this statement and add an implementation for 32-bit big-endian targets,
>> so that upcoming patches can drop the architecture-specific headers and switch
>> to this generic header instead.
>
> Would it be clearer to use _u32 and _u64 rather than __kernel_ulong_t
> for the msg_time fields.

Won't that introduce compiler warnings or errors in existing code that
prints them using %lu?

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds

