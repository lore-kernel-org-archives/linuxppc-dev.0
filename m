Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2F5606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 13:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=libero.it header.i=@libero.it header.a=rsa-sha256 header.s=s2021 header.b=LPg0BttJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjjjv1BhYz2xNC;
	Tue, 08 Dec 2026 00:33:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=213.209.10.33
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796650435;
	cv=none; b=HgYRKKofDmGXvIcmbwED/QyJWy22JvE3CEjWLF1FGEAyUtZ6ogNwSodwQU35IXOQDYAswH3ygMuzcXT0zEPbLuZM69BHknRCWFfINy5AtBfjgYVcF9VR9X2LdWcMj3zZpOm7zUlTgxT1rcF39ExEUyWlqfn+agdYhFR4YZIdtiUCy10lD6SEexHLIqDXgdWUwSX0+BrFcT61RzxdhHwx7RfF/E5US4RtRvqN/mCr3xnR20THdmfylrlymFu9ugj0ki5R1MswAIZetB2i6udw/Ir2XpkaPIUHcHDDdq4rESpfjrAYV4WgscRe5Zrt31JJx1iz6LNYG5yrcl17hcyOnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796650435; c=relaxed/relaxed;
	bh=Uakjz54AKOahI+DWKXq6EIkVXFc2Q6LBCougUAGiv+c=;
	h=Subject:To:Cc:References:From:Message-ID:Date:MIME-Version:
	 In-Reply-To:Content-Type; b=G9+4l6otHKUY63ytvlYeAabEIY98dM6iMQI1ZQg4p7BldCXoLINje3ufnwsDHKYp1CWzmkX4JPh0iUwh8irOKjcg0N4CVxpDSXxnh6r6F7t9goGAfU2O0hy+6CLUjiUp4o6fNlq69RQfdlQu1KcdIIHc6vq3BtPK6cB4o+X6Flfr7JtZ1JOsyiuKU6YgfcFEgwosI6SreqTd1A87IT17jnvcCUGQKagUrlhAiqOM1dsRwXJHhX6AT4eh9IsV2etEE8wAM8Z+nIo0r/kQMHQ5eRJaGuzjKBAxrnXdESoQuumH+DgpnSu82Ktq7iuvy6Dn2mQ3kPcJvwqs3x7IbrEfEA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=libero.it; dkim=pass (2048-bit key; unprotected) header.d=libero.it header.i=@libero.it header.a=rsa-sha256 header.s=s2021 header.b=LPg0BttJ; dkim-atps=neutral; spf=pass (client-ip=213.209.10.33; helo=libero.it; envelope-from=riccardo.mottola@libero.it; receiver=lists.ozlabs.org) smtp.mailfrom=libero.it
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=libero.it
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=libero.it header.i=@libero.it header.a=rsa-sha256 header.s=s2021 header.b=LPg0BttJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=libero.it (client-ip=213.209.10.33; helo=libero.it; envelope-from=riccardo.mottola@libero.it; receiver=lists.ozlabs.org)
X-Greylist: delayed 288 seconds by postgrey-1.37 at boromir; Tue, 08 Dec 2026 00:33:52 AEDT
Received: from libero.it (smtp-33.italiaonline.it [213.209.10.33])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjjjr4PXmz2xLh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 00:33:52 +1100 (AEDT)
Received: from [192.168.1.112] ([151.55.129.225])
	by smtp-33.iol.local with ESMTPA
	id aYk4xVjhuvwDqaYk4xY5lM; Mon, 07 Dec 2026 14:26:57 +0100
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=libero.it; s=s2021;
	t=1796650017; bh=Uakjz54AKOahI+DWKXq6EIkVXFc2Q6LBCougUAGiv+c=;
	h=From;
	b=LPg0BttJcDFLcm+1dSazci5sqUkWSyeU2788tERCvtcSX3FAWGJvxC1MMLzRpy951
	 NkTiHlnXIeL50MaHrG1kSRrCPOZVv4FeSDngXRqsJRXX7eYfjcmdFKnWl14RopHYkY
	 p0STAt0c3keVA8ocHsA1u/bgz8BKabN8EivpRWF2do1Oit8rrqxYCe3NMH0rxaG8q0
	 ffohcwZiGberngUeX3T4XYLXnfutwSQRauRYSbkc5vv4l91Ej9K4tx9YJMgUst3uod
	 zMT7yOr+agkg9OjwQHfyUCwboexm755ahydSPIJVvFen0cjSfh0AtaG+uIVd26VlBO
	 FPYDZnha4WM8g==
