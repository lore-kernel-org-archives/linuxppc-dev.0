Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE23A606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sun,  6 Dec 2026 15:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiA+7Irm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jj7w35R9Jz2xGF;
	Mon, 07 Dec 2026 02:10:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796569843;
	cv=none; b=a73jXc+kecJMsckJQs1o0ZbIyttjA/F2CmyuoSgStmIA0u42udQ9AmQxw8YivSqFSnHsSnfrvMXIehtupLs8ptLe1ELI9d+ZAuVI7fGlJv2kaM5NDMzaniugW4dgDoFs4SWxaZokTfoJgrHmbiOcPZ9x1dBxr5k5d924RYiF9SRIYTwRUEBBTRtsmBY3hQw4vGELpwXPCeGp/cMUKJ2AlM//3feH35H3r7k4K9R/ELgwhCoW+1FVL9683FyDYDH+vCi8sqC4riCLit9bLRmXbxyxn0jg1doeCnYU9S5fdTtj7PfOwltICVcG1A0SQjEZwQ8uN6NiZGDD9aj1bDZ8mw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796569843; c=relaxed/relaxed;
	bh=LSxNKUi5fs3QAk4qJ1mFBttxpidDtqVTrFgnj02PlZo=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=PC73eLnQdMSoeIpufNBmK2lh06xA8SDUlNqpSGbLGvbrGQCDBmEN6gBrKXKPZFMjy90ICIXXRFqx6/bOWOcKELTVnm1XL5oTsdyz89nF/oW6my3g9ooyrZ5rCSJZOHkKn8HeVyAcfsYxpvndrW1/LOH/nW6MuEc9tPab1Io2ovAhF/g5bvLJgjU940XIbJrABQFcl0jvikQT78bFauZGxWBH8zxnUK13ctscmfDnAYrZaJkkcqDErk3cJ9AkPFla0N3CSeW9St5RHSesu212xKpMLZS1esDRXF0OIF3mIFJEC8mqdaFf/6e0IcALoQAvYpR8nyYKHq3AxWODwiT8GQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiA+7Irm; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiA+7Irm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jj7w1724rz2xDD
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 02:10:41 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F2F1D44D2F;
	Sun,  6 Dec 2026 15:10:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9296E1F00A07;
	Sun,  6 Dec 2026 15:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796569838;
	bh=LSxNKUi5fs3QAk4qJ1mFBttxpidDtqVTrFgnj02PlZo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JiA+7IrmjBN0DrniJXRp08AYJsiaMxxEx0I/zoXF5PpKgES+R8Op1kRUa6PPB0rok
	 1gJH2ggaw9qqOqu2YgRGKzNx2gTxJSCVR/f4lK9nE3wvzfxXFMNeIXLpKPpSBVCZk2
	 nSfIEvNsw3TlUbCssbRuJefy/xhXXA7Hjg8PO8VlquqWUc2XMlfUp5hurN+Z+2IkSe
	 FHz37pgGzbUzvHv+s2Jv6M7hocxZe3quzaIPCFFIgXojapW+Gp4Alf9dhLLpWF99+y
	 gskDaa3yWqlV0QOSX64nyEbFkU/7KyhTLya5Th0w1eZY/fHvWSBdrCPv/AXiX6Y7eU
	 aIfhAxqAKvMOg==
Date: Sun, 6 Dec 2026 16:10:34 +0100
From: Thorsten Blum <blum@kernel.org>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Jann Goldberg <janntasticmug@gmail.com>, linuxppc-dev@lists.ozlabs.org,
	Thorsten Blum <thorsten.blum@linux.dev>, fthain@linux-m68k.org
Subject: Re: Power Macintosh 9500 Regression.
Message-ID: <axV66teSWm4kywf_@kernel.org>
References: <CAE4y3e+qSEntDi4ZbOfbyBdfDdwiVnKSwn5EQ+TVCqCAra6dPw@mail.gmail.com>
 <9422d3c7-b4ef-4d1b-ab70-181cf3536577@kernel.org>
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
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <9422d3c7-b4ef-4d1b-ab70-181cf3536577@kernel.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 11:21:42AM +0100, Christophe Leroy (CS GROUP) wrote:
> Hi Jann,
> 
> +Thorsten, who is our powermac expert nowadays.
> 
> Any idea about the problem Thorsten ?

Disclaimer: My pmac experience is mostly with G4/G5 machines.

> Le 06/12/2026 à 01:38, Jann Goldberg a écrit :
> > Hi, I have tested kernels that range from 6.18-7.3 on my old Macs. My
> > Beige G3 works fine with BootX and gets all the way to the shell. My
> > 9500 gets a hard lock not responding to reset or NMI at Preparing BAT.
> > Most likely down to MMU. I am having trouble figuring this issue out.
> 
> And before 6.18 is worked ? Are you able to tell from which version the
> problem started ?
> 
> After printing "Preparing BAT", bootx init calls btext_prepare_BAT(). I
> can't see any functionnal change in that function since 2005.
> However maybe this is not the problem. Because that's the last thing bootx
> init does, after it just calls __start().
> 
> Do you use a given defconfig ? Otherwise can you provide your .config ?

The machine specs would also be helpful in addition to the .config.

> Do you have CONFIG_BOOTX_TEXT ?

I took a quick look at the code and would try CONFIG_BOOTX_TEXT=n next.

Thanks,
Thorsten

