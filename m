Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FC1606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 23:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftuCdSvp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlC6X1DMsz2xwN;
	Thu, 10 Dec 2026 10:41:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796859716;
	cv=none; b=GzcWiU5Jx976ANOPc5/zx7S5LPAZ6MoZU6iJFbc+2yFNL3hMBCE8SN5CztF6bxGYYd4p//oZ9tXtrB5t0Uluj+9Yzn8W8r4E61zo4k+7Ftnb22umbGuBjZMQ10JbenBQkKLCwpv98BsSwEGiNJFFdlxrglrop6nz4zyOraXHaBYcxmF8580TIw2lGNLW6GdvXZiK+997G/TVgIfZH7LNcE8U/Xjvvs/hG923KDqBdUBn8rsb5qLFrh8hNYFczXFsmjGqLd3WVDoMwPy/2DpXLoPq+5H/fmUYv06U33HFombC6KQJpATmk5p/nKZADx7q1ZNZX2Z5P+nRxSXoxy00Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796859716; c=relaxed/relaxed;
	bh=3njpXDHkzxULFnZwndeUHJDZrM1l3HR1Wuc4JSZSV0E=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=IyTUsVngZ8jwajCTD19cTu1XXJe3dBw9QZCeB0JR0CP1N/b4I+a/Vjra2lTwVfhm3gNQDTfvdNmKP258fmLJHpAFDtYGVvYBmD0gV/Kv1bkQLDmQK1Zvxi7tkIJHf7hXZSMTExaqOYvIVwFDNUy5j+sD52fK5OGza1n1tci/nJPpLRuCcDR6BqdXUAUhRH/V7K5fPvrNv/ikzqnWC4d//konDPG2nUdHcoiNFNpDFBBYl1zeKO62ATrndS/SylyYhwv9/XaMtTJnPCzwNdDJ4ilrPNkHRGpINofjITexrerfZbLmlyO0cG37YJjKYiwewNW5zyCpsv+LZsm7kHKJMg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftuCdSvp; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftuCdSvp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlC6W045Qz2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 10:41:54 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2D259600CF;
	Wed,  9 Dec 2026 23:41:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13FAD1F0092B;
	Wed,  9 Dec 2026 23:41:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796859711;
	bh=3njpXDHkzxULFnZwndeUHJDZrM1l3HR1Wuc4JSZSV0E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ftuCdSvp4Dj/wizq1PDmuKfr1/kxB3P7o34lOx+BxEe4CnwK2SA8Quopa5bQ1LmC9
	 LDiQj+skoDCU0n69TILjEeEQKJbDrWgCq45fl1PYeVSKErbwWpchk8h5iar0k2pbJU
	 kHkJlyTTVcFY97rGL3bmCuTB1UivOZeSmFXDEr3Vw9yvASIBUqWwdFRTv01hV1X07z
	 YsV5LTSz/Hq71EXH8krXZ9E78cWILP2CvbS+4Mz0QaDRQQZL81KxHwE9oN4MjM+Y7S
	 Ghiux8rFDwbtljrOXJX3iZ9c5ZfoTOaW+APfvE10BoeXcaNt2I84aNQrVZiLlHpS0q
	 wKnSw199X0mUA==
Date: Wed, 9 Dec 2026 23:41:39 +0000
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
 sourabhjain@linux.ibm.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v8 02/22] EDAC: ghes: avoid traversing the GHES device
 list
Message-ID: <20261209234139.32273b8a@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-2-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-2-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:07 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> ghes_edac_init() and ghes_edac_exit() walk the global GHES device list
> without the mutex used by GHES probe and removal. Concurrent device
> removal can therefore invalidate an entry while EDAC is traversing it.
> 
> GHES EDAC exposes one logical memory controller and receives reports
> through the global GHES notifier chain, so it only needs one GHES device
> as the parent of the controller. Find a device bound to the built-in
> GHES driver through the driver core and retain the device reference until
> module exit. This removes the EDAC dependency on the lifetime of struct
> ghes and the associated list entry.
> 
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260708141859.0FA971F000E9%40smtp.kernel.org
> Fixes: 802e7f1dfed7 ("EDAC/ghes: Make ghes_edac a proper module")
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>

