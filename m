Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5512606A32D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 07:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4aueviM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jknBH5Mbvz30DK;
	Wed, 09 Dec 2026 18:13:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796800423;
	cv=none; b=P0tKxuw011Hul3WsS+FMRLISVnRIojBCCAg5OXuwbPP7UFxbma+cCPBtQTORWWqNru7OZ/PaVsNNkvAi59T4C7T5izMnqUAq6Zu99d3wLKE4f86HYt9g9VSYKPyI0MA2xY12UzInlqXeqEQf7NkSBnuqLXmvLchIBd2RraOVssFMKiQtX6TpOBr0E5cUiJl1odHkE28tgrT2w0//ZyVLEED4MEwRYtMcnLv1+lMRVjTMisoBDMpA/195dWpZgRI5WZudkj6yXJm6AT23aTILK/nXTzc4AJILpAfPAROH3PZxcTer99CZEQ3fSRfL9Dfblwk9Iq0jCexfoaux3kx4Og==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796800423; c=relaxed/relaxed;
	bh=FUKfHly54XuD9LXNiVRUfGc4oz45qx9/pBAd+ko4c58=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=TDz0pTWYq1fdZgDKUKIxcrJa5fl2ZbN+O/0K/MY+nhVq8dOhqnrgnvkjXbywInw3S5efuKuOoWV1u6wZ7/v6SuQKgr41/BSOfYmFW9PhFMYrgmOXinASrB0e+CHp0iPfmyItnG2obBmi3oeXiw/it2FqUKzN1ujUMN/86/y1v7x74/3pQw6VUWTdhM8YIwR8KdRGiMdv35bFW5TOCZ0/tFqTskMuoKrKzg6f2k82PaiPiUtpgMZTwLyhR4fGrWWGitldn8TnyQZr724a4ixUDRfAZR6FOFkVcwkg2Hxbvnnc1i161Lwcoyk3YBfic0T9D173EnDFV1fVE9fUc+Lhaw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4aueviM; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4aueviM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jknBG6d7qz2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 18:13:42 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D806841F50;
	Wed,  9 Dec 2026 07:13:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CE891F00A10;
	Wed,  9 Dec 2026 07:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800420;
	bh=FUKfHly54XuD9LXNiVRUfGc4oz45qx9/pBAd+ko4c58=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=N4aueviMuXvKpjYfeKQoeOxiOc3LebM9EaBN6/6cnbCqxgHIcU/X98CVyvx0ezfO2
	 su9goByQMvcojbjQroZ2RcqqUhaO2LOKnFyNvrmblB4Tb3RPpNVji0T6FNpYOsLXEB
	 jNFOQyHBCLO41MHm154/c2s9CtID7qNOOvNe1UHzAbAkrn4QS5W28STrSL6Mau43lq
	 /3V3Un5MO1X3QkTBTPjKc+XwyBr37PSLv2TSDGPSuv4zRVcL+918roReDGPzQfXPsF
	 wS5g4mGCkMB7/IsiKmmssJUPhQdX4jpe8UfkuGeO4sC7DHpqU3z4bBxxkZHT/D0cNg
	 BzoLcmRDD7lcA==
Message-ID: <c4f86350-f8b7-486c-b941-e2b5224640e5@kernel.org>
Date: Wed, 9 Dec 2026 08:13:32 +0100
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
Subject: Re: [PATCH v3] powerpc: remove dead 440SP code
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.li@oss.nxp.com>,
 maddy@linux.ibm.com, Julian Braha <julianbraha@gmail.com>
Cc: mpe@ellerman.id.au, npiggin@gmail.com, Frank.Li@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, kernel-janitors@vger.kernel.org,
 linusw@kernel.org, kees@kernel.org, colin.i.king@gmail.com,
 rosenp@gmail.com, joao@joaoff.com, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
References: <20260901152341.1219343-1-julianbraha@gmail.com>
 <ar7J3nl2pNW-B7AO@lizhi-Precision-Tower-5810> <asOo1HzrYIysrWF_@parshuram>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <asOo1HzrYIysrWF_@parshuram>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Maddy, will you take this patch ?

Le 05/10/2026 à 15:40, Vinod Koul a écrit :
> On 01-10-26, 17:00, Frank Li wrote:
>> On Tue, Sep 01, 2026 at 04:23:41PM +0100, Julian Braha wrote:
>>> The 440SP config option can never be enabled, making all references to it
>>> dead code.
>>>
>>> The only board using CONFIG_440SP was IBM LUAN, which was commented out by
>>> commit f65573314e4e ("[POWERPC] Re-organize Kconfig code for 4xx in
>>> arch/powerpc") then removed by commit ff5f483f3091 ("powerpc: 4xx: remove
>>> commented out Kconfig entries").
>>>
>>> Let's remove support for 440SP, since nobody can be using it anyway.
>>>
>>> This dead code was found by kconfirm, a static analysis tool for Kconfig.
> 
>>>
>>> Signed-off-by: Julian Braha <julianbraha@gmail.com>
>>> ---
>>
>> Reviewed-by: Frank Li <Frank.Li@nxp.com>
>>
>>> Changes since v2:
>>> - cleaned up preprocessor condition
>>>
>>> Link to v2:
>>> https://eur01.safelinks.protection.outlook.com/?url=https%3A%2F%2Flore.kernel.org%2Fall%2F20260901150645.1199097-1-julianbraha%40gmail.com%2F&data=05%7C02%7Cchristophe.leroy%40csgroup.eu%7Cb4423620501240e1cc6608df22e63fc2%7C8b87af7d86474dc78df45f69a2011bb5%7C0%7C0%7C639268044447684864%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=tqFp%2BMGkstOmnpl1t3wZKYD1M7vKW%2BYM6Kmtr930mxg%3D&reserved=0
>>>
>>> Changes since v1:
>>> - added historic details to description
>>>
>>> Link to v1:
>>> https://eur01.safelinks.protection.outlook.com/?url=https%3A%2F%2Flore.kernel.org%2Fall%2F20260816125615.985387-1-julianbraha%40gmail.com%2F&data=05%7C02%7Cchristophe.leroy%40csgroup.eu%7Cb4423620501240e1cc6608df22e63fc2%7C8b87af7d86474dc78df45f69a2011bb5%7C0%7C0%7C639268044447712109%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=NW3GJ0gnGEvKD8pkJILnIlUo6iHUFV3mz7fNhpz8qAo%3D&reserved=0
>>> ---
>>>   arch/powerpc/boot/cuboot-katmai.c   |  2 +-
>>>   arch/powerpc/include/asm/async_tx.h |  2 +-
>>>   arch/powerpc/include/asm/dcr-regs.h | 10 +++++-----
>>>   arch/powerpc/kernel/cpu_specs_44x.h | 12 ------------
>>>   arch/powerpc/platforms/44x/Kconfig  |  3 ---
>>>   drivers/dma/Kconfig                 |  2 +-
>>>   drivers/dma/ppc4xx/adma.c           |  9 ---------
>>>   drivers/dma/ppc4xx/adma.h           |  2 +-
>>>   drivers/dma/ppc4xx/dma.h            |  9 ---------
> 
> Can you send dmaengine only parts please.. or if this goes thru ppc
> tree:
> 
> Acked-by: Vinod Koul <vkoul@kernel.org>
> 


Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>




