Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C07E606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 06:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZdPGbCtR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjX9W4zHwz2xlh;
	Mon, 07 Dec 2026 17:23:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796624623;
	cv=none; b=RpWebGNOT2xNHEEsnrBi4VTEW/cv3BHMfIXtISjBxH4B2c22RRKTNEW/u4T9NUbHMSoY4WuV9ZM2ESDcX5ECTPQmbMoX5ZUY8gOTpSsst9do1Hlcz8utLqs/4SV/1AOCYqXwb5uME38pM6w4b10Cp9jrgBZ84uf+RuBPgPBXGk24cpO8VhNBwk0cILw2GaYOFchcXd3zrR4RJ3MtVwXWCtOqrbn458xqrjPCg+fOTWFwxESxaQB41lKUX96ZAgdnKu9OB3hH+15nbg0F+JC7vvnCoteXQgE/SP8ufhSX5L7V+5NJzeZFGQMSIitNW6SCXdb0EAwyClu8Uhk8JzKN7g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796624623; c=relaxed/relaxed;
	bh=1fsLoH8fYWl+TX/oIjtjjyKlC7dtS637k4RjigNLK8s=;
	h=Date:From:To:cc:Subject:In-Reply-To:Message-ID:References:
	 MIME-Version:Content-Type; b=M03e7g+ClKKMXQ5FHufcyfcmoeI7ya4ZlBm7WyJBe6zL2evf+5SVGM9v5nmI0LiA+XKmlz/Ey4x1IYXnIslbT33qqHC6rdUZnfJ6Z82eOBj2t3EZeNNwj+aIVlzXLeDJYN+TeDKa4vrEwnYpdKEOyUFb0cwXE6MwLEg191+8nEkgr1mTU6yR/trNoZEkkvSJF6mP4hmCx9CQ0O4odrHqXrZLlyKPd+eP/yDr8U9k7b+KgP2aEyGJw+rxGz1Bc5bxjjx9onlbZjG/NiQXHbqijXlkfyCInMPHobL2Gb02qjZzK1ZVM5ofgZbOTDMA3ICh/fZloRmc0DIhC2jAJzRmOw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZdPGbCtR; dkim-atps=neutral; spf=pass (client-ip=103.168.172.159; helo=fhigh-a8-smtp.messagingengine.com; envelope-from=fthain@linux-m68k.org; receiver=lists.ozlabs.org) smtp.helo=fhigh-a8-smtp.messagingengine.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZdPGbCtR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.helo=fhigh-a8-smtp.messagingengine.com (client-ip=103.168.172.159; helo=fhigh-a8-smtp.messagingengine.com; envelope-from=fthain@linux-m68k.org; receiver=lists.ozlabs.org)
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjX9V2hVpz2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 17:23:41 +1100 (AEDT)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 5DD5A14000DB;
	Mon,  7 Dec 2026 01:23:38 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 01:23:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796624618; x=1796711018; bh=1fsLoH8fYWl+TX/oIjtjjyKlC7dtS637k4R
	jigNLK8s=; b=ZdPGbCtR9frFZrOkoXFq30HeqG084nQltZQQqj/mDMcjSATAfes
	VaNm06xnxWphlBsEaQy1ajDYSAEyw5AES31ldusz/eQm5F2hGQQnQaokQuxvHWUc
	9Rw05XkcBwKEd7SMM9CvaS+A+9PtzDHgHF2xTxydK6YvR8mi+avc3Mb7TINqb20S
	dGJmPI9eMujeLK9sR5SFzKZ/bjnIAJW2+GJkGi3skQtwjOuqeOCw+zPbP2buVufj
	ormQ8msgeCtQDqPIvebQy+3Y+W+olIrnmpvB0TXpyiGSTEKITwl1g1v293dy0syq
	ShJsHSYn4St4/O+xR1sF9NvkbEwROJ+S5+A==
X-ME-Sender: <xms:6lAWaxsW7Km8l9ymFxoSV1VnoOAC8iT4TdXnYiqtC7KhF7bd9Igkvw>
    <xme:6lAWaxWSclsEqzfkjf20RqQEfx6XtBY9VcOqMzPBOFIW8kEyQqyG_rG_T-tD7hYGr
    MdEkM7-gCV6MDM2hhuu5fy18Blw1HNlBGr7IXng1RKFZSvD432McjPP>
