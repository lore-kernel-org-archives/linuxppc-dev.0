Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEE0606A327
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 11:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICKFFxtG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jny28712dz2xr2;
	Mon, 14 Dec 2026 22:02:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797246160;
	cv=none; b=FC2n1vy4XnOLdiOeZmdgCgXPWTDpdDGBluGLaw0upBBzNuoDsWLZJICiFnBzPKiICwclOa115NZpaq4DE9HlEbsM1FNuLTC1SMpYO3fW06c+C/04fbF/oC4Aaz83yZrHUBdxEamdHrpz86V/3d+PUIuUZDo2TYedu+ZlyxxQLdvM3Y0O0lR6AVeKikI/q2x6sLZmywSbIFg/QL00IEC7PsTmEepEditBmFghKvyGIiNOHUcYA49K+DW3AXkyirJeh++A1K8xIIGxBnVMcxMfpQGhSdXN6blJUOUZyNMtd1DpP4zBM/BW6Yy3lAPZBQfSUMucFUn5H9ApvZuWgv/+Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797246160; c=relaxed/relaxed;
	bh=EPH6zAFEnXG9jaMgUJFZ1TDWjKWQjgZHsMWRczhP7Bo=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=mOmTRQaO40EVgO7Mkcj4nzFEvY/c1PwBBh4GS7Urni8T21YKEz1jAypreFsZ8DTX1NG1yF0GynAcY3MYQ4gcDxdhsXgKR8p+V8+9mMI/xgYN6rekGDbH7E+xRYt9+vZFL+6vrQA8B6Q768lSOzWrMuF8S7O21wYxamIUpwPvstJDb3xm4+dfHgaBwkRB6I3VDnza7i006T8QayIUtfDALINbcxGE1AA7DiOK13e1R4UWpaXKiOr2HDnBdIjr2zM6hbgfmcXYvMfXXtmewBLk9Id+NBkyZIuR+NTyfTPzg4Vc+4cjofN764tQ3UGQrhUv/njx8nEjuqyInB4XQ6cIbA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICKFFxtG; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICKFFxtG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jny274mz5z2xmk
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 22:02:39 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B9ACD61852;
	Mon, 14 Dec 2026 11:02:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C0B31F00936;
	Mon, 14 Dec 2026 11:02:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246156;
	bh=EPH6zAFEnXG9jaMgUJFZ1TDWjKWQjgZHsMWRczhP7Bo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ICKFFxtGjtHnwF+rc7Te7X1UXqlC3h4Kz/EhPAxGuLtIIF9mCkwAVyJVFPPFdGojl
	 C8gG6cV46EX+Bo/aBSKRYgW7E/mrSO4UrbCevUaRYEJ3Nfj+7cJGMX38KWA4bg0rdX
	 47S/t/8Pc3vXeKVnrNtpVWWOPtRcw3gUBhr/7LRdokCoPeEP7GNCnPfZ7MJGo3+x7z
	 I9G7wHQOlxNp2Ama+moGPDtF4R4yJ/DAVilJypqjWVzKQLfG3GbLHwYDjCSHtwbsc4
	 VqqGG7CLvkg0aco0LZ0AYlkVJUuPmI7srM64tVUBqxgTvAvehZqTUN57gSoF4RpxO2
	 veTcIDFajHP/g==
Date: Mon, 14 Dec 2026 12:02:31 +0100
From: Thorsten Blum <blum@kernel.org>
To: Francisco Maestre <francisco@maestretorreblanca.com>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] macintosh: windfarm_ad7417: fix coding style issues
Message-ID: <ax_Mx--R-BnumkLa@kernel.org>
References: <20260503005723.68888-1-francisco@maestretorreblanca.com>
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
Content-Disposition: inline
In-Reply-To: <20260503005723.68888-1-francisco@maestretorreblanca.com>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Francisco,

On Sat, May 02, 2026 at 07:57:23PM -0500, Francisco Maestre wrote:
> Fix several coding style issues detected by checkpatch.pl:
> 
> - Add missing space before open parenthesis in switch statement
> - Fix duplicated word 'a' in two comments ('a a' -> 'a')
> - Replace bare -1 return values with proper -EIO error code
> - Fix alignment of dev_dbg() argument continuation line
> - Use !ptr instead of ptr == NULL for NULL pointer check
> 
> Signed-off-by: Francisco Maestre <francisco@maestretorreblanca.com>
> ---
> v2: Resend as individual patch, not part of an unrelated series.
>  drivers/macintosh/windfarm_ad7417_sensor.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)

[...]

> @@ -63,7 +63,7 @@ static int wf_ad7417_temp_get(struct wf_sensor *sr, s32 *value)
>  
>  error:
>  	mutex_unlock(&pv->lock);
> -	return -1;
> +	return -EIO;

Please separate the cleanup from the errno changes since those reach
userspace. A failed sysfs sensor read would change from EPERM to EIO.

> @@ -141,12 +141,12 @@ static int wf_ad7417_adc_get(struct wf_sensor *sr, s32 *value)
>  
>  	error:
>  		dev_dbg(&pv->i2c->dev,
> -			  "Error reading ADC, try %d...\n", i);
> +			"Error reading ADC, try %d...\n", i);

This would fit easily on a single line.

checkpatch.pl shows a few more warnings, some of which would fit well
into your cleanup.

Thanks,
Thorsten

