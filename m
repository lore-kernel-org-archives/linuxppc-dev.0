Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FCF606A322
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 18:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkO7zfJQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpld64tvSz3c4P;
	Wed, 16 Dec 2026 05:17:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797358634;
	cv=none; b=A9CTv9AY4RaDVyGzsWm3IEuRM6xSNkb4QIr+6T4tqz+WViRrUja1RhE/2mxYZR0zhQlRLQvragURX0NCubu7yugyHBWpvt4f5XAdraaTZnB25Lk6WXiD8Eo0DUnsh033vBIbn6rTvUAxVdNdnE5x3iY+9j39hjD9OWpFsC5yhWYBUWESm5fDs8D1m3QGLHJrK8uaMqq2Nt6wqnQZ7JN+0E2OX1wuS4am83iVIEEI5ODDRlsK3tNPKUavmLEn46CW6+SQKeIY6BFi0yOo7AEJzV09rAIS+fUbiQISjYS8XWYUq6RrdZJGEMu47BUqOFBZJKZJqG1aQnDhYSWCR+453A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797358634; c=relaxed/relaxed;
	bh=BsCUBoMA+6FAtpSgdTlPwOvJG13WmNE2lsFCpTuoZD8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=lJHYl4GXShrLzkCmI1H9QMZmBCKyJtiBqLd8mXktlgjRwFb4poC3oa7I6pwfCvNtJHrJD+/PsYcXnaazviXpGOPHgm1hwd/uGejjmi9h+8MN5sttrAx+WccmprTtPfLP70wQpNzem+Fwa4xttUXA/bi/tR2PG+I5l7L1N4FnQnp3GGt8J+KORF4xboQd+QwGtZer/cA6uyg3kaC4TZmsNOiX8PqzCbr1ogjhlEm9ggfi2fWPGdFP5IM1CfYDqrBRP0T7GYRJ+fOXQvhUJo1ZXnK7BnoiUlsT5rjmKSqSPqrEiCtTj4jZO5cf2EczAy0VuevZO4myVV5HbkALD+VoqQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkO7zfJQ; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkO7zfJQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpld572mcz3c2v
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 05:17:13 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6360244532;
	Tue, 15 Dec 2026 18:17:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D37091F00936;
	Tue, 15 Dec 2026 18:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358631;
	bh=BsCUBoMA+6FAtpSgdTlPwOvJG13WmNE2lsFCpTuoZD8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YkO7zfJQu3B67WeWK3TTlXQB8FV+F9pSpS4jjxz2V3KdnPKjYv47fls3YqSKWqtqq
	 af+auDoCLvrNhHDAbt56Pz3Og8KygKICjaK584A5YldhOpDM1+hEe0i75mZL+cxV84
	 Tl2fRqFO7wUto6+oM3/7iVV8J2kzLyhL/8k1BS3sqoA/B7F4u/wPxfBrMy4W9ADLDS
	 J5J5YoW1nnSxZaNup2REDJV8f11WDNfW74uBLubRDpWl+PValv7fQ8wpUFXI4PnLih
	 o0HpI5tc2p1JHii0X2GML/X1UjKAXjXWWkUQz328cDaaOvYx3Zx905r3sMPIwMYhyJ
	 RwJo7FGgREmsQ==
Message-ID: <8f0537dd-b1fa-4b91-aa7d-3cbbe32f42ad@kernel.org>
Date: Tue, 15 Dec 2026 19:17:04 +0100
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
Subject: Re: [PATCH] soc: fsl: dpio: Unlink the notification context on
 registration failure
To: Ioana Ciornei <ioana.ciornei@nxp.com>, Josua Mayer <josua@solid-run.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Haiying Wang <haiying.wang@nxp.com>, Stuart Yoder <stuart.yoder@nxp.com>,
 Roy Pledge <Roy.Pledge@nxp.com>, linux-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org
References: <20261214-dpio-notify-ctx-unlink-v1-1-7290298d033b@solid-run.com>
 <zkwxokeuu7ggjohospgavaq43lprnvcruzwmh5vyf6d2etca3a@xhrulmducwzc>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <zkwxokeuu7ggjohospgavaq43lprnvcruzwmh5vyf6d2etca3a@xhrulmducwzc>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 15/12/2026 à 17:36, Ioana Ciornei a écrit :
> On Mon, Dec 14, 2026 at 12:41:56PM +0100, Josua Mayer wrote:
>> dpaa2_io_service_register() adds the notification context to the DPIO's
>> list before enabling CDAN generation. If enabling fails, the error is
>> returned with the context still on the list. Callers such as
>> dpaa2_eth_setup_dpio() then free the channel that embeds the context,
>> leaving a dangling list entry that later list operations write through.
>>
>> Remove the context from the list when enabling CDAN generation fails.
>>
>> Fixes: 780b626323d7 ("bus: fsl-mc: dpio: add the DPAA2 DPIO service interface")
>> Assisted-by: LLM

This is outdated, see commit 1e035297ffda ("docs: remove Assisted-by 
references")

I will remove it while applying.

>> Signed-off-by: Josua Mayer <josua@solid-run.com>
> 
> Reviewed-by: Ioana Ciornei <ioana.ciornei@nxp.com>
> 


