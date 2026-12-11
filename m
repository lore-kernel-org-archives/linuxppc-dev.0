Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A225F606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 22:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIwz5dGW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmPyC2kdDz30Tf;
	Sat, 12 Dec 2026 09:53:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797029635;
	cv=none; b=OkQ4gm+TFG3tTrIOiMjqkxBUCNbWvXrIhHSZMnaHKn5FwXyCtchXsWPU3uBikARJZZNX8drH7F5go0ycAwGbGEhXS5iYW2intb339tGoTRDzOydbvDFUCfrkiT93d8AeSZD8PL1HDQF0Qy1GXvzaey3TLUiIEvo+DnRqs++8YN4eSQPZb1qNPH1FyMkYIXPVTb02y2lVJ8jNuS+6pttxhW3ZxHzxmdPC2BIz9P5ycVTZpITfssoXUCM/J7wDSfArWBDCfw3qbJYlblCfR9mWjEHcLz7N98hXI47+NALS/8PqylV70WH/xmA18fQKkJvWwsaGlBP1qGN/bJ99OEWjfg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797029635; c=relaxed/relaxed;
	bh=kYVkSz99KxDnHi+UguFYh6lKIRKwOlcYc3ULK4TwzpE=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=ZA32QK8Br0uetO7RWIBG+YeYEz2/3YgWPjHBcF2muRUYbi+XSUxpnjUlTiSNO1AU3jRZAkIYP3hkDLogWZ3MmhD8dfjgluxOo7C1rIcad0vxBRo1vimAtHWag4xjSNYkOtRLCJxWJ0HT2TjfaH4vtMzKMddx6+ZCMiSZEB5/auAZLVohTlIcaWa7O/rjYFHiQGvB1L2oAIS7BijllQx0jfX6iZg2vHcCPWl5KcCrqgOWjGROiSQ4bm091KqHwpZK0Sa8pdLAdH99kY49MpzOsZYsdL5IAB6kJWNiiH9eNI3AeG2ZND8L0aoUZlS5cHGwrP2lW2rsxZ8Jnr00Lwbm9g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIwz5dGW; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIwz5dGW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmPyB29kVz2yjV
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 09:53:54 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5641141910;
	Fri, 11 Dec 2026 22:53:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 995E01F01562;
	Fri, 11 Dec 2026 22:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029631;
	bh=kYVkSz99KxDnHi+UguFYh6lKIRKwOlcYc3ULK4TwzpE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YIwz5dGWJ9ivQQh0XzZwtGOIzyjgrwJ636nXFukp1BoGIP0ghotpYlfZztlaqJYWE
	 2pqPeaEXdqN3GsD9z5p+wQWWwxRR6rtKPyIp/pVSviRr43Ctc23IKoiELPyCORxFOH
	 9kIVfPuQC5ZgeiTBiBe82faFjQ1j9lzwmdwxxpsqw3Jt/h+wGBTa8azNloN0KUbNU2
	 LFaWv31CPOlLrjc5Eqe1MEwGnC55PFgozpOVOsfw9gEyR3zGCw4ZtuoJ7eO3rdksig
	 T9Wxtp2al6+bPTVfIBEz/ho47U96cWhV9nJiDoAxAOYw63cH7bZawzwv69AIX8W3Mp
	 Sx3sdnIS0EqtQ==
Date: Fri, 11 Dec 2026 22:53:35 +0000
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
Subject: Re: [PATCH v8 12/22] efi/cper: validate the remaining length before
 reading a section
Message-ID: <20261211225335.75c0a259@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-12-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-12-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:17 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> cper_estatus_check() enters the section loop whenever any data remains.
> When a malformed status block leaves fewer than sizeof(*gdata) trailing
> bytes, acpi_hest_get_size() reads gdata->revision beyond the valid buffer
> before the existing record-size check can reject it.
> 
> Require a complete generic data header before dereferencing the section.
> 
> Fixes: c4335fdd3822 ("ACPI: APEI: fix the wrong iteration of generic error status block")
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260708143557.91D601F000E9%40smtp.kernel.org
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Might be nice to get a few of these fixes / hardening changes upstream
even if the rest isn't quite ready yet (or hasn't had enough review).

Jonathan

> ---
>  drivers/firmware/efi/cper.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/firmware/efi/cper.c b/drivers/firmware/efi/cper.c
> index 13b3e72c3b62..118953d41cc2 100644
> --- a/drivers/firmware/efi/cper.c
> +++ b/drivers/firmware/efi/cper.c
> @@ -793,6 +793,9 @@ int cper_estatus_check(const struct acpi_hest_generic_status *estatus)
>  	apei_estatus_for_each_section(estatus, gdata) {
>  		int record_size;
>  
> +		if (data_len < sizeof(*gdata))
> +			return -EINVAL;
> +
>  		/*
>  		 * The <acpi/ghes.h> helpers sum these as a signed int, so a
>  		 * huge error_data_length wraps small rather than large and the
> 


