Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83575606A33F
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 22:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqPPb8/+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmPsp3pnqz2yjV;
	Sat, 12 Dec 2026 09:50:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797029406;
	cv=none; b=MazhGpzOB4dQZAOtniNhfF5clhJnpTxOMCZrkijZEkzb589LcPniCKGzdxRQoaPEmuF5SiJbVtV7DGx6Z1xeuXgQKWfWu6t0fgPxDkBxnO8jG3lf0oPxs0LmBM0mdJPM3+GP+0cx0eK5H2LK/dVZI9WzWoBTRlxLAeZ/AXQSXw+kZbbmlwdftwvG9mZ5a1BIOnveb2cU/wgCev1vL44U0aGOSsl6+/DVtiVMqQ8UeK9dIUW3QxFv/n0gXSF4/z7EgDGRpUM6XVgUMnm6ednlDMKwxHqFdLvORe728yGexAzAwHJnrVCsDYAr0VRsiHfSmqZylo/gCqvcXviU16kSbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797029406; c=relaxed/relaxed;
	bh=7/1+NJIjXdDs8LTdzc4F70z4SS+unZPRjAIS9DwBfWo=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=G/iuw1IAmQtEh+b+FyrqD3510wvmFwA2c9ULELsoIP5pXsKKpgxymes38tjDepLr2sqwYBv4jx6GfCteZLNYamQvVAiArNHyUXWv9bfuaJQ2g5oBeELnHv0Jlh1Yf3kLXePWEgbWWjgYZ1TK5WWBLYBH2jzwEsBk6GL+tBQ6nj6nz+DQglYIzdAUa9Fmi87ptjlmlksXSEn0rfe3PDhbBNFn2D5TRY3Cwwzc44dSQq7bd/9VUYOuZjWpea48DuK365rizpo89mRRRnxWlz6wscQ7zcNPhGv53UgVxgZ76bpG3Med49YarPhzsnCwmMtaTgdo1mYHQwBRW+j0uO0vXw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqPPb8/+; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqPPb8/+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jic23@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmPsn2xLXz2xlq
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 09:50:05 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5DD2C62315;
	Fri, 11 Dec 2026 22:50:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7A41F01568;
	Fri, 11 Dec 2026 22:49:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029402;
	bh=7/1+NJIjXdDs8LTdzc4F70z4SS+unZPRjAIS9DwBfWo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VqPPb8/+GJhvloQxwsY/UDV4JSZFrb37uO6KM+PH/hcHmHtvW+cBnFCU4k3Zar1Qx
	 kDd8rwFZ51IRO7mp/bTnkMlSA7EiVcyiNnMNKaPP1HVCh3APGu9EmWlknQg6YD3m/f
	 yYC2fnEC+9QpOkQxbLS6KBIKsxww6h3w/fQviK4SdZjQskjc8sceMitbJeJeO7w/3N
	 hRtdMAGrM4G70J2b+w7fYEDXwXXFrTQp/gmxpV2KEnr+SaKAIKXW6a52lEK48Z95e1
	 ZehJF3GM2IlVo95JJZMw1I8onvD+SHYUMk4jgsN7fRh3HNKCani97YEILibuwV3yZD
	 dJ2iqSGDb+Mog==
Date: Fri, 11 Dec 2026 22:49:48 +0000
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
Subject: Re: [PATCH v8 11/22] ACPI: APEI: GHES: reset FRU metadata for each
 CPER section
Message-ID: <20261211224948.46986fab@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-11-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-11-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:16 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> ghes_do_proc() initializes the FRU ID and text only once before walking
> all sections in an error status block. A section without FRU validation
> bits therefore inherits metadata from an earlier section and reports the
> wrong FRU through the non-standard event tracepoint.

Not ideal but anything using the tracepoint 'should' be checking the
validation bits.

None the less, nice to cleanup.  However, there are neater ways to do it.


> 
> Reset both values at the start of every section before applying the
> validation bits from the current section.
> 
> Fixes: 297b64c74385 ("ras: acpi / apei: generate trace event for unrecognized CPER section")
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260708144441.6E1181F000E9%40smtp.kernel.org
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
> ---
>  drivers/acpi/apei/ghes.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index 94f539f5d676..84a8b7ee911f 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -998,6 +998,9 @@ static void ghes_do_proc(struct ghes *ghes,
>  	apei_estatus_for_each_section(estatus, gdata) {
>  		sec_type = (guid_t *)gdata->section_type;
>  		sec_sev = ghes_severity(gdata->error_severity);
> +		fru_id = &guid_null;
> +		fru_text = "";
Move the declarations in here so the scoping is obvious.

Ah. I see sashiko got this one.  Anyhow, seconded!


> +
>  		if (gdata->validation_bits & CPER_SEC_VALID_FRU_ID)
>  			fru_id = (guid_t *)gdata->fru_id;
>  
> 


