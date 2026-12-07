Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58A1606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 05:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=p0eVLEXr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjVpk23rsz2xlh;
	Mon, 07 Dec 2026 16:22:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796620942;
	cv=none; b=d+qE9c6koYILMCgKeG45S6HQ1f35i+uhFnHm9aocwTMyREWcwMkiOrrB3EdLqjOdOovyGGI9bayRHPZIDW15J4ZFKVV6YaFQVu6IkH8RTsiOIlgGih38eBBHmpXAeFZBPX3W2H/9hmidHBhpq3Q6V/eejBW+Cn4Hp5eAA8q/l/ukgR1UMEO2MoKs0BCgt7gSscjTRjiw5Pmz8HMKInTZS/r2prWde4t6zv3QyD2oZyBc8Nr/D1xBdVrkNSJRmM7I9yPAwd0MKTmB2Xl6pZ4wevw+y5+gSVW26meIZcguC6rIGVjQ/JHjxYuf6vk222RDMv+rNaPXqF7UZABHGoNA2g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796620942; c=relaxed/relaxed;
	bh=iFhvlunHBKp0R2pp+TSFgqKQTbj60eTMgYczpyaj4mo=;
	h=Date:From:To:cc:Subject:In-Reply-To:Message-ID:References:
	 MIME-Version:Content-Type; b=Fdl5ErtAuARd2zfp6aIpdP5c15DvCbgY8w4eedoYRklFjaM9M3YNxCAIqwuXP699YC9ko/9HB2qdWgID2mEpRn4vIpjq+S86d/FUG0KP63CfIHZhkrkf5CVauR9LU6RvBj1aDuTO2FD8pUo0cw20DuwsmyKskYABHGpEOp5FeWQN3NuFOqLA7XjHr0li44/ts9v5ExTGjFdozVEVUaGQ224gXv30QTqYrpNbxUG++Exf7tto1ICHKPj0EuWL8DwRRS6raEv/oiHPcKnzLIh1Gkyd+VV2b8a0I+E8vj4IkqWBQDuiR+9ns1MeW2roOm7lqmH0w0YOPYLn7fzgtmg2nQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=p0eVLEXr; dkim-atps=neutral; spf=pass (client-ip=202.12.124.145; helo=fout-b2-smtp.messagingengine.com; envelope-from=fthain@linux-m68k.org; receiver=lists.ozlabs.org) smtp.helo=fout-b2-smtp.messagingengine.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=p0eVLEXr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.helo=fout-b2-smtp.messagingengine.com (client-ip=202.12.124.145; helo=fout-b2-smtp.messagingengine.com; envelope-from=fthain@linux-m68k.org; receiver=lists.ozlabs.org)
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjVpj0GzFz2xjN
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 16:22:20 +1100 (AEDT)
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.stl.internal (Postfix) with ESMTP id 272361D00172;
	Mon,  7 Dec 2026 00:22:16 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Mon, 07 Dec 2026 00:22:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796620936; x=1796707336; bh=iFhvlunHBKp0R2pp+TSFgqKQTbj60eTMgYc
	zpyaj4mo=; b=p0eVLEXrFAqpKPCAHot+o5ABi+g7ks33GyU0ZKyLShqxHbt6fgi
	491M5yCUVHGTEKDolYF1FwHwzEgLZnQOyDrYaXr3K5HXV++n41omDX67mhgoUID3
	3C2uOYjmGP34AVcp/7K1zfmk9HFppmPKnDCX9ok14mm8hHQ5vu8+hHFoANGRN8Vg
	6EivUv3H6dTHBbO3PBQtnXfszRRpPeCwcqGwiEZUwnWF14q6QNLXDGle1M8/xi8Z
	ezSXcQdLJ1YOjJvxbxPMKm/Jp8ZxAuwJVKe8P2pPp4dP+tpNCVLSaOytMgjINt9Q
	pGg9ifZNdLcFbTsxDnv4ubquTH1nmqngCJQ==
X-ME-Sender: <xms:h0IWa3S6Y5D5u0ytOQr5qWO7UTrXfUCW6UICZY6TOSBL3Ab_0TsRSQ>
    <xme:h0IWa_qBF6oZJ3-b6TwRRRF66JfMM_a3TzFO0iPKny_k1m_kF0wWjdW1Biouvf7Mr
    pwX4b_6-sKTwFZsAf1DhfBzW8NGVWjXWlpdzeZ30efoHfmhSlj78VaF>