X-ME-Received: <xmr:6lAWa9GjdWNPygQcN__x1orhI4wGdgHUYHXnZAIAu9L3oif4alXVqqACDwGMhuUSTTNBJXnsXygyzLeNht3p0swWgjLliOCpa5k>
X-ME-Proxy-Cause: dmFkZTFvMS+1SpLmOEB3dtuYu3F9r1fxsh9ffD5QHOXGC7vNlpTxyTqVI/hJarCt/FPee2
    QXspJqum3VSQuGgYaQrGrvimEL9cjbIyOv8NCq9+fYot7NTWhjPZ3lt7yH4TXVi4G7es3p
    vRNjD7sMEI1jfSdM03I5xC71OfXKUEazPMS6c+9HbJzQjTSq6rUGS6wCdWZThhbm6FQcfF
    PPjoUwTRSyq5i1Wb0SY6zORP6CRpsSKOg0ZwASox1ZEEnjBNgzvrJdd0yAODrArDkYLLWG
    yjQCuAax5uh8ACZxpOKmFzVqfYP6rALnJ8+oPmfOcXsvfHGb2oK9A1gVmSRUtSAL85xtl7
    sgbf4dN7xUqEMCtw628jzF8aKBIWoX8z5VEmY++B7dz+5rv9DAs8o95fUooY6fI21TVDSg
    L9N9yJjJcP9A+1G5CcxAttDXeKLJzbl2cw/D8TfzbQCE44NyeZ215upgVRfbVUioPlmBpp
    nBQ8G2FqTdGWq7HT71Lv5RASU706PXqukRUw59NQX+7xM/RFFOONO0WWrcnBmtwPOVh/PM
    j9ATo70MDa9zYHNnolnuDQ7lw/w6+Qjs6BsmMJp2VbZpaha5aTW5FV771H1jQDUeZS1dUe
    Ji/Z1arlomNK+Eluf6kUf/b3OUj2LwEhp0FYc7dedZoJYTHE+tviDA041e9g
X-ME-Proxy: <xmx:6lAWaz2wkdIgXYuaZ0EoY2HoEJKgpG6fEsBXjEL7hHc0vFEGXXDCQA>
    <xmx:6lAWa_OUsB9J1RUFVYQu3r_J6FjNzo_OxSm6w582FApEcXI6mlFsRQ>
    <xmx:6lAWay4XAjKtYjHZhrp3btl1h3az0rmwWP_kgNXqvF1XanYqmbal3Q>
    <xmx:6lAWa516WMRGFSORcTF2DvdH-V5XQP7SnGysEUStwqPgWDSeJEBP2Q>
    <xmx:6lAWazIUrOcp9WOzP_B-ckNTVe48DThHTyCaII6WSW_BVaSMfKE-Xv_C>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 01:23:36 -0500 (EST)
Date: Mon, 7 Dec 2026 17:23:30 +1100 (AEDT)
From: Finn Thain <fthain@linux-m68k.org>
To: Thorsten Blum <blum@kernel.org>
cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
    Jann Goldberg <janntasticmug@gmail.com>, linuxppc-dev@lists.ozlabs.org, 
    Thorsten Blum <thorsten.blum@linux.dev>
Subject: Re: Power Macintosh 9500 Regression.
In-Reply-To: <6c5c03ea-d151-8d1c-166b-42210a61edef@linux-m68k.org>
Message-ID: <b69e0f8d-4dbb-98b5-37ee-4b90016f6590@linux-m68k.org>
References: <CAE4y3e+qSEntDi4ZbOfbyBdfDdwiVnKSwn5EQ+TVCqCAra6dPw@mail.gmail.com> <9422d3c7-b4ef-4d1b-ab70-181cf3536577@kernel.org> <axV66teSWm4kywf_@kernel.org> <6c5c03ea-d151-8d1c-166b-42210a61edef@linux-m68k.org>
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
Content-Type: text/plain; charset=us-ascii
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 7 Dec 2026, Finn Thain wrote:

> 
> On Sun, 6 Dec 2026, Thorsten Blum wrote:
> 
> > On Sun, Dec 06, 2026 at 11:21:42AM +0100, Christophe Leroy (CS GROUP) wrote:
> > 
> > > Do you have CONFIG_BOOTX_TEXT ?
> > 
> > I took a quick look at the code and would try CONFIG_BOOTX_TEXT=n next.
> > 
> 
> CONFIG_BOOTX_TEXT=n will get around a regression that appeared in v6.7. 
> But that got fixed in v6.19 with commit b94b73567561. Given that v6.18 
> thru v7.3 are also failing (as per Jann's bug report), there has to be a 
> second regression. So I would try this:
> 
> $ git checkout v6.7
> $ git cherry-pick b94b73567561
> $ make ...
> 
> If that works, Jann could bisect from v6.7 (good) to v6.18 (bad), 
> cherry-picking at each step, in order to find the second regression.
> 

I must correct my advice: the "bad" end-point should be v6.19 (where the 
cherry-pick is redundant). At this stage we don't know whether v6.18 is 
good or bad, because the cherry-pick wasn't tested at that time.

