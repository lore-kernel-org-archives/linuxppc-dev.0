Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC64C606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 06:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QH5ORgY2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq3RQ03TMz3cL8;
	Wed, 16 Dec 2026 17:09:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797401393;
	cv=none; b=laLrPhzMuv65arX2PmeXAQGddb3wyIaXRM2L2EWyLeKsF1CkS2kkkSo09kvVenPCqlMs9+z4AYV8awMry0yUhdG/vqIAA1Kie2+h5jaU/Dtb5j6JjCkE9qHxUMJKcTh91j4CohjbUNqCf+Con0ZCjQsmZU/EWASX+eyrWy13uro4BPgWBY2mEDbJZt9tWdZ7g4cYGsRRxF7PmoLYymfBFjF5zmopoZ2yF7CoOPG012bPmwdDp2DMMhobmrelVQKMbzd74wOK+fKKdR21WVp/X2DKqP6nZLUGTWBgCKha7qkiyl8iJTMIwzGPKnAbvk+2jpfkxtCcwH6v65t+1e0nBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797401393; c=relaxed/relaxed;
	bh=Ka4LHPBv1vDj2ONHGslO3QMfh1dSoPtLNMXyJ3VX/zM=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=fP4CZGyBKG+7SisxKRbsHRoKUN7vAT9jPMFxy+NqwRdvSV1qMhuslFjDIRSVTrOTuAjMppHGQD2itbZzw/D7BPGfLK92AK/8Qt4In9SajzMEfXYYPW8n4OPOQ3qfe/RZSDsfUHpnNS6A/axCzUyJH+3v+s3z1Usm/LGiSFkTLewCUdO15sSDAoOrgJ06jtqlOQ5RzOolNKl1rdejr9Tgesw49ye9wf01XIO3jq3lEerz5gUswpGTH4XtDp3SDox8Y41USsBG7ncKZDIcocmI2ojI6kb/yrPqCULnMEMVXqvm2MiJA0JXnjsH1zdh79Jv/OeQHw6cOpVDn5ygNo4+dg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QH5ORgY2; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QH5ORgY2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq3RN42h4z3cHx
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 17:09:52 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 790C4601EC;
	Wed, 16 Dec 2026 06:09:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0587B1F01568;
	Wed, 16 Dec 2026 06:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797401389;
	bh=Ka4LHPBv1vDj2ONHGslO3QMfh1dSoPtLNMXyJ3VX/zM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QH5ORgY2iOUU3Xq5QvdpjQe5YHkUiAvn/F0OH3aOYLxx5PsUtlFjKDYJaxoKFG5p9
	 IMKjXgelR3QwiLBOjL5j/6ceX0ctbcQ7TRMNwPIulf/7+olkoIc4PN0CPRiYIGr4ph
	 IfIghUXt6YN9qhnYp7k9jAPIh2LtEFAtBxaMYatbIwoi7hs54Fs8Ez87b8v2ZANmAk
	 tUaiQf6kQLOVfft63dxpsmj+PQDD6bEDNjDgtSazvP+RYNq5rfZsmJKMiAieNkQONK
	 0QeKHFg3pNkYLLD8mbOWuKOeVqoTyeFXVDByvbLD+FQ76vpcXBhrhvLGRgINtnyF2w
	 WHny7md5A078g==
Message-ID: <f76749a5-de58-463b-8f38-9072629ea59e@kernel.org>
Date: Wed, 16 Dec 2026 07:09:41 +0100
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
Subject: Re: [PATCH] powerpc/85xx: corenet: add fsl,ifc to device ids
To: Alexander Wilhelm <alexander.wilhelm@westermo.com>,
 Scott Wood <oss@buserror.net>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Frank Li <Frank.Li@nxp.com>,
 Li Yang <leoyang.li@nxp.com>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 Pawel Dembicki <paweldembicki@gmail.com>
References: <20261021-powerpc-corenet-fsl-ifc-v1-1-81c3984db460@westermo.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261021-powerpc-corenet-fsl-ifc-v1-1-81c3984db460@westermo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 21/10/2026 à 08:19, Alexander Wilhelm a écrit :
> [Vous ne recevez pas souvent de courriers de alexander.wilhelm@westermo.com. Découvrez pourquoi ceci est important à https://aka.ms/LearnAboutSenderIdentification ]
> 
> Commit 0bf51cc9e9e5 ("powerpc: dts: mpc85xx: remove simple-bus compatible
> from ifc node") removed "simple-bus" from the IFC nodes. Commit
> 25957f7c3dac ("powerpc/85xx: Add fsl,ifc to common device ids") restored
> the probing only for boards using mpc85xx_common_ids.
> 
> CoreNet platforms (T1023, T1040/T1042, T2081, ...) use their own
> of_device_ids table in corenet_generic.c. The IFC node is a direct child of
> the root there, so without a matching entry no platform device is created
> for it and its NOR/NAND children are never probed. As a result /proc/mtd
> stays empty.
> 
> Add "fsl,ifc" to the CoreNet device ids so that of_platform_bus_probe
> populates the IFC node and its children again.
> 
> Fixes: 0bf51cc9e9e5 ("powerpc: dts: mpc85xx: remove simple-bus compatible from ifc node")
> Assisted-by: claude-opus-5.5
> Signed-off-by: Alexander Wilhelm <alexander.wilhelm@westermo.com>

This patch is redundant with 
https://patchwork.ozlabs.org/project/linuxppc-dev/patch/20260922210531.1103068-2-paweldembicki@gmail.com/

Keeping the oldest one in patchwork as this patch doesn't credit 
original author.

> ---
>   arch/powerpc/platforms/85xx/corenet_generic.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/arch/powerpc/platforms/85xx/corenet_generic.c b/arch/powerpc/platforms/85xx/corenet_generic.c
> index c44400e95f55..881fd25cad10 100644
> --- a/arch/powerpc/platforms/85xx/corenet_generic.c
> +++ b/arch/powerpc/platforms/85xx/corenet_generic.c
> @@ -91,6 +91,9 @@ static const struct of_device_id of_device_ids[] = {
>          {
>                  .compatible     = "fsl,qe",
>          },
> +       {
> +               .compatible     = "fsl,ifc",
> +       },
>          /* The following two are for the Freescale hypervisor */
>          {
>                  .name           = "hypervisor",
> 
> ---
> base-commit: 2c455ddca7827ad8fa3a64fdbf5a60efb928b46a
> change-id: 20261021-powerpc-corenet-fsl-ifc-215c32e2bee2
> 
> Best regards,
> --
> Alexander Wilhelm <alexander.wilhelm@westermo.com>
> 


