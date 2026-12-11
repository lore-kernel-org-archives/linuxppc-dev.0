Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2612606A31D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 23:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZICsm/E
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmQPG2SR2z30Tf;
	Sat, 12 Dec 2026 10:13:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797030834;
	cv=none; b=NFqhJsLFizTok7SX94IvK00yHZ597R8PT6+LTCX8CfUOwleJAE4kkFnWXiZajB66EOvtzwLO/L+iLPXbb1XPjoLm7+CWlvJtXFNNPPU8JQ/qTP5tAiflgmHI9uxUS/NWh5pZSYopknBgrRcrBeiEufOlcr0a39iD+78xeVGZ78jUPgs8aCt3nTHHF6AWK+D32I5k8NNBdSWrvqjZibjOgYbrzsZ1cdbfewiJYMKSVnv2qGiOyFKoxCZFY/TyYI/f16kW3DT0SvJVDmjBJPt1ey8/qAs9gNHC4D7G0NMyC5uJ4eo82fl5hZ2VSbcXS2z87/Ou00afPebkS+eqsrkCAA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797030834; c=relaxed/relaxed;
	bh=OOzZdJurZNTV/eU7bloMmPni3IDIMuOV8UhOdMYf1kA=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=U6/grhGfyVB7gCXu7clnwzDDPrMyT4IZBaCIc5uIrXTmMu6HEQGYzjvyK1Mhp7nqs3eHueZoKEjEx8JJi7wWj6/+1LY4zGwmJim2IsTZ08BjUgkhDqjhOsIR2w5zuLNnIJqJIjmstWkbfijAaRh1xC3lkccDibOXFAqNBrOeVJxh7ujYPn3GRRTVjyrqQk3utQ5yH7cpqEW/Ii5EsdMB05yqqw0PuckW4FQB4YrMf24ORS3qjV+tOJiziY+JAUkn35Wa9Zr+U0laHhvNsstT0SU7wzXhjAjIszLXgqLn12yKYifueaEICIqpTU+jB6OcjW7/OJDDG6xmIwjqnqLrUg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZICsm/E; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZICsm/E;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmQPF1sNHz2yjV
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 10:13:53 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 00AF861856;
	Fri, 11 Dec 2026 23:13:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A8F61F01562;
	Fri, 11 Dec 2026 23:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797030830;
	bh=OOzZdJurZNTV/eU7bloMmPni3IDIMuOV8UhOdMYf1kA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BZICsm/EJQxRq6W5DMUHlh3AxEntpK/W4UTXLPc5Q/nwc0h7PAp/iXehKo7YR+BMs
	 taIALv/OFajAPOm+uNXCam9Pm8WlCQ+c5jQopeI8Sso/3jbUzs5GKVisKkg9VoA+Jr
	 39vGofSw4+smi/0G+uoMSRkUXJ7AWP4mYviOCnpkUN0X8knJ3Thuzh9yOVDr4t0b8L
	 zFb0MBwzykLg0uXA3AlbDrnDbRIqr1IXyaPZnhfaOrgwAkXDcAjRZ50uhv38Fr2Cxc
	 ATeb5N4V9AuqI33EJKGLVMd7S7CVe/za/EW19TNtzH9aGjn08+Mn+4rYozm7isdUEU
	 uGtvIXl/nyYlQ==
Date: Fri, 11 Dec 2026 23:13:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ahmed Tiba <ahmed.tiba@arm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Tony Luck
 <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, Hanjun Guo
 <guohanjun@huawei.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Shuai
 Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, Saket Dumbre
 <saket.dumbre@intel.com>, Davidlohr Bueso <dave@stgolabs.net>, Dave Jiang
 <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>,
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>,
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, Mahesh J
 Salgaonkar <mahesh@linux.ibm.com>, Oliver O'Halloran <oohall@gmail.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, linux-kernel@vger.kernel.org,
 linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev,
 linux-cxl@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
 linux-edac@vger.kernel.org, linux-doc@vger.kernel.org,
 pawel.chmielewski@intel.com, rdunlap@infradead.org, justin.he@arm.com,
 David.Hu2@arm.com, Michael.Zhao2@arm.com, icheng@nvidia.com,
 Dmitry.Lamerov@arm.com, maciej.wieczor-retman@intel.com,
 sourabhjain@linux.ibm.com
Subject: Re: [PATCH v8 22/22] RAS: add firmware-first CPER provider
Message-ID: <20261211231336.776e20c6@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b@arm.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:40:27 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> Add a firmware-first CPER provider that reuses the shared
> GHES helpers, wire it into the RAS Kconfig/Makefile and
> document it in the admin guide.
> 
> Update MAINTAINERS now that the driver exists.
> 
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
A few things inline. + I fully agree with Bjorn that there is stuff
in here that looks like it would be better as precursor patches.

Thanks

Jonathan