This is using some very rarely required paths.  I'm not really a fan
of creative solutions. There is a lot of history behind these drivers,
but my immediate gut reaction is this very odd use of the device model.
Can we not spin an device up and follow normal driver bindings rather
than poking around within the driver core?

> ---
>  drivers/edac/ghes_edac.c | 38 +++++++++++++++++++++-----------------
>  1 file changed, 21 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/edac/ghes_edac.c b/drivers/edac/ghes_edac.c
> index d80c88818691..df36b3b9d8dd 100644
> --- a/drivers/edac/ghes_edac.c
> +++ b/drivers/edac/ghes_edac.c
> @@ -15,6 +15,8 @@
>  #include "edac_module.h"
>  #include <ras/ras_event.h>
>  #include <linux/notifier.h>
> +#include <linux/device/driver.h>
> +#include <linux/platform_device.h>
>  #include <linux/string.h>
>  
>  #define OTHER_DETAIL_LEN	400
> @@ -57,7 +59,7 @@ static DEFINE_SPINLOCK(ghes_lock);
>  
>  static bool system_scanned;
>  
> -static struct list_head *ghes_devs;
> +static struct device *ghes_dev;
>  
>  /* Memory Device - Type 17 of SMBIOS spec */
>  struct memdev_dmi_entry {
> @@ -505,7 +507,7 @@ static int ghes_edac_register(struct device *dev)
>  	return rc;
>  }
>  
> -static void ghes_edac_unregister(struct ghes *ghes)
> +static void ghes_edac_unregister(void)
>  {
>  	struct mem_ctl_info *mci;
>  	unsigned long flags;
> @@ -541,32 +543,34 @@ static void ghes_edac_unregister(struct ghes *ghes)
>  
>  static int __init ghes_edac_init(void)
>  {
> -	struct ghes *g, *g_tmp;
> +	struct device_driver *drv;
> +	int ret;
>  
> -	ghes_devs = ghes_get_devices();
> -	if (!ghes_devs)
> +	if (!ghes_get_devices())
>  		return -ENODEV;

Why do we still need this check?  I'd have though the
driver_find_next_device() below would fail anyway in that case.

That would mean throwing of a suitable virtual device (maybe auxbus) in
ghes_probe(), having init just register a driver, and finally
add a probe / remove to do what you currently kind of have in init.


>  
> -	if (list_empty(ghes_devs)) {
> -		pr_info("GHES probing device list is empty\n");
> +	/* GHES is built in, so the driver cannot be unloaded. */
> +	drv = driver_find("GHES", &platform_bus_type);
> +	if (!drv)
>  		return -ENODEV;
> -	}
>  
> -	list_for_each_entry_safe(g, g_tmp, ghes_devs, elist) {
> -		ghes_edac_register(g->dev);
> -	}
> +	/* All GHES sources share one logical EDAC controller. */
> +	ghes_dev = driver_find_next_device(drv, NULL);
> +	if (!ghes_dev)
> +		return -ENODEV;
>  
> -	return 0;
> +	ret = ghes_edac_register(ghes_dev);
> +	if (ret)
> +		put_device(ghes_dev);
> +
> +	return ret;
>  }
>  module_init(ghes_edac_init);
>  
>  static void __exit ghes_edac_exit(void)
>  {
> -	struct ghes *g, *g_tmp;
> -
> -	list_for_each_entry_safe(g, g_tmp, ghes_devs, elist) {
> -		ghes_edac_unregister(g);
> -	}
> +	ghes_edac_unregister();
> +	put_device(ghes_dev);
>  }
>  module_exit(ghes_edac_exit);
>  
> 


