Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D62606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sun,  6 Dec 2026 10:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lL3rfHNb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jj1Vl08RQz2yCS;
	Sun, 06 Dec 2026 21:21:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796552510;
	cv=none; b=OlX0Rzi1dIUxO9MxIYhe7AKTKC9yfe9Se3t1M14dze29u8UZnqXq6EgXmkaysYpbXfaYCqjWe9e4o6Ww9AdAquLtHTOWm1rdJs+4mmPHQCAP/EJsbiZga0yQ5hNUsUh4ipWzhOU95wumjUkmYjTFFIWkhJ9HBYXIjBm79YeiLChH5HEBGLmK3Jto8+XBwABY7GTitMLnZwYFUv+/qwf/1xYDhrW7RPhbC9nIxyd9brt8qja6cPw1DJHiRjd4fBdGX5Ij3q5CJg5VnFGVNcUCkhflj4JIfG8OvO777VnUX+o45IY6rxDtNnAg6Il8zyo2KIUamVDq4cSpxsXBuMUNVA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796552510; c=relaxed/relaxed;
	bh=6y7r/xxAQCs2vdgAOeRqiQCz9qIJavcgfh6JH9jsrhY=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=jtey5kuCd30ldUqqmAJ8lBkDsPzOkOtST1auBEvgoTmtI5/Pc/N8jU9EksjP6KICu+J6B9vHzTqKugTim4YjIZJlHcRz/dUR5SB51KhAkCB2HWAjyeJxAqK8cmIzJi74Aa4EePgKQKK8HuRTWG+u6rt68wtldcyAoJGN+p9pjJbSXBlpiNLhZrTRBQKg2bbAjnfMrzfZOIvic/O5AhclWH2kEi51iwRPw2bDtl0cyzRreexxnLm7Hhb4KYloUTW9GKIWx26DY/NKXQwmEqfDzDE42UNWWbUrSplx0NMLKY1qDbtZx5otQf7RfozILyADyaqNepyfehkKCq/J0VpPRQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lL3rfHNb; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lL3rfHNb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jj1Vj5FpGz2xLq
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 21:21:49 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6041A43327;
	Sun,  6 Dec 2026 10:21:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 131131F0092B;
	Sun,  6 Dec 2026 10:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796552506;
	bh=6y7r/xxAQCs2vdgAOeRqiQCz9qIJavcgfh6JH9jsrhY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=lL3rfHNblVQwGlpFhBAYJMf17/jb4knS3u+jdjxtsu3cUzSCmdSLy++9keY2LHzNc
	 zUovWP/wUsTzxo37cY7Og/EkfbSgw4j3eq7ogAwCpFcgWNNzPzlT6bzRCvyTblPkQ5
	 T5y4M9IdzpP80LgU56ol/nE40MrG2DIju8tamJfTQNEgVOvaPrwOaJRu6PX84KCK4T
	 9/g4OWIuE2PR1Z678L6ZFeCr3UvxJT+EyoeJsDsFKIXl/oFZPepevCdxrO1GTjPdG6
	 VWUzlpX2ymq90+sJDv9Ba4hukdJ7/H2MkBPtYSstkJf2kyzmqmJax+b8s1eHMLKAuk
	 35LezbyptaGaA==
Message-ID: <9422d3c7-b4ef-4d1b-ab70-181cf3536577@kernel.org>
Date: Sun, 6 Dec 2026 11:21:42 +0100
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
User-Agent: Mozilla Thunderbird
Subject: Re: Power Macintosh 9500 Regression.
To: Jann Goldberg <janntasticmug@gmail.com>, linuxppc-dev@lists.ozlabs.org,
 Thorsten Blum <thorsten.blum@linux.dev>
Cc: fthain@linux-m68k.org
References: <CAE4y3e+qSEntDi4ZbOfbyBdfDdwiVnKSwn5EQ+TVCqCAra6dPw@mail.gmail.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <CAE4y3e+qSEntDi4ZbOfbyBdfDdwiVnKSwn5EQ+TVCqCAra6dPw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jann,

+Thorsten, who is our powermac expert nowadays.

Any idea about the problem Thorsten ?

Le 06/12/2026 à 01:38, Jann Goldberg a écrit :

> 
> Hi, I have tested kernels that range from 6.18-7.3 on my old Macs. My 
> Beige G3 works fine with BootX and gets all the way to the shell. My 
> 9500 gets a hard lock not responding to reset or NMI at Preparing BAT. 
> Most likely down to MMU. I am having trouble figuring this issue out.

And before 6.18 is worked ? Are you able to tell from which version the 
problem started ?

After printing "Preparing BAT", bootx init calls btext_prepare_BAT(). I 
can't see any functionnal change in that function since 2005.
However maybe this is not the problem. Because that's the last thing 
bootx init does, after it just calls __start().

Do you use a given defconfig ? Otherwise can you provide your .config ?

Do you have CONFIG_BOOTX_TEXT ?

Did you try without CONFIG_STRICT_KERNEL_RXW, without 
CONFIG_STACKPROTECTOR, without CONFIG_PPC_KUAP and CONFIG_PPC_KUEP, 
without CONFIG_VMAP, without CONFIG_MODULES, without CONFIG_HIBERNATION ?

Christophe