> diff --git a/drivers/ras/cper-esource.c b/drivers/ras/cper-esource.c
> new file mode 100644
> index 000000000000..221b5f97e335
> --- /dev/null
> +++ b/drivers/ras/cper-esource.c
> @@ -0,0 +1,356 @@


> +static int cper_esource_init_pool(void)
> +{
> +	struct device_node *np;
> +	unsigned int count = 0;
> +	int rc = 0;
> +
> +	mutex_lock(&cper_esource_pool_lock);

guard()() and return directly on error.

> +	if (cper_esource_pool_ready)
> +		goto out_unlock;
> +
> +	for_each_compatible_node(np, NULL, "arm,ras-cper")
> +		if (of_device_is_available(np))
> +			count++;
> +
> +	rc = ghes_estatus_pool_init(count ?: 1);
> +	if (!rc)
> +		cper_esource_pool_ready = true;
> +
> +out_unlock:
> +	mutex_unlock(&cper_esource_pool_lock);
> +	return rc;
> +}
>
> +
> +static void cper_esource_ack(struct cper_esource *ctx)
> +{
> +	u32 val;
> +
> +	if (!ctx->ack.present)
> +		return;
> +
> +	val = readl(ctx->ack.addr);
> +	writel(val | BIT(0), ctx->ack.addr);

Why that bit? Probably wants a define to give it a fancy name
+ a spec reference next to that to tell us why BIT(0) is magic.

> +}

> +
> +static int cper_esource_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct cper_esource *ctx;
> +	resource_size_t status_start;
> +	size_t size;
> +	int source_id;
> +	int rc;
> +
> +	ctx = devm_kzalloc(dev, sizeof(*ctx), GFP_KERNEL);

	ctx = dev_kzalloc_obj(dev, *ctx);
Whole tree moved to this style recently.


> +	if (!ctx)
> +		return -ENOMEM;
> +
> +	ctx->dev = dev;
> +
> +	ctx->status = cper_esource_map_region(dev, 0, &size, &status_start);
> +	if (IS_ERR(ctx->status))
> +		return PTR_ERR(ctx->status);
> +
> +	if (!IS_ALIGNED(status_start, sizeof(ctx->estatus->block_status)))
> +		return dev_err_probe(dev, -EINVAL,
> +				     "status resource is not naturally aligned\n");
> +
> +	ctx->status_len = min_t(size_t, size, GHES_ESTATUS_MAX_SIZE);

Why do you need to force the type here?  min() is almost always the right choice
unless something odd is going on.

> +	if (size > ctx->status_len)
> +		dev_warn(dev, "using the first %zu bytes of the status region\n",
> +			 ctx->status_len);

Warning should probably indicate why that is bad.

> +	if (ctx->status_len < sizeof(*ctx->estatus))
> +		return dev_err_probe(dev, -EINVAL,
> +				     "status region is smaller than a CPER header\n");
> +
> +	rc = cper_esource_init_ack(ctx);
> +	if (rc)
> +		return rc;
> +
> +	rc = cper_esource_init_pool();
> +	if (rc)
> +		return rc;
> +
> +	ctx->estatus = devm_kzalloc(dev, ctx->status_len, GFP_KERNEL);
> +	if (!ctx->estatus)
> +		return -ENOMEM;
> +
> +	/* Keep source_id 0 unused so a zeroed header is never treated as valid. */
> +	source_id = ida_alloc_min(&cper_esource_source_ids, 1, GFP_KERNEL);
> +	if (source_id < 0)
> +		return source_id;
> +	if (source_id > U16_MAX) {

ida_alloc_range() and clamp it to between 1 and U16_MAX.  


> +		ida_free(&cper_esource_source_ids, source_id);
> +		return -ENOSPC;
> +	}
> +
> +	ctx->generic.header.type = ACPI_HEST_TYPE_GENERIC_ERROR;
> +	ctx->generic.header.source_id = source_id;
> +
> +	rc = devm_add_action_or_reset(dev, cper_esource_release_source_id,
> +				      ctx);
> +	if (rc)
> +		return rc;
> +
> +	ctx->generic.notify.type = ACPI_HEST_NOTIFY_EXTERNAL;
> +	ctx->generic.error_block_length = ctx->status_len;
> +
> +	ctx->irq = platform_get_irq(pdev, 0);
> +	if (ctx->irq < 0)
> +		return ctx->irq;
> +
> +	rc = devm_request_irq(dev, ctx->irq, cper_esource_irq, 0,
> +			      dev_name(dev), ctx);
> +	if (rc)
> +		return dev_err_probe(dev, rc, "failed to request interrupt\n");
> +
> +	disable_irq(ctx->irq);

IRQF_NO_AUTOEN as flag to the request and can drop this disable call.
However I would like a comment on why it is necessary to disable it before
calling cper_esource_process but you couldn't just do that before requesting
the irq.


> +	cper_esource_process(ctx);
> +	enable_irq(ctx->irq);
> +
> +	return 0;
> +}