X-Hornet-Cause: gggruggvucftvghtrhhoucdtuddrgeefjedrtddugdeljeegkeculddtuddrgeefiedrtddvmdcutefuodetggdotefrodftvfcurfhrohhfihhlvgemucfkvfetnffktefqpffnkffpgfdpqfgfvfenuceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmnecujfgurhepuffvvehfhffkffgfgggjtgfgsehtkeertddtfeejnecuhfhrohhmpeftihgttggrrhguohcuofhothhtohhlrgcuoehrihgttggrrhguohdrmhhothhtohhlrgeslhhisggvrhhordhitheqnecuggftrfgrthhtvghrnhepledujefgvddtfeejhedvudeukeelvedvtdeiffeggefgvdefkeffteehkeffkedunecukfhppeduhedurdehhedruddvledrvddvheenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepihhnvghtpeduhedurdehhedruddvledrvddvhedphhgvlhhopegludelvddrudeikedruddrudduvdgnpdhmrghilhhfrhhomheprhhitggtrghrughordhmohhtthholhgrsehlihgsvghrohdrihhtpdfovfetjfhoshhtpehsmhhtphdqfeefrdhiohhlrdhlohgtrghlpdhmohguvgepshhmthhpohhuthdpnhgspghrtghpthhtohepgedpghgvohfkrfepkffvpdhrtghpthhtoheplhhinhhugihpphgtqdguvghvsehlihhsthhsrdhoiihlrggsshdrohhrghdprhgtphhtthhopehgvghnthhoohdqphhofigvrhhptgeslhhishhtshdrghgvnhhtohhordhorhhgpdhrtghpth
X-Hornet-Score: -100
X-Hornet-Verdict: clean
X-CNFS-Analysis: v=2.4 cv=B52JFutM c=1 sm=1 tr=0 ts=6b16b421 cx=a_exe
 a=Zq4px/d2jl9lmGq50TFaYA==:117 a=Zq4px/d2jl9lmGq50TFaYA==:17
 a=IkcTkHD0fZMA:10 a=X5U8b1Al2yWDP6zSH20A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
Subject: Re: Should the community reconsider their efforts on PowerPC?
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 debian-powerpc <debian-powerpc@lists.debian.org>
Cc: gentoo-powerpc <gentoo-powerpc@lists.gentoo.org>,
 linuxppc-dev <linuxppc-dev@lists.ozlabs.org>
References: <5793bff62d5995d322659d4a1d311bc4c795a829.camel@physik.fu-berlin.de>
From: Riccardo Mottola <riccardo.mottola@libero.it>
Message-ID: <5eedee0d-d958-2d68-8b7e-a4ccd44c65f1@libero.it>
Date: Mon, 7 Dec 2026 14:26:51 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:140.0) Gecko/20100101
 Firefox/140.0 SeaMonkey/2.53.24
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
In-Reply-To: <5793bff62d5995d322659d4a1d311bc4c795a829.camel@physik.fu-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfAKRnAoNgdvgpMw2Zss/+fDE7CdSm5TuvVul1EktN7wCih1OlIwLZr8ksZZX4N/DGqd/ivL3+aS3279ydBpDHrhZI3LAalDf1qw/q6tjada96OOMILUR
 IyoGlblhxGvKfTb6D4EqHlq0EKIa78XbRWkDgip1lTHni3R6ruyS9XsI7f8OivpL1sNND+j96xaF/ntwR8PVMHLVIlzBKJgXiyJdFhavHdcmyp/BlnJrL5JH
 CTZ7P3IFvfYKqpEb0vdeKOfraVWdFVWuvwh6W3l6l+JQqTlcbZ9GubO0n3nbP/ZqadcbU1SvW6oXznylzrAI6EqF1B2Re+sQfLB5BwxQXJrdDP8Tsv3c9k+6
 J2C2AN2W
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

John Paul Adrian Glaubitz wrote:
> Recently, IBM engineers have remove JIT support in OpenJDK after sending
> an email for feedback to a non-public, unmonitored Debian email address [1].
>
> Since IBM engineers have also killed off support for big-endian PowerPC
> in Golang, V8 and also don't look after LLVM on big-endian PowerPC anymore,
> I wonder what is left for the community working on PowerPC.

I read this as a hard blow. OpenJDK and v8 are quite vital for a build 
system, both desktop and server. Especially v8 given nodejs and the fact 
that Mozilla now likes to rely on it (a decision I pretty much do not 
share).

It would have been preferred to leave those part at least 
"unmaintained"  or "unofficial" so that open source efforts could keep 
them up. Now the situation is harder.
Bad, since at the same time there were encouraging news.

GCC is more oèpen there adn it should not happen that a company 
single-handedly removes a target. It goes first in deprecated for a 
release, eventually killed off though sooner or later.

We hope a lot in the rust support with GCC for exactly that reason.

Personally, I hsare the discomfort with you but have no direct ideas on 
what to do except going on with our work and hope.
I hope that PPC's Tyche desktop will bring a little relief here.


Riccardo

