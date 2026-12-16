Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFC0606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 06:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8yrl6DV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq3SY3X4Xz3cLN;
	Wed, 16 Dec 2026 17:10:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797401453;
	cv=none; b=Lu08DpzqMFpGLu+P6q/RLfxJtBmf8DiCzrwWgfdWK/2iRxUKlelvmVndkJpx18VrYQKQhRyWrVw21uVavndWtR1XMt3tTXVtWRwK85krqOOJvY8kbwXzkpweOsb1gt/H75wJ5QTRQ4U0/NQGex3DWssS2TAGX2rkfoGAOMnWBg/uV6FSlGJt6f7eKD46/KEVs0Lhs6QPlw5SXFw926jf8RTDiQtU4Ifk3V/rUF248dDIHpomwFox5PYDRkYykaEbMyV9Q8vQcd79bIuquN121zSBLEMTZSwChYUf26rSjl9ptek/+ZsYbc0pmI1HRkiPaGcpxd5fnQF7cZLC/WyI8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797401453; c=relaxed/relaxed;
	bh=x4TiX2A+i9Zwg3a7x0fnYiIf4B+ReM6CUlDjmVmxe0Q=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=Jn+NCXmO0vieIsQtvL26Siq1wI8YzsXUhMXZq3E4rtrUghXO9nd4J/VSP/+TevQa5fByyHS+Hh8m8HNFDK/S77MVvGPJirbi/PPT+2IlI3VKhNSwUnxTVgt55ma5YtKR7zkfekVD6Q7HF5xba5ri5elqNMxubGtDcOrD6sAMu8GFzjF9k0SHyOclC0LLI1XQWrYOAYA4gtSWFPcs7YEZ2S8TGeg2pTKJgGgx2kf6AjtZHAmzrErLJDm/x0ElLkNutx7mghhOwBCPtaMFJG5RKLInLuDKdUZPWZYlv+6kb4o6rAtmchcxXy4Sd6CuKg7wQRJOI0s4ndYI7BJkv9HMbQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8yrl6DV; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8yrl6DV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq3SX66dnz3cL8
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 17:10:52 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 286B142489;
	Wed, 16 Dec 2026 06:10:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D33981F00936;
	Wed, 16 Dec 2026 06:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797401449;
	bh=x4TiX2A+i9Zwg3a7x0fnYiIf4B+ReM6CUlDjmVmxe0Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=h8yrl6DV9tecBfg45L5apJyTiix59v6dKQ92OkVTixcfUJSnp7I99H6UhJaul2sD1
	 vWuymrLujZIOeYdXTf9918vq3jiPO4LwqQ/yi2InsENY3TFZS3el0AulgqOV6zVi7J
	 q77ZuPa+6m/TKSf1l+Hya6dV3i6gxXagi2XC/4rHpvjDt2VqU8vAvIBHqd30jqx+76
	 0G4dEQAA+GK5xrvOY4LLMEmxOPtHmT5o6GLqppSd4VDYN7KfeH3B72f6M8sT2pp3EY
	 lOBM8frvNnLXHwOYMoy0YfZHsNPYzzbi9eTjguRdTEjC1x6Qyt8etlQuGBhu2Hoy7N
	 N2qLZ6lJDyDOQ==
Message-ID: <85f27dc6-1c4d-4182-b8a9-f832e6024024@kernel.org>
Date: Wed, 16 Dec 2026 07:10:42 +0100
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
Subject: Re: [PATCH] powerpc/85xx: Add fsl,ifc to CoreNet device ids
To: Pawel Dembicki <paweldembicki@gmail.com>, linuxppc-dev@lists.ozlabs.org
Cc: rosenp@gmail.com, Scott Wood <oss@buserror.net>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Frank Li <Frank.Li@nxp.com>,
 Li Yang <leoyang.li@nxp.com>, linux-kernel@vger.kernel.org
References: <20260922210531.1103068-2-paweldembicki@gmail.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20260922210531.1103068-2-paweldembicki@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 22/09/2026 à 23:05, Pawel Dembicki a écrit :
> [Vous ne recevez pas souvent de courriers de paweldembicki@gmail.com. Découvrez pourquoi ceci est important à https://aka.ms/LearnAboutSenderIdentification ]
> 
> Commit 0bf51cc9e9e5 ("powerpc: dts: mpc85xx: remove "simple-bus"
> compatible from ifc node") removed the incorrect compatible string from
> IFC nodes. Commit 25957f7c3dac ("powerpc/85xx: Add fsl,ifc to common
> device ids") subsequently added an explicit match to mpc85xx_common_ids,
> allowing of_platform_bus_probe() to create the IFC platform device.
> 
> CoreNet platforms use a separate of_device_ids table, which still lacks
> the corresponding match. As IFC is a direct child of the root node on
> these platforms, its platform device is not created and the controller
> and its flash children are never probed.
> 
> Add the missing match to the CoreNet device table.
> 
> Fixes: 0bf51cc9e9e5 ("powerpc: dts: mpc85xx: remove "simple-bus" compatible from ifc node")
> Signed-off-by: Pawel Dembicki <paweldembicki@gmail.com>

Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>

> ---
>   arch/powerpc/platforms/85xx/corenet_generic.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/arch/powerpc/platforms/85xx/corenet_generic.c b/arch/powerpc/platforms/85xx/corenet_generic.c
> index c44400e95f55..fe9e7ba5b77e 100644
> --- a/arch/powerpc/platforms/85xx/corenet_generic.c
> +++ b/arch/powerpc/platforms/85xx/corenet_generic.c
> @@ -70,6 +70,9 @@ static const struct of_device_id of_device_ids[] = {
>          {
>                  .compatible     = "fsl,fpga-qixis"
>          },
> +       {
> +               .compatible     = "fsl,ifc",
> +       },
>          {
>                  .compatible     = "fsl,srio",
>          },
> --
> 2.43.0
> 