X-ME-Received: <xmr:h0IWa1KGU8zfvaNUBU5KcBzGWHtQIG648d-AEpTz4t5ElUFrArZXg4IdpXUbDh-xLknEJTkfutoruad8JVJN550Pir5AI92DRgc>
X-ME-Proxy-Cause: dmFkZTFj4aENIjFXTy2nxxCzIuVB4n3XpGyM87L9NXioeVNgdZzSmBxaYgYtiEcGgQxikH
    CEZyjVieG9SjFrjwqnOhA0AgI2NekODIJZaMM+cgfDgpnAYO5pt2da8oHjb3Ue+vNgXZHl
    3SisRz/Nn4bsf5PaTP61bN6Kqq2FDUx2F0/9Yr+01k4YwkAb/KNomXqqtPACttbqi2G7lX
    6QvgRjtjpPKbWoB+orTTsIJY3BUhHUtUlb31wtanhBUctdIUTvOQOojcoCCvpVzTBoewfL
    5BSCnttgQSpsQjyP2nEsLbPs2Uvz1gL1xkIUwgDDQu5qX+FP83ZkVtM2TMLLSyT7nZ7Hd3
    AiomvfBYD6o5r35fGZdoO4WzJyOL0rF3Tify2C2yQJuzz7itN0i+B/ivV48ah4908wlA41
    /LsvJWgLvMdyYWLJq9tN0cmYlrUnTQAli4OztSs/K9PoSzpEZmSM8IXK9sIOPyCSiRtO5C
    vGhk5aqGFjiDc/OiXqugQweBxvXXEMEXsgZpTBz9icO859RxpnBPpbXXyE6k8j7cTYvFQs
    JsjT99URW5hx1nhABgDb5knTHjtoMFSw6xwF8ZfnQjyvajofZ4LusdjM8OV6KkS31IQLhZ
    SrYHxH74yHRGYpqIRFAzio6MU04u7vxQMziSmW7rvawlrPVQ+V6rqaZH3+tw
X-ME-Proxy: <xmx:h0IWayoHd3_fOhqRRmzJfdwAvWtUftgiDCqtYYtunVNnJ2olswBrsA>
    <xmx:h0IWa9yF63FxKdApLrhDD5E5CFw2oWtfawjO0YRn31GR_aueWKcN9A>
    <xmx:h0IWa2MAWE4rxNtniSUtxZfVfBXBuT-h87p4D6Ey11Kqd-A4qKP9Zw>
    <xmx:h0IWay5kTvdVynqFot-j3-NwJbBCeHw8Zzi0B09Xm3IEJTs925NY9Q>
    <xmx:iEIWa6KBMPxnvApSSv8ZildZrmFyR6ORw5O3WHiiKQcRqm-DraF9yaNk>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 00:22:13 -0500 (EST)
Date: Mon, 7 Dec 2026 16:22:05 +1100 (AEDT)
From: Finn Thain <fthain@linux-m68k.org>
To: Thorsten Blum <blum@kernel.org>
cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
    Jann Goldberg <janntasticmug@gmail.com>, linuxppc-dev@lists.ozlabs.org, 
    Thorsten Blum <thorsten.blum@linux.dev>
Subject: Re: Power Macintosh 9500 Regression.
In-Reply-To: <axV66teSWm4kywf_@kernel.org>
Message-ID: <6c5c03ea-d151-8d1c-166b-42210a61edef@linux-m68k.org>
References: <CAE4y3e+qSEntDi4ZbOfbyBdfDdwiVnKSwn5EQ+TVCqCAra6dPw@mail.gmail.com> <9422d3c7-b4ef-4d1b-ab70-181cf3536577@kernel.org> <axV66teSWm4kywf_@kernel.org>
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,LOTS_OF_MONEY,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 6 Dec 2026, Thorsten Blum wrote:

> On Sun, Dec 06, 2026 at 11:21:42AM +0100, Christophe Leroy (CS GROUP) wrote:
> 
> > Do you have CONFIG_BOOTX_TEXT ?
> 
> I took a quick look at the code and would try CONFIG_BOOTX_TEXT=n next.
> 

CONFIG_BOOTX_TEXT=n will get around a regression that appeared in v6.7. 
But that got fixed in v6.19 with commit b94b73567561. Given that v6.18 
thru v7.3 are also failing (as per Jann's bug report), there has to be a 
second regression. So I would try this:

$ git checkout v6.7
$ git cherry-pick b94b73567561
$ make ...

If that works, Jann could bisect from v6.7 (good) to v6.18 (bad), 
cherry-picking at each step, in order to find the second regression.

